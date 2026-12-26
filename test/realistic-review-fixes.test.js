import { describe, it, after } from 'node:test';
import assert from 'node:assert';
import { GcodeParser } from '../src/parser.js';
import { GcodeViewer3D } from '../src/viewer3d.js';
import { FilamentPicker } from '../src/filament-picker.js';

const element = () => ({
  style: {}, children: [],
  append(...c) { this.children.push(...c); },
  appendChild(c) { this.children.push(c); },
  replaceChildren(...c) { this.children = c; },
});
const find = (el, cls) => el.className === cls ? el
  : (el.children || []).map(c => find(c, cls)).find(Boolean);

describe('Realistic view review fixes', () => {
  after(() => { delete globalThis.document; });

  it('colour picks apply to the current overrides after a new file is loaded', () => {
    globalThis.document = { createElement: element };
    const container = element();
    const parser = { strandEvents: [], layerMoves: {}, filamentColours: [] };
    const first = {}, second = {};
    FilamentPicker.render(container, parser, first, () => {});
    FilamentPicker.render(container, { ...parser, strandEvents: [] }, second, () => {});
    const swatch = find(container, 'filament-swatch');
    swatch.value = '#0000ff';
    swatch.onchange();
    assert.deepStrictEqual([first, second], [{}, { 0: '#0000ff' }]);
  });

  it('parser reports that it is parsing until it is done', async () => {
    const parser = new GcodeParser();
    let during;
    await parser.parseAsync(';LAYER:0\nG1 X1 E1', 'a.gcode', () => { during = parser.parsing; });
    assert.strictEqual(during, true);
    assert.strictEqual(parser.parsing, false);
  });

  it('drops cached strands and draws nothing realistic while the file is parsing', () => {
    let cleared = false;
    const viewer = { _p: () => ({ parsing: true }), _realistic: { clear: () => { cleared = true; } } };
    assert.strictEqual(GcodeViewer3D.prototype._drawRealistic.call(viewer, null, 0), false);
    assert.strictEqual(cleared, true);
  });

  it('hides the picker and build status in Warp view', () => {
    let hidden = false, status = 'Building';
    const hide = FilamentPicker.hide;
    FilamentPicker.hide = () => { hidden = true; };
    GcodeViewer3D.prototype.render.call({
      gl: {}, _w: 1, _h: 1, review: false, _warpViewActive: true,
      _p: () => ({ bounds: {} }), _updateToolheadHud() {}, clearBackground() {},
      _getMVP() {}, _drawGrid() {}, _buildWarpMesh: () => null,
      _setRealisticStatus: text => { status = text; },
    }, 0);
    FilamentPicker.hide = hide;
    assert.deepStrictEqual([hidden, status], [true, '']);
  });
});
