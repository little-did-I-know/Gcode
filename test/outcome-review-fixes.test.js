import { describe, it } from 'node:test';
import assert from 'node:assert';
import { getMaterialProfile } from '../src/material-profiles.js';
import { emptyProfile, resolveInputs } from '../src/print-profile.js';
import { scanConditions, conditionsAt } from '../src/print-conditions.js';
import { OutcomeEngine } from '../src/outcome-engine.js';
import { AnalysisManager } from '../src/analysis-manager.js';
import { calibrate } from '../src/outcome-physics.js';
import { addMeasured, rerunOutcome, escapeOutcome, summaryHtml } from '../src/outcome-ui.js';

const LINES = ['M140 S60', 'M104 S215', 'M106 S102'];
const move = (x1, y1, x2, y2, type = 'WALL-OUTER', extra = {}) =>
  ({ x1, y1, x2, y2, type, extrude: true, feedRate: 3000, lineIndex: LINES.length, ...extra });
const profileFor = (extra = {}) => ({ material: getMaterialProfile('PLA'), _parsedLines: LINES, _layers: [], ...extra });
const run = (layers, profile = profileFor()) => { const e = new OutcomeEngine(); e.analyze(layers, profile); return e; };
const of = (engine, category) => engine.getFindings().filter(f => f.category === category);
const towers = span => [move(0, -5, 0, 5), move(span, -5, span, 5)];
const square = (size, type = 'WALL-OUTER', at = 0) => [
  move(at, at, at + size, at, type), move(at + size, at, at + size, at + size, type),
  move(at + size, at + size, at, at + size, type), move(at, at + size, at, at, type),
];
const stack = (n, layer) => Object.fromEntries(Array.from({ length: n }, (_, i) => [i, layer]));

describe('review fix: temperature commands', () => {
  it('reads indented commands', () => {
    assert.strictEqual(conditionsAt(scanConditions(['M109 S140 A', '    M109 S220', '\tM191 S60']), 2).nozzle, 220);
    assert.strictEqual(conditionsAt(scanConditions(['    M191 S60']), 0).chamber, 60);
  });

  it('keeps an idle tool temperature from replacing the active one', () => {
    const ev = scanConditions(['T0', 'M104 S220', 'M104 T1 S150', 'G1 X1', 'T1', 'T1000', 'T0']);
    assert.strictEqual(conditionsAt(ev, 3).nozzle, 220);
    assert.strictEqual(conditionsAt(ev, 5).nozzle, 150);
    assert.strictEqual(conditionsAt(ev, 6).nozzle, 220);
  });
});

describe('review fix: sloped walls are not bridges', () => {
  it('calls a 50° face an overhang and still finds a true gap', () => {
    const slope = Object.fromEntries(Array.from({ length: 6 }, (_, i) => [i, square(40).map((m, side) =>
      side === 0 ? { ...m, y1: -0.238 * i, y2: -0.238 * i } : m)]));
    assert.deepStrictEqual(of(run(slope), 'bridge'), []);
    assert.strictEqual(of(run({ 0: towers(34), 1: [move(0, 0, 34, 0, 'BRIDGE')] }), 'bridge').length, 1);
  });

  it('does not judge sparse infill as a bridge', () => {
    assert.deepStrictEqual(of(run({ 0: towers(34), 1: [move(0, 0, 34, 0, 'FILL')] }), 'bridge'), []);
  });
});

describe('review fix: material follows the tool', () => {
  const lines = ['; filament_type = ASA;PETG', ...LINES];
  const layers = stack(30, square(150).map(m => ({ ...m, lineIndex: lines.length })));
  const forTool = (tool, extra = {}) => run(layers, profileFor({
    material: getMaterialProfile('ASA'), _parsedLines: lines, _strandStateAt: () => ({ tool, width: 0.42 }), ...extra }));

  it('judges the filament that actually prints', () => {
    assert.strictEqual(forTool(1).getSummary().material, 'PETG');
    assert.strictEqual(forTool(0).getSummary().material, 'ASA');
  });

  it('keeps a material the user chose by hand', () => {
    assert.strictEqual(forTool(1, { _manualMaterial: true }).getSummary().material, 'ASA');
  });
});

