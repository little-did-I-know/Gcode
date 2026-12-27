// "Will It Print": runs the print simulation over a sliced file and reports in real units.

import { getMaterialProfile, matchFilamentName } from './material-profiles.js';
import { scanConditions, conditionsAt } from './print-conditions.js';
import { emptyProfile, resolveInputs, PROFILE_FIELDS } from './print-profile.js';
import { timeConstant, temperatureAt, ambientAt } from './thermal-model.js';
import { buildSegmentIndex, nearestBelow, bridgeSpans, strandSupport } from './support-geometry.js';
import { bondAt, bridgeSag, overhangOf, liftOn, calibrate } from './outcome-physics.js';

const OUTCOME_CELL_MM = 1;
const OUTCOME_ISLAND_MM = 2;
const OUTCOME_DEFAULT_WIDTH = 0.42;
const OUTCOME_DEFAULT_HEIGHT = 0.2;
const OUTCOME_MOVES_PER_YIELD = 4000;
// Slicers leave a release gap above supports, and space support lines apart
const OUTCOME_SUPPORT_GAP_MM = 0.5;
const OUTCOME_SUPPORT_REACH_MM = 1.5;
const OUTCOME_BRIDGE_LEAD_MM = 1;
// Purge towers, supports and bed aids are sacrificial: they hold things up but are not judged
const OUTCOME_NOT_JUDGED = /PRIME|TOWER|WIPE|FLUSH|SUPPORT|SKIRT|BRIM/i;
const OUTCOME_SPARSE = /^(FILL|SPARSE|GRID|GYROID|HONEYCOMB|LIGHTNING)/i;
const OUTCOME_BRIM_TOUCH_MM = 1;
const OUTCOME_RESTART_DROP_MM = 1;
const OUTCOME_CHAMBER_AIR = { enclosed: 35, heated: 60 };
const OUTCOME_SEVERITY = { watch: 'warning', change: 'critical' };
const OUTCOME_FIXES = {
  bonding: 'Raise the nozzle temperature or lower part fan for these layers.',
  bridge: 'Add supports under this span, or slow the bridge and raise fan.',
  overhang: 'Add supports, reorient the part, or slow overhang walls and raise fan.',
  lifting: 'Add a brim (or a raft for the worst cases), or use an enclosure.',
};

export class OutcomeEngine {
  constructor() {
    this.name = 'outcome';
    this._runId = 0;
    this._running = 0;
    this.clear();
  }

  getSupportedOverlays() {
    return [
      { id: 'interface-temp', label: 'Interface Temperature', unit: '°C', invert: true },
      { id: 'sag', label: 'Bridge Sag', unit: 'mm' },
    ];
  }

  getOverlayData(overlayId, layerNum, moveIndex) {
    const layers = overlayId === 'sag' ? this._sag : overlayId === 'interface-temp' ? this._interface : null;
    return layers?.get(Number(layerNum))?.[moveIndex] || 0;
  }

  getFindings() { return [...this._findings]; }

  getSummary() { return this._summary; }

  // Results exist, or are being worked out
  isActive() { return this._running > 0 || this._summary.analyzed; }

  clear() {
    this._runId++; // anything still running is now out of date
    this._findings = [];
    this._interface = new Map();
    this._sag = new Map();
    this._summary = { analyzed: false, verdict: null, counts: { change: 0, watch: 0 }, calibrated: {}, assumed: [], material: null };
  }

  analyze(layerMoves, profile) {
    for (const _ of this._run(layerMoves, profile)) { /* run to completion */ }
  }

  // Resolves false when a newer run or a clear() made this one obsolete.
  async analyzeAsync(layerMoves, profile, onProgress) {
    const steps = this._run(layerMoves, profile);
    this._running++;
    try {
      let step = steps.next();
      const runId = this._runId;
      while (!step.done) {
        if (onProgress) onProgress(step.value);
        await new Promise(resolve => setTimeout(resolve, 0));
        if (runId !== this._runId) return false;
        step = steps.next();
      }
    } finally {
      this._running--;
    }
    if (onProgress) onProgress(1);
    return true;
  }

