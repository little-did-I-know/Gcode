import { describe, it } from 'node:test';
import assert from 'node:assert';
import { usedSlots, searchCatalog } from '../src/filament-picker.js';

describe('usedSlots', () => {
  it('lists slots the print uses, including slot 0 printed before the first tool change', () => {
    const events = [{ tool: 2, lineIndex: 0 }, { tool: 1, lineIndex: 9 }, { tool: 2, lineIndex: 12 }];
    assert.deepStrictEqual(usedSlots({ strandEvents: events, layerMoves: {} }), [1, 2]);
    assert.deepStrictEqual(usedSlots({ strandEvents: [], layerMoves: {} }), [0]);
    const late = { strandEvents: [{ tool: 2, lineIndex: 50 }], layerMoves: { 0: [{ extrude: true, lineIndex: 10 }] } };
    assert.deepStrictEqual(usedSlots(late), [0, 2]);
  });
});

describe('searchCatalog', () => {
  it('matches every word against material and name, case-insensitively', () => {
    assert.ok(searchCatalog('pla basic orange').some(([, n]) => n === 'Orange'));
    assert.ok(searchCatalog('PLA').length <= 20);
    assert.deepStrictEqual(searchCatalog('zzzz'), []);
    assert.deepStrictEqual(searchCatalog('  '), []);
  });
});
