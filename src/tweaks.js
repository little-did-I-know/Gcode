// The tweak list: hold a setting at a new value over a layer range, by rewriting the
// slicer's own commands there and restoring the file's values afterwards.
import { scanConditions, conditionsAt, hotendMapper } from './print-conditions.js';
import { MATERIAL_PROFILES } from './material-profiles.js';

export const TWEAK_LIMITS = { nozzle: [150, 320], fan: [0, 100] };

const END_MARKER = '; MACHINE_END_GCODE_START';
const PRINTING_MOVE = /^G[123]\s(?=[^;]*[XY])(?=[^;]*E\.?\d)/;
const TWEAK_SETTINGS = ['nozzle', 'fan'];

const rangeText = t => `layers ${t.from} to ${t.to ?? 'the end'}`;

function usedFilaments(lines) {
  const used = new Set();
  for (const line of lines) {
    const m = line.match(/^T(\d+)(?=\s|;|$)/);
    if (m && Number(m[1]) < 32) used.add(Number(m[1]));
  }
  return used;
}

// A slicer header value for one filament; values are separated by ';' or ','
function filamentSetting(lines, key, filament) {
  const header = new RegExp(`^;\\s*${key}\\s*=\\s*(.+)$`);
  for (const line of lines) {
    const m = line.charCodeAt(0) === 59 && line.match(header);
    if (!m) continue;
    const values = m[1].split(/[;,]/);
    return (values[filament] ?? values[0]).trim();
  }
  return null;
}

// The safe nozzle range for a filament: the file's own, else the material's, else the hard limits
function nozzleRange(lines, filament) {
  const low = Number(filamentSetting(lines, 'nozzle_temperature_range_low', filament));
  const high = Number(filamentSetting(lines, 'nozzle_temperature_range_high', filament));
  if (low > 0 && high >= low) return [low, high];
  const material = filamentSetting(lines, 'filament_type', filament)?.toUpperCase();
  return MATERIAL_PROFILES[material]?.nozzleTempRange ?? TWEAK_LIMITS.nozzle;
}

// Where printing stops: the end sequence must never be rewritten
function printingEnd(lines, layers) {
  const last = layers[layers.length - 1];
  let lastMove = last.startLine;
  for (let i = last.startLine; i <= last.endLine; i++) {
    if (lines[i] === END_MARKER) return i;
    if (PRINTING_MOVE.test(lines[i])) lastMove = i;
  }
  return lastMove + 1;
}

function tweakProblem(tweak, layers, filaments, lines) {
  const [low, high] = TWEAK_LIMITS[tweak.setting] ?? [];
  if (low === undefined) return `Unknown setting "${tweak.setting}"`;
  if (!(tweak.value >= low && tweak.value <= high)) {
    return `${tweak.setting} ${tweak.value} is outside ${low} to ${high}`;
  }
  if (tweak.to != null && tweak.to < tweak.from) return `The range ${rangeText(tweak)} ends before it starts`;
  if (!layers.some(l => l.number >= tweak.from && (tweak.to == null || l.number <= tweak.to))) {
    return `This file has no ${rangeText(tweak)}`;
  }
  if (tweak.setting === 'nozzle') {
    if (tweak.filament == null && filaments.size > 1) {
      return 'This file uses several filaments: choose which filament the temperature is for';
    }
    const [min, max] = nozzleRange(lines, tweak.filament ?? [...filaments][0] ?? 0);
    if (tweak.value < min || tweak.value > max) {
      return `${tweak.value} °C is outside this filament's range of ${min} to ${max} °C`;
    }
  }
  return null;
}

// The line with its value replaced, or null if it does not set this setting
function rewriteCommand(line, setting, value, hotend) {
  const [code, ...comment] = line.split(';');
  const tail = comment.length ? ';' + comment.join(';') : '';
  const command = code.trim();
  const indent = code.slice(0, code.length - code.trimStart().length);
  const space = code.slice(code.trimEnd().length);
  const target = command.match(/\sT(\d+)/);

  if (setting === 'nozzle') {
    if (!/^M10[49]\b/.test(command) || (target && Number(target[1]) !== hotend)) return null;
    const current = command.match(/\s[SR]\s*([\d.]+)/);
    if (!current || Number(current[1]) === 0) return null; // no target, or heater off
    return indent + command.replace(/(\s[SR])\s*[\d.]+/, `$1${value}`) + space + tail;
  }
  if (!/^M10[67]\b/.test(command)) return null;
  const port = command.match(/\sP(\d+)/);
  if (port && port[1] !== '1') return null; // aux and chamber fans
  const s = Math.round(value * 255 / 100);
  let next;
  if (command.startsWith('M107')) next = command.replace('M107', `M106 S${s}`);
  else if (/\sS\s*[\d.]+/.test(command)) next = command.replace(/(\sS)\s*[\d.]+/, `$1${s}`);
  else next = `${command} S${s}`;
  return indent + next + space + tail;
}