  *_run(layerMoves, profile) {
    this.clear();
    const layerNums = Object.keys(layerMoves).map(Number)
      .filter(n => layerMoves[n]?.some(m => m.extrude))
      .sort((a, b) => a - b);
    if (layerNums.length === 0) return;
    if (this._numbersRepeat(profile._layers || [])) {
      this._summary = { ...this._summary, reason: 'Objects printed one at a time share layer numbers here, so this file cannot be checked.' };
      return;
    }

    const run = this._prepare(profile);
    const zByNumber = new Map((profile._layers || []).map(l => [l.number, l.zHeight]));
    const worst = [];      // one entry per category per layer
    let clock = 0, z = 0, below = null, pending = 0, supports = [];
    let objectFirst = layerNums[0];
    let skipped = 0;       // layers holding none of the part
    const lift = () => this._checkLifting(run, layerMoves, objectFirst, z, zByNumber.get(objectFirst) || OUTCOME_DEFAULT_HEIGHT, worst);

    for (let li = 0; li < layerNums.length; li++) {
      const layerNum = layerNums[li];
      const moves = layerMoves[layerNum];
      const given = zByNumber.get(layerNum);
      if (given != null && z - given > OUTCOME_RESTART_DROP_MM) { // the next object starts on the bed
        lift();
        z = 0;
        below = null;
        supports = [];
        objectFirst = layerNum;
      }
      const layerZ = given > z ? given : z + OUTCOME_DEFAULT_HEIGHT;
      const height = layerZ - z <= 1 ? layerZ - z : OUTCOME_DEFAULT_HEIGHT;

      const times = new Float64Array(moves.length);
      for (let i = 0; i < moves.length; i++) {
        const m = moves[i];
        clock += Math.hypot(m.x2 - m.x1, m.y2 - m.y1) / ((m.feedRate || 1500) / 60);
        times[i] = clock;
      }

      // Slicers print some support (and prime tower) on layers of its own, between the
      // part's layers. Those hold the part up but are not the layer under it.
      const holding = moves.filter(m => m.extrude && /SUPPORT/i.test(m.type || ''));
      const extruding = moves.filter(m => m.extrude);
      if (extruding.length && extruding.every(m => OUTCOME_NOT_JUDGED.test(m.type || ''))) {
        if (holding.length) supports.push({ z: layerZ, moves: holding });
        skipped++;
        continue;
      }
      z = layerZ;

      supports = supports.filter(s => s.z >= z - height - OUTCOME_SUPPORT_GAP_MM - 1e-6);
      const isHeld = this._heldBy(supports);
      if (below) yield* this._checkLayer(run, { layerNum, order: layerNum - skipped, moves, times, below, z, height, isHeld, progress: li / layerNums.length, share: 1 / layerNums.length }, worst);
      below = { index: buildSegmentIndex(moves, times, OUTCOME_CELL_MM), z };
      if (holding.length) supports.push({ z, moves: holding });
      pending += moves.length;
      if (pending >= OUTCOME_MOVES_PER_YIELD) {
        pending = 0;
        yield (li + 1) / layerNums.length;
      }
    }

    lift();
    this._publish(worst);
    this._summarise(run);
  }

  _numbersRepeat(layers) {
    const zOf = new Map();
    return layers.some(l => {
      const seen = zOf.get(l.number);
      zOf.set(l.number, l.zHeight);
      return seen != null && l.zHeight != null && Math.abs(seen - l.zHeight) > OUTCOME_RESTART_DROP_MM;
    });
  }

