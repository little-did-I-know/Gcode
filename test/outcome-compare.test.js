import { describe, it } from 'node:test';
import assert from 'node:assert';
import { compareOutcomes } from '../src/outcome-compare.js';

const result = (change, watch, titles = [], extra = {}) => ({
  summary: { analyzed: true, counts: { change, watch }, ...extra },
  findings: titles.map(title => ({ title })),
});

describe('compareOutcomes', () => {
  it('says so when nothing changed', () => {
    const same = result(1, 2, ['Weak bond (layers 4-9)']);
    assert.strictEqual(compareOutcomes(same, same).text, 'Will It Print: no difference (1 to change, 2 to watch)');
  });

  it('shows both counts and lists what appeared and what went away', () => {
    const out = compareOutcomes(result(1, 0, ['Weak bond (layers 4-9)']), result(0, 1, ['Bridge sag (layer 12)']));
    assert.strictEqual(out.text, 'Will It Print: before 1 to change, 0 to watch → after 0 to change, 1 to watch');
    assert.strictEqual(out.detail, 'New: Bridge sag (layer 12)\nGone: Weak bond (layers 4-9)');
  });

  it('says why when a side could not be checked', () => {
    const unchecked = { summary: { analyzed: false, reason: 'Layer numbers repeat.' }, findings: [] };
    assert.strictEqual(compareOutcomes(unchecked, result(0, 0)).text, 'Will It Print: could not check this file. Layer numbers repeat.');
  });
});