describe('review fix: line width without slicer comments', () => {
  const wide = (x1, y1, x2, y2, type) => move(x1, y1, x2, y2, type,
    { eLength: Math.hypot(x2 - x1, y2 - y1) * ((0.8 - 0.4) * 0.4 + Math.PI * 0.04) / (Math.PI * 0.875 ** 2) });

  it('derives it from the filament pushed, so a wide-nozzle bridge is found', () => {
    const layers = { 0: [wide(0, -5, 0, 5), wide(34, -5, 34, 5)], 1: [wide(0.6, 0, 33.4, 0, 'BRIDGE')] };
    const engine = run(layers, profileFor({ _layers: [{ number: 0, zHeight: 0.4 }, { number: 1, zHeight: 0.8 }] }));
    assert.strictEqual(of(engine, 'bridge').length, 1);
    assert.ok(engine.getSummary().assumed.includes('line width'));
  });
});

describe('review fix: stale results', () => {
  const big = () => stack(12, Array.from({ length: 1500 }, (_, i) => move((i % 30) * 11, Math.floor(i / 30), (i % 30) * 11 + 10, Math.floor(i / 30))));
  const manage = () => {
    const engine = new OutcomeEngine(), manager = new AnalysisManager();
    manager.register(engine);
    const profile = profileFor();
    manager.analyzeEager(big(), profile);
    return { engine, manager, profile };
  };

  it('drops a run that a new file made obsolete', async () => {
    const { engine, manager } = manage();
    const pending = manager.ensureEngineAsync('outcome');
    engine.clear();
    await pending;
    assert.strictEqual(manager.isAnalyzed('outcome'), false);
    assert.strictEqual(engine.getSummary().analyzed, false);
  });

  it('applies the newest of two quick setting changes', async () => {
    const { engine, manager, profile } = manage();
    await manager.ensureEngineAsync('outcome');
    profile.material = getMaterialProfile('ABS');
    const first = rerunOutcome(manager, engine);
    profile.material = getMaterialProfile('PETG');
    const second = rerunOutcome(manager, engine);
    await Promise.all([first, second]);
    assert.strictEqual(await second, true);
    assert.strictEqual(engine.getSummary().material, 'PETG');
  });

  it('does not start an analysis nobody asked for', async () => {
    const { engine, manager } = manage();
    assert.strictEqual(await rerunOutcome(manager, engine), false);
    assert.strictEqual(engine.getSummary().analyzed, false);
  });
});

describe('review fix: calibration stays with its material', () => {
  it('records the material and air temperature, and uses only matching entries', () => {
    const p = addMeasured(emptyProfile(), 'lift', { acrossMm: '200', heightMm: '20', lifted: 'no' }, { material: 'PLA', airTemp: 35 });
    assert.strictEqual(p.measured[0].material, 'PLA');
    assert.strictEqual(p.measured[0].airTemp, 35);
    const abs = resolveInputs(getMaterialProfile('ABS'), emptyProfile()).values;
    assert.strictEqual(calibrate(abs, p.measured, 250, 'ABS').calibrated.lift, false);
    assert.strictEqual(calibrate(abs, p.measured, 250, 'PLA').calibrated.lift, true);
  });
});

describe('review fix: one object after another', () => {
  const layers = {};
  for (let i = 0; i < 20; i++) layers[i] = square(20);
  for (let i = 20; i < 40; i++) layers[i] = square(150, 'WALL-OUTER', 60);
  const zs = Array.from({ length: 40 }, (_, i) => ({ number: i, zHeight: (i % 20 + 1) * 0.2 }));
  const engine = () => run(layers, profileFor({ material: getMaterialProfile('ABS'), _layers: zs }));

  it('raises no overhang where the second object starts', () => {
    assert.deepStrictEqual(of(engine(), 'overhang'), []);
  });

  it('checks the second object for lifting', () => {
    assert.ok(of(engine(), 'lifting').some(f => f.location.layer === 20));
  });

  it('refuses a verdict when layer numbers repeat', () => {
    const e = run({ 0: square(20) }, profileFor({ _layers: [{ number: 0, zHeight: 4 }, { number: 0, zHeight: 0.2 }] }));
    assert.strictEqual(e.getSummary().analyzed, false);
    assert.match(summaryHtml(e.getSummary()), /one at a time/);
  });
});

