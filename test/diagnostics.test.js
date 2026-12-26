import { describe, it, beforeEach, afterEach } from 'node:test';
import assert from 'node:assert';
import { Diagnostics } from '../src/diagnostics.js';

// diagnostics.js reads several app-level singletons as bare globals
// (motionAnalyzer, analysisProfile, flowAnalyzer, structuralAnalyzer,
// retractionAnalyzer, thermalAnalyzer); there is no app shell in the suite.
const STUBBED_GLOBALS = [
  'motionAnalyzer', 'analysisProfile', 'flowAnalyzer',
  'structuralAnalyzer', 'retractionAnalyzer', 'thermalAnalyzer',
  'fanProfileEngine', 'switchTab', 'renderFanRules', 'renderFanCurve', 'showToast',
];

function makeParser({ layerCount, layerMoves = {} }) {
  return {
    layers: Array.from({ length: layerCount }, (_, i) => ({ number: i })),
    layerMoves,
  };
}

function extrudeMove(x1, y1, x2, y2, feedRate, eLength) {
  return { x1, y1, x2, y2, feedRate, eLength, extrude: true };
}

function travelMove(x1, y1, x2, y2) {
  return { x1, y1, x2, y2, extrude: false };
}

describe('Diagnostics', () => {
  beforeEach(() => {
    Diagnostics.warnings = [];
    // Default: flowAnalyzer present with no findings so _checkFlow's guard passes.
    globalThis.flowAnalyzer = { _findings: [] };
  });
  afterEach(() => {
    for (const g of STUBBED_GLOBALS) delete globalThis[g];
  });

  describe('_checkLayerTime', () => {
    it('does nothing when motionAnalyzer is unavailable', () => {
      const parserRef = makeParser({ layerCount: 3 });
      Diagnostics.scan(parserRef);
      assert.strictEqual(Diagnostics.warnings.length, 0);
    });

    it('flags a layer under the default 8s minimum, but not layer 0', () => {
      globalThis.motionAnalyzer = { _layerTimes: new Map([[0, 2], [1, 3]]) };
      const parserRef = makeParser({ layerCount: 2 });
      Diagnostics.scan(parserRef);
      const w = Diagnostics.warnings.find(w => w.category === 'Cooling');
      assert.ok(w, 'expected a Cooling warning');
      assert.strictEqual(w.severity, 'warning');
      assert.deepStrictEqual(w.layers, [1]);
    });

    it('escalates to critical for a run of more than 5 consecutive fast layers', () => {
      const times = new Map();
      for (let i = 1; i <= 6; i++) times.set(i, 3);
      globalThis.motionAnalyzer = { _layerTimes: times };
      const parserRef = makeParser({ layerCount: 7 });
      Diagnostics.scan(parserRef);
      const w = Diagnostics.warnings.find(w => w.category === 'Cooling');
      assert.strictEqual(w.severity, 'critical');
    });

    it('honors a custom minLayerTime from analysisProfile', () => {
      globalThis.motionAnalyzer = { _layerTimes: new Map([[1, 4]]) };
      globalThis.analysisProfile = { material: { minLayerTime: 2 } };
      const parserRef = makeParser({ layerCount: 2 });
      Diagnostics.scan(parserRef);
      assert.strictEqual(Diagnostics.warnings.find(w => w.category === 'Cooling'), undefined);
    });
  });

  describe('_checkFlow', () => {
    it('flags flow variance >30% recurring across more than 5 layers', () => {
      const layerMoves = {};
      for (let i = 1; i <= 6; i++) {
        layerMoves[i] = [
          extrudeMove(0, 0, 10, 0, 6000, 1), // flow = 10
          extrudeMove(10, 0, 20, 0, 6000, 2), // flow = 20, +100% change
        ];
      }
      const parserRef = makeParser({ layerCount: 7, layerMoves });
      Diagnostics.scan(parserRef);
      const w = Diagnostics.warnings.find(w => w.category === 'Flow');
      assert.ok(w, 'expected a Flow warning');
      assert.strictEqual(w.severity, 'warning');
    });

    it('does not flag stable flow', () => {
      const layerMoves = {};
      for (let i = 1; i <= 6; i++) {
        layerMoves[i] = [
          extrudeMove(0, 0, 10, 0, 6000, 1),
          extrudeMove(10, 0, 20, 0, 6000, 1.02),
        ];
      }
      const parserRef = makeParser({ layerCount: 7, layerMoves });
      Diagnostics.scan(parserRef);
      assert.strictEqual(Diagnostics.warnings.find(w => w.category === 'Flow'), undefined);
    });
  });

  describe('_checkFirstLayer', () => {
    it('flags a fast first-layer average speed', () => {
      const layerMoves = { 0: [extrudeMove(0, 0, 10, 0, 4000, 1), extrudeMove(10, 0, 20, 0, 4000, 1)] };
      const parserRef = makeParser({ layerCount: 1, layerMoves });
      Diagnostics.scan(parserRef);
      const w = Diagnostics.warnings.find(w => w.id === 'first-layer-speed');
      assert.ok(w, 'expected a first-layer-speed warning');
      assert.deepStrictEqual(w.layers, [0]);
    });

    it('does not flag a slow first layer', () => {
      const layerMoves = { 0: [extrudeMove(0, 0, 10, 0, 1200, 1)] };
      const parserRef = makeParser({ layerCount: 1, layerMoves });
      Diagnostics.scan(parserRef);
      assert.strictEqual(Diagnostics.warnings.find(w => w.id === 'first-layer-speed'), undefined);
    });
  });

  describe('_checkLongTravel', () => {
    it('flags more than 10 layers with long travel moves', () => {
      const layerMoves = {};
      for (let i = 1; i <= 11; i++) layerMoves[i] = [travelMove(0, 0, 25, 0)];
      const parserRef = makeParser({ layerCount: 12, layerMoves });
      Diagnostics.scan(parserRef);
      const w = Diagnostics.warnings.find(w => w.category === 'Travel');
      assert.ok(w, 'expected a Travel warning');
      assert.strictEqual(w.severity, 'info');
    });

    it('does not flag a handful of long travels', () => {
      const layerMoves = {};
      for (let i = 1; i <= 3; i++) layerMoves[i] = [travelMove(0, 0, 25, 0)];
      const parserRef = makeParser({ layerCount: 4, layerMoves });
      Diagnostics.scan(parserRef);
      assert.strictEqual(Diagnostics.warnings.find(w => w.category === 'Travel'), undefined);
    });
  });

  describe('scanDeep', () => {
    it('_checkOverhangs surfaces warning/critical structural findings, grouped by severity', () => {
      globalThis.structuralAnalyzer = {
        _findings: [
          { category: 'overhang', severity: 'warning', location: { layer: 2 } },
          { category: 'bridge', severity: 'critical', location: { layer: 5 } },
          { category: 'overhang', severity: 'info', location: { layer: 9 } }, // ignored: info
        ],
      };
      Diagnostics.scanDeep();
      const w = Diagnostics.warnings.find(w => w.category === 'Structure');
      assert.ok(w, 'expected a Structure warning');
      assert.strictEqual(w.severity, 'critical');
      assert.ok(w.message.includes('2 overhang/bridge issues'));
    });

    it('_checkRetraction surfaces more than 5 retraction findings', () => {
      globalThis.retractionAnalyzer = {
        _findings: Array.from({ length: 6 }, (_, i) => ({ location: { layer: i } })),
      };
      Diagnostics.scanDeep();
      const w = Diagnostics.warnings.find(w => w.category === 'Retraction');
      assert.ok(w, 'expected a Retraction warning');
    });

    it('_checkRetraction stays quiet for 5 or fewer findings', () => {
      globalThis.retractionAnalyzer = {
        _findings: Array.from({ length: 5 }, (_, i) => ({ location: { layer: i } })),
      };
      Diagnostics.scanDeep();
      assert.strictEqual(Diagnostics.warnings.find(w => w.category === 'Retraction'), undefined);
    });

    it('_checkWarpRisk surfaces non-info warp-failure findings', () => {
      globalThis.thermalAnalyzer = {
        _findings: [
          { category: 'warp-failure', severity: 'critical', title: 'Severe lift risk' },
          { category: 'warp-failure', severity: 'info', title: 'Minor' },
        ],
      };
      Diagnostics.scanDeep();
      const w = Diagnostics.warnings.find(w => w.category === 'Warping');
      assert.ok(w, 'expected a Warping warning');
      assert.strictEqual(w.severity, 'critical');
      assert.ok(w.message.includes('Severe lift risk'));
    });

    it('adds to, rather than resetting, the warnings scan() already found', () => {
      globalThis.motionAnalyzer = { _layerTimes: new Map([[1, 3]]) };
      globalThis.thermalAnalyzer = {
        _findings: [{ category: 'warp-failure', severity: 'warning', title: 'x' }],
      };
      const parserRef = makeParser({ layerCount: 2 });
      Diagnostics.scan(parserRef);
      assert.strictEqual(Diagnostics.warnings.length, 1);
      Diagnostics.scanDeep();
      assert.strictEqual(Diagnostics.warnings.length, 2);
    });
  });

  describe('_addWarning', () => {
    it('does not add a duplicate id', () => {
      Diagnostics._addWarning('dup', 'Cat', 'info', 'msg', [], null);
      Diagnostics._addWarning('dup', 'Cat', 'info', 'msg', [], null);
      assert.strictEqual(Diagnostics.warnings.length, 1);
    });
  });

  describe('getSeverityCounts', () => {
    it('tallies by severity', () => {
      Diagnostics.warnings = [
        { severity: 'critical' }, { severity: 'warning' }, { severity: 'warning' }, { severity: 'info' },
      ];
      assert.deepStrictEqual(Diagnostics.getSeverityCounts(), { critical: 1, warning: 2, info: 1, total: 4 });
    });
  });

  describe('_checkLayerTime fix action', () => {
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
});