  _prepare(profile) {
    const lines = profile._parsedLines || [];
    const header = lines.find(l => l.charCodeAt(0) === 59 && /^;\s*filament_type\s*[=:]/i.test(l));
    return {
      profile,
      base: getMaterialProfile(profile.material?.type || 'PLA', profile.material || {}),
      // one filament type per slot, unless the user picked the material by hand
      slots: header && !profile._manualMaterial ? header.split(/[=:]/)[1].split(';').map(t => matchFilamentName(t.trim().toUpperCase())) : [],
      sets: new Map(),
      events: scanConditions(lines),
      missing: new Set(),
    };
  }

  // Material, inputs and calibration for the filament in one slot.
  _setFor(run, tool) {
    const type = run.slots[tool] || run.base.type;
    let set = run.sets.get(type);
    if (!set) {
      const material = type === run.base.type ? run.base : getMaterialProfile(type);
      const printProfile = run.profile._printProfile || emptyProfile();
      const { values, sources } = resolveInputs(material, printProfile);
      set = { material, inputs: values, sources, calibration: calibrate(values, printProfile.measured || [], material.meltTemp, material.type) };
      run.sets.set(type, set);
    }
    return set;
  }

  // Temperatures, fan, line width and material in effect for one move, noting what had to be assumed.
  _conditions(run, move, height = OUTCOME_DEFAULT_HEIGHT) {
    const c = conditionsAt(run.events, move.lineIndex);
    const state = run.profile._strandStateAt?.(move.lineIndex);
    const tool = state?.tool || 0;
    const set = this._setFor(run, tool);
    const { material, inputs } = set;
    if (c.nozzle === null) run.missing.add('nozzle temperature');
    if (c.bed === null) run.missing.add('bed temperature');
    const bedRange = material.bedTempRange || [60, 60];
    const chamberType = run.profile.environment?.chamberType;
    return {
      set,
      fan: c.fan,
      nozzle: c.nozzle ?? material.meltTemp,
      bed: c.bed ?? (bedRange[0] + bedRange[1]) / 2,
      airTemp: inputs.chamberTemp ?? c.chamber ?? OUTCOME_CHAMBER_AIR[chamberType] ?? inputs.roomTemp,
      width: state?.width || this._widthFromFlow(run, move, height, tool),
    };
  }

  // Cura and others write no line width, so work it out from the filament pushed.
  _widthFromFlow(run, move, height, tool) {
    run.missing.add('line width');
    const length = Math.hypot(move.x2 - move.x1, move.y2 - move.y1);
    if (!(move.eLength > 0) || length < 1) return OUTCOME_DEFAULT_WIDTH;
    const diameter = run.profile._filamentDiameters?.[tool] || 1.75;
    const area = move.eLength * Math.PI * diameter * diameter / 4 / length;
    return Math.max(0.2, Math.min(2, area / height + height * (1 - Math.PI / 4)));
  }

  // Whether a point rests on support printed just below, or null when there is none.
  _heldBy(supports) {
    if (supports.length === 0) return null;
    const moves = supports.flatMap(s => s.moves);
    const index = buildSegmentIndex(moves, new Uint8Array(moves.length));
    return (x, y) => (nearestBelow(index, x, y)?.distance ?? Infinity) <= OUTCOME_SUPPORT_REACH_MM;
  }

