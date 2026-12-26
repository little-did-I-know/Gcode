import { describe, it } from 'node:test';
import assert from 'node:assert';
import { beadSize, layerStepFor, resolveFilamentColor, packLayerBeads, buildStrandShape } from '../src/beads.js';

const mv = (len, e) => ({ x1: 0, y1: 0, x2: len, y2: 0, eLength: e });
const none = { width: null, height: null };

describe('beadSize and layerStepFor', () => {
  it('prefers slicer comments', () => {
    assert.deepStrictEqual(beadSize(mv(10, 1), { width: 0.5, height: 0.3 }, 0.2), { width: 0.5, height: 0.3 });
  });

  it('computes width from extruded volume', () => {
    const s = beadSize(mv(10, 0.33258), none, 0.2);
    assert.ok(Math.abs(s.width - 0.4429) < 0.001, String(s.width));
    assert.strictEqual(s.height, 0.2);
  });

  it('stays finite and clamped for no-E and extreme moves', () => {
    assert.strictEqual(beadSize(mv(10, 0), none, 0.2).width, 0.42);
    assert.strictEqual(beadSize(mv(0, 1), none, 0.2).width, 0.42);
    assert.strictEqual(beadSize(mv(0.01, 50), none, 0.2).width, 2.0);
    assert.strictEqual(beadSize(mv(10, 1), { width: 99, height: 9 }, 0.2).height, 1.2);
  });

  it('falls back to 0.2 for a non-positive layer step', () => {
    assert.strictEqual(layerStepFor([{ zHeight: 5 }, { zHeight: 0.2 }], 1), 0.2);
    assert.strictEqual(layerStepFor([{ zHeight: null }], 0), 0.2);
    assert.ok(Math.abs(layerStepFor([{ zHeight: 0.3 }, { zHeight: 0.6 }], 1) - 0.3) < 1e-9);
  });
});

describe('resolveFilamentColor', () => {
  it('takes the override, then the header, then neutral', () => {
    assert.strictEqual(resolveFilamentColor(0, { 0: '#ff0000' }, ['#00ff00']), '#ff0000');
    assert.strictEqual(resolveFilamentColor(0, {}, ['#00ff00']), '#00ff00');
    assert.strictEqual(resolveFilamentColor(7, {}, ['#00ff00']), '#b8b8b8');
    assert.strictEqual(resolveFilamentColor(0, {}, [null]), '#b8b8b8');
  });
});

describe('packLayerBeads', () => {
  const parserStub = { filamentDiameters: [], strandStateAt: () => ({ tool: 1, width: 0.5, height: 0.2 }) };
  const seg = (extrude, x2, type = 'FILL') => ({ x1: 0, y1: 0, x2, y2: 0, eLength: 1, extrude, type, lineIndex: 0 });

  it('packs only visible extrusions and keeps a per-move prefix', () => {
    const moves = [seg(true, 5), seg(false, 9), seg(true, 5, 'SKIRT'), seg(true, 0), seg(true, 7)];
    const r = packLayerBeads(moves, { parser: parserStub, zTop: 0.4, layerStep: 0.2, isVisible: m => m.type !== 'SKIRT' });
    assert.strictEqual(r.count, 2);
    assert.deepStrictEqual([...r.prefix], [0, 1, 1, 1, 1, 2]);
    assert.strictEqual(r.data.length, 16);
    assert.deepStrictEqual([...r.data.slice(8, 12)], [0, 0, 7, 0]);
    assert.strictEqual(r.data[15], 1);
  });

  it('builds a closed strand shape', () => {
    assert.strictEqual(buildStrandShape(8).length, 8 * 6 * 3);
    assert.strictEqual(buildStrandShape(4).length, 4 * 6 * 3);
  });
});
