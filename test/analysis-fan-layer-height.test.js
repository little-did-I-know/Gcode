// Fan speed and layer height must be read from any slicer's output.
import { describe, it } from 'node:test';
import assert from 'node:assert';
import { GcodeParser } from '../src/parser.js';
import { ThermalAnalyzer } from '../src/thermal-analyzer.js';
import { FlowAnalyzer } from '../src/flow-analyzer.js';
import { getMaterialProfile, DEFAULT_THRESHOLDS } from '../src/material-profiles.js';

async function parse(lines) {
  const parser = new GcodeParser();
  await parser.parseAsync(lines.join('\n'), 'test.gcode');
  return parser;
}

const profileFor = parser => ({
  material: getMaterialProfile('PLA'),
  thresholds: DEFAULT_THRESHOLDS,
  thermal: { depth: 50 },
  environment: {},
  _parsedLines: parser.lines,
  _layers: parser.layers,
  _strandStateAt: i => parser.strandStateAt(i),
});

// Bambu Studio layer markers, which have no ";LAYER:" comment
const bambuLayer = (n, z, body) => [
  '; CHANGE_LAYER', `; Z_HEIGHT: ${z}`, `; layer num/total_layer_count: ${n}/3`,
  `G1 Z${z}`, 'G1 X10 Y10 F6000', ...body,
];
const square = ['G1 X30 Y10 E1 F1200', 'G1 X30 Y30 E1', 'G1 X10 Y30 E1', 'G1 X10 Y10 E1'];

async function temperatureOnLastLayer(fanLines) {
  const parser = await parse(['M83', 'M104 S210', ...fanLines,
    ...bambuLayer(1, 0.2, square), ...bambuLayer(2, 0.4, square), ...bambuLayer(3, 0.6, square)]);
  for (const sync of [true, false]) {
    const thermal = new ThermalAnalyzer();
    if (sync) thermal.analyze(parser.layerMoves, profileFor(parser));
    else await thermal.analyzeAsync(parser.layerMoves, profileFor(parser));
    const i = parser.layerMoves[2].findIndex(m => m.extrude);
    const value = thermal.getOverlayData('temperature', 2, i);
    if (sync) var first = value; else assert.strictEqual(value, first, 'sync and async disagree');
  }
  return first;
}

describe('Thermal fan speed', () => {
  it('cools a Bambu Studio file when its fan is on', async () => {
    const off = await temperatureOnLastLayer(['M106 S0']);
    const on = await temperatureOnLastLayer(['M106 S255']);
    assert.ok(on < off, `fan on ${on} should be cooler than fan off ${off}`);
  });

  it('ignores the auxiliary fan', async () => {
    const off = await temperatureOnLastLayer(['M106 S0']);
    const aux = await temperatureOnLastLayer(['M106 S0', 'M106 P2 S255']);
    assert.strictEqual(aux, off);
  });

  it('weighs a fan change within a layer by the length printed at each speed', () => {
    const move = (lineIndex, x2) => ({ x1: 0, y1: 0, x2, y2: 0, extrude: true, lineIndex });
    const events = [{ lineIndex: 0, fan: 1 }, { lineIndex: 2, fan: 0 }];
    const fan = new ThermalAnalyzer()._layerFanSpeed([move(1, 30), move(3, 10)], events);
    assert.strictEqual(fan, 0.75);
  });
});

// A 0.45 mm wide line: E per mm depends on the layer height it was sliced for
const E_PER_MM = height => (height * (0.45 - height * (1 - Math.PI / 4))) / (Math.PI * 0.875 ** 2);
const line = height => `G1 X60 Y10 E${(50 * E_PER_MM(height)).toFixed(5)} F1200`;

async function widths(lines) {
  const parser = await parse(['M83', ...lines]);
  const flow = new FlowAnalyzer();
  flow.analyze(parser.layerMoves, profileFor(parser));
  return parser.layers.map(layer => {
    const moves = parser.layerMoves[layer.number];
    return flow.getOverlayData('line-width', layer.number, moves.findIndex(m => m.extrude));
  });
}
const near = (actual, height) => {
  const expected = 0.45 - height * (1 - Math.PI / 4);
  assert.ok(Math.abs(actual - expected) < 0.01, `width ${actual}, expected ${expected}`);
};

describe('Flow layer height', () => {
  it('uses the height the slicer writes, not the gap to an in-between support layer', async () => {
    const layer = (n, z) => bambuLayer(n, z, ['; LAYER_HEIGHT: 0.3', line(0.3)]);
    const [a, b, c] = await widths([...layer(1, 0.3), ...layer(2, 0.4), ...layer(3, 0.6)]);
    [a, b, c].forEach(w => near(w, 0.3));
  });

  it('works out the height from Z when the slicer writes none', async () => {
    const layer = (n, z) => [`;LAYER:${n}`, `G1 Z${z}`, 'G1 X10 Y10 F6000', line(n ? 0.3 : 0.24)];
    const [first, second] = await widths([...layer(0, 0.24), ...layer(1, 0.54)]);
    near(first, 0.24);
    near(second, 0.3);
  });

  it('starts again from the bed when the next object does', async () => {
    const layer = (n, z) => [`;LAYER:${n}`, `G1 Z${z}`, 'G1 X10 Y10 F6000', line(0.3)];
    const got = await widths([...layer(0, 0.3), ...layer(1, 0.6), ...layer(2, 0.3)]);
    got.forEach(w => near(w, 0.3));
  });
});
