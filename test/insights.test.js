import { describe, it, beforeEach, afterEach } from 'node:test';
import assert from 'node:assert';
import { Insights } from '../src/insights.js';

// insights.js reads app-level singletons (modifier, parser) and the browser's
// localStorage as bare globals; there is no app shell or DOM in the suite.
class FakeStorage {
  constructor() { this._data = {}; }
  getItem(k) { return Object.prototype.hasOwnProperty.call(this._data, k) ? this._data[k] : null; }
  setItem(k, v) { this._data[k] = String(v); }
}

function makeParserRef(lineCount, layerCount) {
  return { lines: new Array(lineCount), layers: new Array(layerCount) };
}

describe('Insights', () => {
  beforeEach(() => {
    globalThis.localStorage = new FakeStorage();
    globalThis.modifier = { modifications: [] };
  });
  afterEach(() => {
    delete globalThis.localStorage;
    delete globalThis.modifier;
    delete globalThis.parser;
  });

  it('pulls non-dismissed diagnostics warnings in as items', () => {
    const diagnosticsRef = {
      warnings: [
        { id: 'w1', category: 'Flow', severity: 'warning', message: 'msg', action: null },
      ],
    };
    Insights.generate(makeParserRef(10, 2), diagnosticsRef);
    assert.ok(Insights.items.some(i => i.id === 'w1'));
  });

  it('suggests adding a pause when none exist yet', () => {
    Insights.generate(makeParserRef(10, 2), { warnings: [] });
    assert.ok(Insights.items.some(i => i.id === 'suggest-pause'));
  });

  it('does not suggest a pause once one has been added', () => {
    globalThis.modifier.modifications = [{ type: 'pause' }];
    Insights.generate(makeParserRef(10, 2), { warnings: [] });
    assert.ok(!Insights.items.some(i => i.id === 'suggest-pause'));
  });

  it('suggests print recovery for large prints only', () => {
    Insights.generate(makeParserRef(10, 50), { warnings: [] });
    assert.ok(!Insights.items.some(i => i.id === 'suggest-recovery'));

    Insights.generate(makeParserRef(10, 201), { warnings: [] });
    assert.ok(Insights.items.some(i => i.id === 'suggest-recovery'));
  });

  it('tips about measurement mode until it has been used once', () => {
    Insights.generate(makeParserRef(10, 2), { warnings: [] });
    assert.ok(Insights.items.some(i => i.id === 'tip-measure'));

    globalThis.localStorage.setItem('gcode_measure_used', '1');
    Insights.generate(makeParserRef(10, 2), { warnings: [] });
    assert.ok(!Insights.items.some(i => i.id === 'tip-measure'));
  });

  it('sorts items by severity: critical, then warning, then info', () => {
    const diagnosticsRef = {
      warnings: [
        { id: 'i1', category: 'X', severity: 'info', message: 'm', action: null },
        { id: 'c1', category: 'X', severity: 'critical', message: 'm', action: null },
        { id: 'w1', category: 'X', severity: 'warning', message: 'm', action: null },
      ],
    };
    Insights.generate(makeParserRef(10, 2), diagnosticsRef);
    const order = Insights.items.map(i => i.severity);
    assert.strictEqual(order.indexOf('critical'), 0);
    assert.ok(order.indexOf('warning') < order.indexOf('info'));
  });

  it('caps items at 10', () => {
    const warnings = Array.from({ length: 15 }, (_, i) => (
      { id: 'w' + i, category: 'X', severity: 'info', message: 'm', action: null }
    ));
    Insights.generate(makeParserRef(10, 2), { warnings });
    assert.strictEqual(Insights.items.length, 10);
  });

  it('dismiss removes an item and it stays gone for the same file', () => {
    globalThis.parser = makeParserRef(10, 2);
    const diagnosticsRef = { warnings: [{ id: 'w1', category: 'X', severity: 'info', message: 'm', action: null }] };
    Insights.generate(makeParserRef(10, 2), diagnosticsRef);
    assert.ok(Insights.items.some(i => i.id === 'w1'));

    Insights.dismiss('w1');
    assert.ok(!Insights.items.some(i => i.id === 'w1'));

    // Re-generating for the same file (same line/layer counts) keeps it dismissed.
    Insights.generate(makeParserRef(10, 2), diagnosticsRef);
    assert.ok(!Insights.items.some(i => i.id === 'w1'));
  });

  it('dismissAll clears every current item and persists the dismissal', () => {
    globalThis.parser = makeParserRef(10, 2);
    Insights.generate(makeParserRef(10, 2), { warnings: [] }); // seeds suggest-pause / tip-measure
    assert.ok(Insights.items.length > 0);

    Insights.dismissAll();
    assert.strictEqual(Insights.items.length, 0);

    Insights.generate(makeParserRef(10, 2), { warnings: [] });
    assert.strictEqual(Insights.items.length, 0);
  });
});
