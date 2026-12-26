import { describe, it } from 'node:test';
import assert from 'node:assert';
import { getMaterialProfile } from '../src/material-profiles.js';
import { emptyProfile } from '../src/print-profile.js';
import { OutcomeEngine } from '../src/outcome-engine.js';

const LINES = ['M140 S60', 'M104 S215', 'M106 S102'];
const move = (x1, y1, x2, y2, type = 'WALL-OUTER', extrude = true) =>
  ({ x1, y1, x2, y2, type, extrude, feedRate: 3000, lineIndex: LINES.length });

const bridgeFile = span => ({
  0: [move(0, -5, 0, 5), move(span, -5, span, 5)],
  1: [move(0, 0, span, 0, 'BRIDGE')],
});

const profileFor = (extra = {}) => ({
  material: getMaterialProfile('PLA'),
  _parsedLines: LINES,
  _layers: [{ number: 0, zHeight: 0.2 }, { number: 1, zHeight: 0.4 }],
  ...extra,
});

function run(layerMoves, profile = profileFor()) {
  const engine = new OutcomeEngine();
  engine.analyze(layerMoves, profile);
  return engine;
}
const of = (engine, category) => engine.getFindings().filter(f => f.category === category);

describe('OutcomeEngine', () => {
  it('reports a long bridge with its measurements', () => {
    const engine = run(bridgeFile(34));
    const [f, ...rest] = of(engine, 'bridge');
    assert.strictEqual(rest.length, 0);
    assert.strictEqual(f.severity, 'critical');
    assert.strictEqual(f.engine, 'outcome');
    assert.strictEqual(f.location.layer, 1);
    assert.strictEqual(f.metadata.status, 'estimated');
    assert.ok(Math.abs(f.metadata.spanMm - 34) <= 1);
    assert.match(f.description, /34 mm/);
    assert.ok(engine.getOverlayData('sag', 1, 0) > 0.5);
    assert.strictEqual(engine.getSummary().verdict, 'change');
    assert.strictEqual(of(engine, 'overhang').length, 0, 'a bridge is not also an overhang');
  });

  it('passes a short bridge', () => {
    assert.strictEqual(of(run(bridgeFile(8)), 'bridge').length, 0);
  });

  it('marks results calibrated once a measurement exists', () => {
    const _printProfile = { ...emptyProfile(), measured: [{ kind: 'bridge', spanMm: 34, sagMm: 2 }] };
    const [f] = of(run(bridgeFile(34), profileFor({ _printProfile })), 'bridge');
    assert.strictEqual(f.metadata.status, 'calibrated');
  });

  it('reports a wall hanging past the one below, merged over layers', () => {
    const layers = { 0: [move(0, 0, 20, 0)], 1: [move(0, 0.35, 20, 0.35)], 2: [move(0, 0.7, 20, 0.7)] };
    const found = of(run(layers), 'overhang');
    assert.strictEqual(found.length, 1);
    assert.strictEqual(found[0].severity, 'critical');
    assert.match(found[0].title, /1-2/);
  });

  it('gives the temperature where a strand meets the one below', () => {
    const engine = run({ 0: [move(0, 0, 20, 0)], 1: [move(0, 0, 20, 0)] });
    const t = engine.getOverlayData('interface-temp', 1, 0);
    assert.ok(t > 100 && t < 215, t);
    assert.strictEqual(engine.getOverlayData('interface-temp', 0, 0), 0);
  });

  it('warns about a large ABS footprint lifting', () => {
    const square = [move(0, 0, 150, 0), move(150, 0, 150, 150), move(150, 150, 0, 150), move(0, 150, 0, 0)];
    const layers = Object.fromEntries(Array.from({ length: 30 }, (_, i) => [i, square]));
    const [f] = of(run(layers, profileFor({ material: getMaterialProfile('ABS'), _layers: [] })), 'lifting');
    assert.strictEqual(f.severity, 'critical');
    assert.strictEqual(f.location.layer, 0);
  });

  it('says nothing was analyzed when there are no layers', () => {
    const summary = run({}).getSummary();
    assert.strictEqual(summary.analyzed, false);
    assert.strictEqual(summary.verdict, null);
  });

  it('lists temperatures it had to assume', () => {
    const summary = run(bridgeFile(34), profileFor({ _parsedLines: ['START_PRINT'] })).getSummary();
    assert.strictEqual(summary.analyzed, true);
    assert.ok(summary.assumed.includes('nozzle temperature'));
    assert.ok(summary.assumed.includes('bed temperature'));
  });

  it('stays finite without layer heights', () => {
    const engine = run(bridgeFile(34), profileFor({ _layers: [{ number: 0, zHeight: null }, { number: 1, zHeight: null }] }));
    for (const f of engine.getFindings()) {
      for (const v of Object.values(f.metadata)) if (typeof v === 'number') assert.ok(Number.isFinite(v));
      assert.ok(Number.isFinite(f.location.xyz.z));
    }
    assert.ok(Number.isFinite(engine.getOverlayData('interface-temp', 1, 0)));
  });

  it('gives the same findings asynchronously', async () => {
    const engine = new OutcomeEngine();
    const seen = [];
    await engine.analyzeAsync(bridgeFile(34), profileFor(), p => seen.push(p));
    assert.deepStrictEqual(engine.getFindings(), run(bridgeFile(34)).getFindings());
    assert.strictEqual(seen.at(-1), 1);
  });
});
