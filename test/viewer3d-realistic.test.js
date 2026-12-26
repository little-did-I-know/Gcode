import { describe, it, beforeEach, after } from 'node:test';
import assert from 'node:assert';
import { GcodeViewer3D } from '../src/viewer3d.js';

const active = viewer => GcodeViewer3D.prototype.isRealisticActive.call(viewer);

describe('GcodeViewer3D.isRealisticActive', () => {
  beforeEach(() => {
    globalThis.realisticMode = true;
    globalThis.colorMode = 'motion-type';
    globalThis.LayerComparison = { active: false };
  });
  after(() => {
    delete globalThis.realisticMode;
    delete globalThis.colorMode;
    delete globalThis.LayerComparison;
  });

  it('is on for the plain 3D view when switched on', () => {
    assert.strictEqual(active({}), true);
  });

  it('gives way to the toggle, heatmaps, warp, comparison and review viewers', () => {
    assert.strictEqual(active({ review: true }), false);
    assert.strictEqual(active({ _warpViewActive: true }), false);
    globalThis.colorMode = 'speed';
    assert.strictEqual(active({}), false);
    globalThis.colorMode = 'motion-type';
    globalThis.LayerComparison.active = true;
    assert.strictEqual(active({}), false);
    globalThis.LayerComparison.active = false;
    globalThis.realisticMode = false;
    assert.strictEqual(active({}), false);
  });
});

describe('GcodeViewer3D view switch', () => {
  after(() => { delete globalThis.document; });

  it('marks the side that is actually being drawn', () => {
    const state = {};
    globalThis.document = {
      getElementById: id => ({ classList: { toggle: (_, on) => { state[id] = on; } } }),
    };
    const sync = realistic => GcodeViewer3D.prototype._syncRenderSwitch.call({ isRealisticActive: () => realistic });
    sync(true);
    assert.deepStrictEqual(state, { renderToolpathBtn: false, realisticToggle: true });
    sync(false);
    assert.deepStrictEqual(state, { renderToolpathBtn: true, realisticToggle: false });
  });
});