  *_checkLayer(run, layer, worst) {
    const { moves, below, height } = layer;
    const sample = moves.find(m => m.extrude && Math.hypot(m.x2 - m.x1, m.y2 - m.y1) >= 1) || moves.find(m => m.extrude);
    const first = this._conditions(run, sample, height);
    const spans = bridgeSpans(moves, below.index, first.width, 0.5, layer.isHeld);
    const bridged = new Uint8Array(moves.length);
    this._checkBridges(run, layer, spans, bridged, worst);

    const interfaceTemps = new Float32Array(moves.length);
    let coldest = null, steepest = null;
    for (let i = 0; i < moves.length; i++) {
      if (i % OUTCOME_MOVES_PER_YIELD === OUTCOME_MOVES_PER_YIELD - 1) yield layer.progress + layer.share * i / moves.length;
      const m = moves[i];
      if (!m.extrude || OUTCOME_NOT_JUDGED.test(m.type || '')) continue;
      const c = this._conditions(run, m, height);
      const { inputs, calibration } = c.set;
      const isWall = /WALL|OVERHANG/i.test(m.type || '');
      let belowTime, offset = 0;
      if (isWall && !bridged[i]) {
        ({ offset, belowTime } = strandSupport(m, below.index, c.width));
        if (offset > 0 && layer.isHeld?.((m.x1 + m.x2) / 2, (m.y1 + m.y2) / 2)) offset = 0;
      } else {
        belowTime = nearestBelow(below.index, (m.x1 + m.x2) / 2, (m.y1 + m.y2) / 2)?.time ?? null;
      }

      if (belowTime !== null) {
        const tau = timeConstant(inputs, { width: c.width, height, fan: c.fan, contact: true });
        const substrate = temperatureAt(c.nozzle, ambientAt(below.z, c.airTemp, Math.max(c.bed, c.airTemp)), tau, Math.max(0, layer.times[i] - belowTime));
        const bond = bondAt(inputs, { nozzle: c.nozzle, substrate });
        interfaceTemps[i] = bond.interfaceTemp;
        if (bond.verdict !== 'fine' && (!coldest || bond.interfaceTemp < coldest.interfaceTemp)) {
          coldest = { ...bond, substrate, i, c };
        }
      }

      if (offset > 0) {
        const over = overhangOf(inputs, { offset, width: c.width, height, cleanAngle: calibration.overhang });
        if (over.verdict !== 'fine' && (!steepest || over.unsupported > steepest.unsupported)) {
          steepest = { ...over, i, c };
        }
      }
    }
    this._interface.set(layer.layerNum, interfaceTemps);

    if (coldest) {
      worst.push(this._entry('bonding', layer, coldest.i, coldest.verdict, -coldest.interfaceTemp,
        'Weak layer bonding',
        `Strands meet at ${coldest.interfaceTemp.toFixed(0)} °C (nozzle ${coldest.c.nozzle} °C, layer below ${coldest.substrate.toFixed(0)} °C); ${coldest.c.set.inputs.bondTemp} °C is wanted.`,
        { interfaceTemp: coldest.interfaceTemp, substrateTemp: coldest.substrate, status: 'estimated' }));
    }
    if (steepest) {
      const share = Math.round(steepest.unsupported * 100);
      worst.push(this._entry('overhang', layer, steepest.i, steepest.verdict, steepest.unsupported,
        'Overhang',
        `${steepest.angleDeg.toFixed(0)}° from vertical, ${share}% of the line unsupported (${steepest.c.set.material.type}, fan ${Math.round(steepest.c.fan * 100)}%).`,
        { angleDeg: steepest.angleDeg, unsupported: steepest.unsupported, status: steepest.c.set.calibration.calibrated.overhang ? 'calibrated' : 'estimated' }));
    }
  }

  _checkBridges(run, layer, spans, bridged, worst) {
    if (spans.length === 0) return;
    const sag = new Float32Array(layer.moves.length);
    let longest = null;
    for (const span of spans) {
      const type = layer.moves[span.start].type || '';
      if (OUTCOME_NOT_JUDGED.test(type) || OUTCOME_SPARSE.test(type)) continue;
      const c = this._conditions(run, layer.moves[span.start], layer.height);
      const result = bridgeSag(c.set.inputs, { ...c, spanMm: span.spanMm, height: layer.height, factor: c.set.calibration.bridge });
      for (let i = span.start; i <= span.end; i++) {
        bridged[i] = 1;
        sag[i] = Math.max(sag[i], result.sagMm);
      }
      if (result.verdict !== 'fine' && (!longest || result.sagMm > longest.sagMm)) longest = { ...result, ...span, c };
    }
    this._joinBridgeLeads(layer.moves, bridged);
    this._sag.set(layer.layerNum, sag);
    if (!longest) return;
    const status = longest.c.set.calibration.calibrated.bridge ? 'calibrated' : 'estimated';
    worst.push(this._entry('bridge', layer, longest.start, longest.verdict, longest.sagMm,
      `Bridge, ${longest.spanMm.toFixed(0)} mm span`,
      `${longest.spanMm.toFixed(0)} mm span, sag ${longest.sagMm.toFixed(1)} mm (${status}). ${longest.c.set.material.type}, fan ${Math.round(longest.c.fan * 100)}%, soft for ${longest.softSeconds.toFixed(0)} s.`,
      { spanMm: longest.spanMm, sagMm: longest.sagMm, status }));
  }

