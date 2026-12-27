// Verdicts on real slicer output; see test/fixtures/cad/README.md for the models.
import { describe, it } from 'node:test';
import assert from 'node:assert';
import fs from 'node:fs';
import { GcodeParser } from '../src/parser.js';
import { getMaterialProfile } from '../src/material-profiles.js';
import { OutcomeEngine } from '../src/outcome-engine.js';

const DIR = new URL('./fixtures/sliced/bambu-studio/h2c-0.4/', import.meta.url);

async function analyze(name) {
  const parser = new GcodeParser();
  await parser.parseAsync(fs.readFileSync(new URL(name, DIR), 'utf8'), name);
  const engine = new OutcomeEngine();
  engine.analyze(parser.layerMoves, { material: getMaterialProfile('PLA'), _parsedLines: parser.lines, _layers: parser.layers });
  return engine;
}
const of = (engine, category) => engine.getFindings().filter(f => f.category === category);
const at = (finding, z) => Math.abs(finding.location.xyz.z - z) < 0.25;

describe('OutcomeEngine on sliced fixtures', () => {
  it('says an unsupported cantilever needs changing, not that it is a bridge', async () => {
    const engine = await analyze('16_support_cantilever_baseline.gcode');
    assert.deepStrictEqual(of(engine, 'bridge'), []);
    assert.ok(of(engine, 'overhang').some(f => f.severity === 'critical' && at(f, 14.2)), 'no overhang at the ledge');
    assert.strictEqual(engine.getSummary().verdict, 'change');
  });

  it('still measures the 24 mm bridge', async () => {
    const [f] = of(await analyze('08_bridge_spans_baseline.gcode'), 'bridge');
    assert.ok(f, 'bridge not reported');
    assert.ok(Math.abs(f.metadata.spanMm - 24) <= 1.5, f.metadata.spanMm);
  });
});

describe('OutcomeEngine with supports printed on their own in-between layers', () => {
  it('passes the supported cantilever', async () => {
    const engine = await analyze('16_support_cantilever_supports.gcode');
    assert.deepStrictEqual([...of(engine, 'overhang'), ...of(engine, 'bridge')].map(f => `${f.location.layer} ${f.title}`), []);
  });
});

describe('OutcomeEngine on walls resting between two lower lines', () => {
  it('finds no overhang on a flat plate', async () => {
    assert.deepStrictEqual(of(await analyze('13_warp_plate_baseline.gcode'), 'overhang'), []);
  });

  it('still reports the 60 degree wedge', async () => {
    for (const name of ['09_overhang_angles_baseline.gcode', '09_overhang_angles_supports.gcode']) {
      const found = of(await analyze(name), 'overhang');
      assert.ok(found.some(f => f.severity === 'critical'), name);
    }
  });
});

describe('OutcomeEngine where a wall starts just before a bridge', () => {
  it('finds no overhang under the bridges', async () => {
    const engine = await analyze('08_bridge_spans_baseline.gcode');
    assert.deepStrictEqual(of(engine, 'overhang'), []);
    assert.strictEqual(of(engine, 'bridge').length, 1);
  });
});