const setCommand = (setting, value) =>
  setting === 'nozzle' ? `M104 S${value}` : `M106 S${Math.round(value * 255 / 100)}`;

/**
 * Returns new lines with the enabled tweaks applied, where each original line now is
 * (newIndex), and what could not be done (problems). Later tweaks win over earlier ones.
 */
export function applyTweaks(lines, allLayers, tweaks, { firstLayer = 0 } = {}) {
  const layers = allLayers.filter(l => l.number >= firstLayer);
  const problems = [];
  const enabled = tweaks.filter(t => t.enabled);
  const unchanged = () => ({ lines, newIndex: lines.map((_, i) => i), problems });
  if (!enabled.length) return unchanged();

  const filaments = usedFilaments(lines);
  const active = enabled.filter(t => {
    const problem = layers.length ? tweakProblem(t, layers, filaments, lines) : 'This file has no layers';
    if (problem) problems.push(problem);
    return !problem;
  });
  if (!active.length) return unchanged();

  const events = scanConditions(lines);
  const hotendOf = hotendMapper(lines);
  const bodyEnd = printingEnd(lines, layers);
  const startOf = new Map(layers.map(l => [l.startLine, l.number]));
  const used = new Set();
  const out = [];
  const newIndex = new Array(lines.length);
  let layer = null;
  let filament = 0;
  let inChange = false;
  let inSwap = false;
  let applied = { nozzle: null, fan: null };

  const wanted = setting => {
    if (layer === null) return null;
    return active.findLast(t => t.setting === setting && layer >= t.from && (t.to == null || layer <= t.to)
      && (t.filament == null || t.filament === filament)) ?? null;
  };

  // Emit whatever is needed so the printer is in the wanted state at original line i
  const sync = (i, force = false) => {
    for (const setting of TWEAK_SETTINGS) {
      const tweak = wanted(setting);
      const value = tweak?.value ?? null;
      if (tweak && (force || value !== applied[setting])) {
        out.push(`${setCommand(setting, value)} ; tweak`);
        used.add(tweak);
      } else if (!tweak && applied[setting] !== null) {
        const before = conditionsAt(events, i)[setting];
        if (before !== null) {
          const original = setting === 'fan' ? Math.round(before * 100 * 1000) / 1000 : before;
          out.push(`${setCommand(setting, original)} ; tweak: restore`);
        }
      }
      applied = { ...applied, [setting]: value };
    }
  };

  for (let i = 0; i < lines.length; i++) {
    let line = lines[i];
    const text = line.trimStart();
    if (startOf.has(i)) layer = startOf.get(i);
    if (i === bodyEnd) {
      layer = null;
      sync(i);
    }

    const wasProtected = inChange || inSwap;
    if (/^; CP[ _]TOOLCHANGE START/.test(text)) inChange = true;
    if (/^M620 S\d+A/.test(text)) inSwap = true;
    const change = text.match(/^T(\d+)(?=\s|;|$)/);
    if (change && Number(change[1]) < 32 && Number(change[1]) !== filament) {
      filament = Number(change[1]);
      applied = { ...applied, nozzle: null }; // the other filament keeps the file's temperature
    }

    const protectedLine = inChange || inSwap;
    if (!protectedLine) {
      for (const setting of TWEAK_SETTINGS) {
        const tweak = wanted(setting);
        if (!tweak) continue;
        const next = rewriteCommand(line, setting, tweak.value, hotendOf(filament));
        if (next === null) continue;
        line = next;
        applied = { ...applied, [setting]: tweak.value };
        used.add(tweak);
      }
    }

    newIndex[i] = out.length;
    out.push(line);

    if (/^; CP[ _]TOOLCHANGE END/.test(text)) inChange = false;
    if (/^M621 S\d+A/.test(text)) inSwap = false;
    if (i < bodyEnd && !(inChange || inSwap)) sync(i, wasProtected || protectedLine);
  }

  for (const tweak of active) {
    if (!used.has(tweak)) problems.push(`The ${tweak.setting} change on ${rangeText(tweak)} had no effect`);
  }
  return { lines: out, newIndex, problems };
}