  // A very short strand running into or out of a bridge is the end of that bridge,
  // not an overhang of its own.
  _joinBridgeLeads(moves, bridged) {
    const spanned = bridged.slice();
    const joins = (a, b) => a && b && b.extrude && a.extrude && Math.hypot(a.x2 - b.x1, a.y2 - b.y1) <= 0.01;
    for (let i = 0; i < moves.length; i++) {
      const m = moves[i];
      if (spanned[i] || Math.hypot(m.x2 - m.x1, m.y2 - m.y1) >= OUTCOME_BRIDGE_LEAD_MM) continue;
      if ((spanned[i + 1] && joins(m, moves[i + 1])) || (spanned[i - 1] && joins(moves[i - 1], m))) bridged[i] = 1;
    }
  }

  // Each separate footprint on the bed is judged on its own size.
  _checkLifting(run, layerMoves, firstNum, topZ, firstZ, worst) {
    const moves = layerMoves[firstNum];
    const hasBrim = this._hasBrim(moves);
    const cells = new Map();
    for (let i = 0; i < moves.length; i++) {
      const m = moves[i];
      if (!m.extrude || m.type === 'BRIM' || m.type === 'SKIRT') continue;
      const steps = Math.max(1, Math.ceil(Math.hypot(m.x2 - m.x1, m.y2 - m.y1) / (OUTCOME_ISLAND_MM / 2)));
      for (let s = 0; s <= steps; s++) {
        const gx = Math.floor((m.x1 + (m.x2 - m.x1) * s / steps) / OUTCOME_ISLAND_MM);
        const gy = Math.floor((m.y1 + (m.y2 - m.y1) * s / steps) / OUTCOME_ISLAND_MM);
        cells.set(gx + ',' + gy, { gx, gy, i });
      }
    }

    const seen = new Set();
    let largest = null;
    for (const [key, cell] of cells) {
      if (seen.has(key)) continue;
      seen.add(key);
      const stack = [cell];
      let minX = cell.gx, maxX = cell.gx, minY = cell.gy, maxY = cell.gy;
      while (stack.length) {
        const { gx, gy } = stack.pop();
        minX = Math.min(minX, gx); maxX = Math.max(maxX, gx);
        minY = Math.min(minY, gy); maxY = Math.max(maxY, gy);
        for (let dx = -1; dx <= 1; dx++) {
          for (let dy = -1; dy <= 1; dy++) {
            const next = (gx + dx) + ',' + (gy + dy);
            if (cells.has(next) && !seen.has(next)) { seen.add(next); stack.push(cells.get(next)); }
          }
        }
      }
      const halfLengthMm = Math.hypot(maxX - minX, maxY - minY) * OUTCOME_ISLAND_MM / 2;
      if (!largest || halfLengthMm > largest.halfLengthMm) largest = { halfLengthMm, i: cell.i };
    }
    if (!largest) return;

    const c = this._conditions(run, moves[largest.i]);
    const { inputs, calibration, material } = c.set;
    const lift = liftOn(inputs, { halfLengthMm: largest.halfLengthMm, heightMm: topZ, airTemp: c.airTemp, hasBrim, factor: calibration.lift });
    if (lift.verdict === 'fine') return;
    const status = calibration.calibrated.lift ? 'calibrated' : 'estimated';
    worst.push(this._entry('lifting', { layerNum: firstNum, moves, z: firstZ }, largest.i, lift.verdict, lift.ratio,
      'Corners may lift',
      `Footprint about ${(largest.halfLengthMm * 2).toFixed(0)} mm across pulls ${lift.pullKpa.toFixed(0)} kPa against ${lift.gripKpa.toFixed(0)} kPa of bed grip (${status}). ${material.type}, air ${c.airTemp.toFixed(0)} °C.`,
      { pullKpa: lift.pullKpa, gripKpa: lift.gripKpa, status }));
  }

