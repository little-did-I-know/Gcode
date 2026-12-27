import { describe, it } from 'node:test';
import assert from 'node:assert';
import { scanConditions, conditionsAt } from '../src/print-conditions.js';

describe('print conditions', () => {
  const events = scanConditions(['M140 S60', 'M104 S215', 'G1 X1', 'M106 S128', 'M106 P2 S255', 'M104 S0']);

  it('reports what was set up to a line', () => {
    assert.deepStrictEqual(conditionsAt(events, 2), { nozzle: 215, bed: 60, chamber: null, fan: 0 });
  });

  it('ignores aux fans and the nozzle being switched off', () => {
    assert.strictEqual(conditionsAt(events, 5).fan, 128 / 255);
    assert.strictEqual(conditionsAt(events, 5).nozzle, 215);
  });

  it('reads chamber temperature, part fan P1 and fan off', () => {
    const ev = scanConditions(['M191 S60', 'M106 P1 S255', 'M107']);
    assert.strictEqual(conditionsAt(ev, 1).chamber, 60);
    assert.strictEqual(conditionsAt(ev, 1).fan, 1);
    assert.strictEqual(conditionsAt(ev, 2).fan, 0);
  });

  it('reports unknowns when temperatures are hidden in a macro', () => {
    assert.deepStrictEqual(conditionsAt(scanConditions(['START_PRINT']), 0), { nozzle: null, bed: null, chamber: null, fan: 0 });
  });
});

describe('print conditions - chamber off', () => {
  it('reads M141 S0 as heater off, not a 0 °C chamber', () => {
    const ev = scanConditions(['M141 S60', 'M141 S0']);
    assert.strictEqual(conditionsAt(ev, 1).chamber, null);
  });
});
