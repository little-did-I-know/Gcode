// Temperatures and part-cooling fan in effect over a print, as change events by line.

const MAP_HEADER = /^;\s*(filament_map|physical_extruder_map)\s*=\s*([\d,\s]+)$/;

// Bambu headers: filament slot -> extruder -> the T number M104 uses
function hotendFrom(maps) {
  return slot => {
    const extruder = maps.filament_map?.[slot];
    if (extruder === undefined) return slot; // elsewhere a tool is its own hotend
    return maps.physical_extruder_map?.[extruder - 1] ?? extruder - 1;
  };
}

export function hotendMapper(lines) {
  const maps = {};
  for (const line of lines) {
    const m = line.charCodeAt(0) === 59 && line.match(MAP_HEADER);
    if (m) maps[m[1]] = m[2].split(',').map(Number);
  }
  return hotendFrom(maps);
}

export function scanConditions(lines) {
  const events = [];
  const temps = []; // nozzle target per hotend
  const maps = {};
  let active = 0;
  const hotendOf = hotendFrom(maps);
  let state = { nozzle: null, bed: null, chamber: null, fan: 0 };
  const apply = (key, value, i) => {
    if (state[key] === value) return;
    state = { ...state, [key]: value };
    events.push({ ...state, lineIndex: i });
  };
  for (let i = 0; i < lines.length; i++) {
    const first = lines[i].charCodeAt(0);
    // Bambu indents much of its start G-code
    const line = first === 32 || first === 9 ? lines[i].trimStart() : lines[i];
    if (line.charCodeAt(0) === 59) { // ';'
      const m = line.match(MAP_HEADER);
      if (m) maps[m[1]] = m[2].split(',').map(Number);
      continue;
    }
    if (line.charCodeAt(0) === 84) { // 'T'
      const m = line.match(/^T(\d+)(?=\s|;|$)/);
      if (m && Number(m[1]) < 32) {
        active = hotendOf(Number(m[1]));
        if (temps[active] !== undefined) apply('nozzle', temps[active], i);
      }
      continue;
    }
    if (line.charCodeAt(0) !== 77) continue; // 'M'
    const change = readCondition(line);
    if (!change) continue;
    const [key, value, tool] = change;
    if (key === 'nozzle') {
      temps[tool ?? active] = value;
      if (tool !== null && tool !== active) continue; // an idle tool
    }
    apply(key, value, i);
  }
  return events;
}

function readCondition(line) {
  const command = line.split(';')[0].trim().toUpperCase();
  const code = command.match(/^M(104|109|140|190|141|191|106|107)\b/)?.[1];
  if (!code) return null;
  const param = letter => {
    const m = command.match(new RegExp('\\s' + letter + '\\s*([\\d.]+)'));
    return m ? Number(m[1]) : null;
  };
  if (code === '106' || code === '107') {
    const port = param('P');
    if (port !== null && port !== 1) return null; // aux and chamber fans
    if (code === '107') return ['fan', 0];
    return ['fan', Math.min(1, (param('S') ?? 255) / 255)];
  }
  // Bambu's M109 also takes R (wait while cooling)
  const value = param('S') ?? param('R');
  if (value === null) return null;
  if (code === '104' || code === '109') return value > 0 ? ['nozzle', value, param('T')] : null;
  if (code === '140' || code === '190') return ['bed', value];
  return ['chamber', value > 0 ? value : null]; // S0 is heater off, not a 0 °C chamber
}

export function conditionsAt(events, lineIndex) {
  let lo = 0, hi = events.length;
  while (lo < hi) {
    const mid = (lo + hi) >> 1;
    if (events[mid].lineIndex <= lineIndex) lo = mid + 1; else hi = mid;
  }
  if (lo === 0) return { nozzle: null, bed: null, chamber: null, fan: 0 };
  const { nozzle, bed, chamber, fan } = events[lo - 1];
  return { nozzle, bed, chamber, fan };
}