  // A brim or raft, however the slicer labels it: PrusaSlicer and Cura call brims skirts.
  _hasBrim(moves) {
    const printed = moves.filter(m => m.extrude);
    if (printed.some(m => m.type === 'BRIM')) return true;
    if (printed.every(m => /SUPPORT|SKIRT/i.test(m.type || ''))) return printed.some(m => /SUPPORT/i.test(m.type));
    const part = printed.filter(m => m.type !== 'SKIRT');
    const index = buildSegmentIndex(part, new Uint8Array(part.length), OUTCOME_BRIM_TOUCH_MM);
    return printed.some(m => m.type === 'SKIRT' &&
      (nearestBelow(index, (m.x1 + m.x2) / 2, (m.y1 + m.y2) / 2)?.distance ?? Infinity) <= OUTCOME_BRIM_TOUCH_MM);
  }

  _entry(category, layer, moveIndex, verdict, score, title, description, metadata) {
    const m = layer.moves[moveIndex];
    return {
      category, verdict, score, title, description, metadata,
      first: layer.layerNum, last: layer.layerNum, order: layer.order ?? layer.layerNum,
      lineStart: m.lineIndex, lineEnd: m.lineIndex,
      xyz: { x: (m.x1 + m.x2) / 2, y: (m.y1 + m.y2) / 2, z: layer.z },
    };
  }

  // Consecutive layers with the same problem become one finding, described by the worst.
  _publish(worst) {
    const open = new Map();
    const merged = [];
    for (const entry of worst) {
      const key = entry.category + entry.verdict;
      const run = open.get(key);
      if (run && entry.order === run.order + 1) {
        run.last = entry.first;
        run.order = entry.order;
        run.lineEnd = entry.lineEnd;
        if (entry.score > run.score) {
          Object.assign(run, { score: entry.score, title: entry.title, description: entry.description, metadata: entry.metadata, xyz: entry.xyz });
        }
      } else {
        const next = { ...entry };
        open.set(key, next);
        merged.push(next);
      }
    }
    this._findings = merged.map((e, n) => ({
      id: `outcome-${e.category}-${n}`,
      engine: 'outcome',
      severity: OUTCOME_SEVERITY[e.verdict],
      category: e.category,
      title: e.first === e.last ? e.title : `${e.title} (layers ${e.first}-${e.last})`,
      description: e.description,
      suggestion: OUTCOME_FIXES[e.category],
      location: { layer: e.first, lineStart: e.lineStart, lineEnd: e.lineEnd, xyz: e.xyz },
      metadata: e.metadata,
    }));
  }

  _summarise(run) {
    const counts = {
      change: this._findings.filter(f => f.severity === 'critical').length,
      watch: this._findings.filter(f => f.severity === 'warning').length,
    };
    const sets = [...run.sets.values()];
    const done = key => sets.some(s => s.calibration.calibrated[key]);
    this._summary = {
      analyzed: true,
      verdict: counts.change ? 'change' : counts.watch ? 'watch' : 'fine',
      counts,
      calibrated: { bridge: done('bridge'), overhang: done('overhang'), lift: done('lift') },
      assumed: [...run.missing, ...PROFILE_FIELDS.filter(f => sets[0]?.sources[f.key] === 'assumed').map(f => f.label)],
      material: sets.map(s => s.material.type).join(' + ') || run.base.type,
    };
  }
}