describe('review fix: brims and rafts', () => {
  const lifting = first => of(run({ 0: first, ...Object.fromEntries(Array.from({ length: 29 }, (_, i) => [i + 1, square(150)])) },
    profileFor({ material: getMaterialProfile('ABS') })), 'lifting')[0];

  it('counts a brim typed as skirt when it touches the part', () => {
    const bare = lifting(square(150)).metadata.gripKpa;
    assert.strictEqual(lifting([...square(150), ...square(150.8, 'SKIRT', -0.4)]).metadata.gripKpa, bare * 1.5);
    assert.strictEqual(lifting([...square(150), ...square(170, 'SKIRT', -10)]).metadata.gripKpa, bare);
  });
});

describe('review fix: escaping', () => {
  it('neutralises markup from a material file', () => {
    assert.strictEqual(escapeOutcome('<img src=x>'), '&lt;img src=x&gt;');
  });
});

describe('review fix: built file', () => {
  it('compiles as a plain browser script', async () => {
    const { readFileSync } = await import('node:fs');
    const { Script } = await import('node:vm');
    const html = readFileSync(new URL('../gcode-modifier.html', import.meta.url), 'utf8');
    for (const [, code] of html.matchAll(/<script>([\s\S]*?)<\/script>/g)) new Script(code);
  });
});

describe('review fix: raft', () => {
  it('counts a raft under the part as a bed aid', () => {
    const layers = first => ({ 0: first, ...Object.fromEntries(Array.from({ length: 29 }, (_, i) => [i + 1, square(150)])) });
    const grip = first => of(run(layers(first), profileFor({ material: getMaterialProfile('ABS') })), 'lifting')[0].metadata.gripKpa;
    assert.strictEqual(grip(square(150, 'SUPPORT')), grip(square(150)) * 1.5);
  });
});

describe('review fix: what a measurement was printed in', () => {
  it('records the material the verdict was for, not the dropdown', async () => {
    const { measureContext } = await import('../src/outcome-ui.js');
    assert.deepStrictEqual(measureContext({ material: 'PETG + PLA' }, 'ASA', {}, 'enclosed'), { material: 'PETG', airTemp: 35 });
    assert.deepStrictEqual(measureContext({ material: null }, 'ASA', { roomTemp: 18 }, undefined), { material: 'ASA', airTemp: 18 });
    assert.strictEqual(measureContext({}, 'ASA', { chamberTemp: 50 }, 'heated').airTemp, 50);
  });
});

describe('review fix: hotend numbering differs from filament numbering', () => {
  const nozzleAt = lines => conditionsAt(scanConditions(lines), lines.length - 1).nozzle;

  it('follows filament_map to the hotend being heated', () => {
    const header = ['; filament_map = 2,1,2', '; physical_extruder_map = 1,0'];
    // slot 2 prints on hotend 0, so M104 T0 is the active nozzle
    assert.strictEqual(nozzleAt([...header, 'T0 H-1', 'M104 S220', 'M104 T0 S180 N0', 'T2 H-1', 'M104 T0 S245 N0', 'G1 X1']), 245);
    assert.strictEqual(nozzleAt([...header, 'T0 H-1', 'M104 S220', 'M104 T1 S150 N0', 'G1 X1']), 220);
  });

  it('treats every slot as the one hotend on a single-nozzle printer', () => {
    assert.strictEqual(nozzleAt(['; filament_map = 1,1,1', 'T0', 'M104 S180', 'T2', 'M104 T0 S245 N0', 'G1 X1']), 245);
  });
});
