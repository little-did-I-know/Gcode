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
    assert.match(f.description, /3[34] mm/);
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

describe('OutcomeEngine reruns', () => {
  it('lets the newest run win when a change arrives mid-analysis', async () => {
    const layers = { ...bridgeFile(34) };
    for (let n = 2; n < 60; n++) layers[n] = [move(0, 0, 34, 0)];
    const engine = new OutcomeEngine();
    const first = engine.analyzeAsync(layers, profileFor());
    const _printProfile = { ...emptyProfile(), measured: [{ kind: 'bridge', spanMm: 34, sagMm: 2 }] };
    engine.analyze(layers, profileFor({ _printProfile })); // e.g. a redraw that needs results now
    await first;
    const expected = run(layers, profileFor({ _printProfile }));
    assert.deepStrictEqual(engine.getFindings(), expected.getFindings());
  });
});

describe('OutcomeEngine on real slicer output', () => {
  it('does not judge sacrificial structures', () => {
    for (const type of ['PRIME TOWER', 'SUPPORT', 'SUPPORT-INTERFACE', 'WIPE TOWER']) {
      const layers = bridgeFile(34);
      layers[1] = [{ ...layers[1][0], type }, move(0, 9, 20, 9, type)];
      assert.deepStrictEqual(run(layers).getFindings(), [], type);
    }
  });

  it('treats a switched-off bed or chamber as room temperature, not 0 °C', () => {
    const square = [move(0, 0, 150, 0), move(150, 0, 150, 150), move(150, 150, 0, 150), move(0, 150, 0, 0)];
    const layers = Object.fromEntries(Array.from({ length: 30 }, (_, i) => [i, square]));
    const off = run(layers, profileFor({ _parsedLines: ['M140 S0', 'M141 S0', 'M104 S215'], _layers: [] }));
    const [f] = of(off, 'lifting');
    assert.match(f.description, /air 22 °C/);
    assert.ok(off.getOverlayData('interface-temp', 1, 0) > 100);
  });

  it('pauses for the page during one very large layer set, not only every 20 layers', async () => {
    const many = Array.from({ length: 30000 }, (_, i) => move((i % 200) * 11, Math.floor(i / 200), (i % 200) * 11 + 10, Math.floor(i / 200)));
    const seen = [];
    await new OutcomeEngine().analyzeAsync({ 0: many, 1: many, 2: many }, profileFor(), p => seen.push(p));
    assert.ok(seen.length >= 3, seen.length);
  });
});

describe('OutcomeEngine over slicer supports', () => {
  // supports stop one layer short of the part, leaving a release gap
  const supports = Array.from({ length: 18 }, (_, i) => move(i * 2, -5, i * 2, 5, 'SUPPORT'));
  const layers = top => ({
    0: [move(0, -5, 0, 5), move(34, -5, 34, 5), ...supports],
    1: [move(0, -5, 0, 5), move(34, -5, 34, 5)],
    2: [move(0, 0, 34, 0, top), move(0.5, 0.5, 33.5, 0.5, top)],
  });
  const zs = { _layers: [{ number: 0, zHeight: 0.2 }, { number: 1, zHeight: 0.4 }, { number: 2, zHeight: 0.6 }] };

  it('treats a surface above a support and its release gap as held', () => {
    for (const type of ['BRIDGE', 'WALL-OUTER']) {
      const found = run(layers(type), profileFor(zs)).getFindings();
      assert.deepStrictEqual(found.filter(f => f.category === 'bridge' || f.category === 'overhang'), [], type);
    }
  });

  it('still reports the span when the support is far below', () => {
    const far = { _layers: [{ number: 0, zHeight: 0.2 }, { number: 1, zHeight: 3 }, { number: 2, zHeight: 3.2 }] };
    assert.strictEqual(of(run(layers('BRIDGE'), profileFor(far)), 'bridge').length, 1);
  });
});

describe('OutcomeEngine - support-only layers', () => {
  // part layers at 0.2, 0.4, 0.6 with support printed alone between them
  const withSupportLayers = shift => ({
    layers: {
      0: [move(0, 0, 20, 0)],
      1: [move(30, 0, 40, 0, 'SUPPORT')],
      2: [move(0, shift, 20, shift)],
      3: [move(30, 0, 40, 0, 'SUPPORT')],
      4: [move(0, 2 * shift, 20, 2 * shift)],
    },
    profile: profileFor({ _layers: [0.2, 0.3, 0.4, 0.5, 0.6].map((zHeight, number) => ({ number, zHeight })) }),
  });

  it('compares a part layer with the part layer under it', () => {
    const { layers, profile } = withSupportLayers(0);
    assert.deepStrictEqual(of(run(layers, profile), 'overhang'), []);
  });

  it('still merges an overhang that continues past them', () => {
    const { layers, profile } = withSupportLayers(0.35);
    const found = of(run(layers, profile), 'overhang');
    assert.strictEqual(found.length, 1);
    assert.strictEqual(found[0].location.layer, 2);
  });
});

describe('OutcomeEngine - strands leading into or out of a bridge', () => {
  // a 34 mm crossing that carries on past the far support for `tail` mm
  const layers = tail => ({
    0: [move(0, -5, 0, 5), move(34, -5, 34, 5)],
    1: [move(0, 0, 34, 0, 'OVERHANG'), move(34, 0, 34 + tail, 0)],
  });

  it('counts a tail under 1 mm as part of the bridge', () => {
    const engine = run(layers(0.6));
    assert.strictEqual(of(engine, 'bridge').length, 1);
    assert.deepStrictEqual(of(engine, 'overhang'), []);
  });

  it('still judges a longer strand hanging past the support', () => {
    assert.strictEqual(of(run(layers(6)), 'overhang').length, 1);
  });
});
