import { describe, it } from 'node:test';
import assert from 'node:assert';
import { RealisticRenderer } from '../src/realistic.js';

// Records calls; WebGL itself is not available under node.
function stubGl() {
  const calls = [];
  const gl = new Proxy({}, {
    get(_, name) {
      if (/^[A-Z_0-9]+$/.test(name)) return name;
      return (...args) => {
        calls.push([name, ...args]);
        if (name === 'getAttribLocation') return 0;
        return {};
      };
    },
  });
  return { gl, calls, named: n => calls.filter(c => c[0] === n) };
}

const move = i => ({ x1: 0, y1: i, x2: 5, y2: i, eLength: 0.2, extrude: true, type: 'FILL', lineIndex: i });
const parser = {
  layers: [0, 1, 2].map(n => ({ number: n, zHeight: 0.2 * (n + 1) })),
  layerMoves: { 0: [move(0), move(1)], 1: [move(2), move(3)], 2: [move(4), move(5)] },
  filamentDiameters: [],
  strandStateAt: () => ({ tool: 0, width: 0.4, height: 0.2 }),
};
const all = () => true;
const frame = extra => ({
  mvp: new Float32Array(16), colors: new Float32Array(96), lightDir: [0, 0, 1], clipPlane: null,
  topLayer: 2, currentLayer: 2, moveLimit: null, light: false, ...extra,
});

describe('RealisticRenderer', () => {
  it('builds incrementally within its time budget', () => {
    const r = new RealisticRenderer(stubGl().gl);
    assert.deepStrictEqual(r.build(parser, 2, all, 0), { done: false, built: 1, total: 3, tooLarge: false });
    r.build(parser, 2, all, 0);
    assert.strictEqual(r.build(parser, 2, all, 0).done, true);
  });

  it('draws nothing stale after clear and starts over', () => {
    const s = stubGl();
    const r = new RealisticRenderer(s.gl);
    r.build(parser, 2, all);
    r.clear();
    r.draw(frame());
    assert.strictEqual(s.named('drawArraysInstanced').length, 0);
    assert.strictEqual(r.build(parser, 2, all, 0).built, 1);
  });

  it('refuses prints above the bead limit without allocating', () => {
    const s = stubGl();
    const r = new RealisticRenderer(s.gl, { maxBeads: 5 });
    const before = s.named('createBuffer').length;
    assert.strictEqual(r.build(parser, 2, all).tooLarge, true);
    assert.strictEqual(s.named('createBuffer').length, before);
  });

  it('limits only the current layer while simulating', () => {
    const s = stubGl();
    const r = new RealisticRenderer(s.gl);
    r.build(parser, 2, all);
    r.draw(frame({ moveLimit: 0 }));
    assert.deepStrictEqual(s.named('drawArraysInstanced').map(c => c[4]), [2, 2, 1]);
  });
});

describe('RealisticRenderer while the view is moving', () => {
  const vertices = (options, light) => {
    const s = stubGl();
    const r = new RealisticRenderer(s.gl, options);
    r.build(parser, 2, all);
    r.draw(frame({ light }));
    return s.named('drawArraysInstanced')[0][3];
  };

  it('keeps the full strand for small prints', () => {
    assert.strictEqual(vertices({}, true), 48);
    assert.strictEqual(vertices({}, false), 48);
  });

  it('draws only the top half of each strand for big prints, and only while moving', () => {
    assert.strictEqual(vertices({ lightAbove: 5 }, true), 12);
    assert.strictEqual(vertices({ lightAbove: 5 }, false), 48);
  });
});
