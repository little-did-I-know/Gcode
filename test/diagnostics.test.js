import { describe, it, beforeEach, afterEach } from 'node:test';
import assert from 'node:assert';
import { Diagnostics } from '../src/diagnostics.js';

// diagnostics.js reads several app-level singletons as bare globals; there is
// no app shell in the suite.
const STUBBED_GLOBALS = [
  'motionAnalyzer', 'analysisProfile', 'flowAnalyzer', 'fanProfileEngine',
  'switchTab', 'renderFanRules', 'renderFanCurve', 'showToast',
];

function makeParser({ layerCount, layerMoves = {} }) {
  return {
    layers: Array.from({ length: layerCount }, (_, i) => ({ number: i })),
    layerMoves,
  };
}

describe('Diagnostics._checkLayerTime fix action', () => {
  beforeEach(() => {
    Diagnostics.warnings = [];
    globalThis.flowAnalyzer = { _findings: [] };
  });
  afterEach(() => {
    for (const g of STUBBED_GLOBALS) delete globalThis[g];
  });

  it('offers a "Boost fan to 100%" modify action, not just navigation', () => {
    globalThis.motionAnalyzer = { _layerTimes: new Map([[1, 3], [2, 3]]) };
    const parserRef = makeParser({ layerCount: 3 });
    Diagnostics.scan(parserRef);

    const w = Diagnostics.warnings.find(w => w.category === 'Cooling');
    assert.ok(w, 'expected a Cooling warning');
    assert.strictEqual(w.action.type, 'modify');
    assert.strictEqual(w.action.label, 'Boost fan to 100%');
  });

  it('running the fix action adds a fan-profile rule for exactly the affected layers', () => {
    globalThis.motionAnalyzer = { _layerTimes: new Map([[1, 3], [2, 3], [3, 3]]) };
    const addedRules = [];
    globalThis.fanProfileEngine = { addRule: (r) => addedRules.push(r) };
    const switched = [];
    globalThis.switchTab = (tab) => switched.push(tab);
    let renderedRules = false, renderedCurve = false, toasted = null;
    globalThis.renderFanRules = () => { renderedRules = true; };
    globalThis.renderFanCurve = () => { renderedCurve = true; };
    globalThis.showToast = (msg) => { toasted = msg; };

    const parserRef = makeParser({ layerCount: 4 });
    Diagnostics.scan(parserRef);
    const w = Diagnostics.warnings.find(w => w.category === 'Cooling');

    w.action.fn();

    assert.strictEqual(addedRules.length, 1);
    assert.deepStrictEqual(addedRules[0], { type: 'layer-range', startLayer: 1, endLayer: 3, channel: 0, speed: 100 });
    assert.deepStrictEqual(switched, ['cooling']);
    assert.ok(renderedRules, 'expected the fan rule list to re-render');
    assert.ok(renderedCurve, 'expected the fan curve to re-render');
    assert.ok(toasted && toasted.includes('Layers 1-3'));
  });

  it('the fix action does not throw when the app globals are unavailable (e.g. under test)', () => {
    globalThis.motionAnalyzer = { _layerTimes: new Map([[1, 3]]) };
    const parserRef = makeParser({ layerCount: 2 });
    Diagnostics.scan(parserRef);
    const w = Diagnostics.warnings.find(w => w.category === 'Cooling');
    assert.doesNotThrow(() => w.action.fn());
  });
});
