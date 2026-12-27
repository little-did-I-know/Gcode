import { describe, it } from 'node:test';
import assert from 'node:assert';
import { getMaterialProfile } from '../src/material-profiles.js';
import { emptyProfile, resolveInputs } from '../src/print-profile.js';
import { strandArea, timeConstant, equilibrium, temperatureAt, secondsUntil, ambientAt } from '../src/thermal-model.js';

const inputs = resolveInputs(getMaterialProfile('PLA'), emptyProfile()).values;
const near = (a, b, t) => assert.ok(Math.abs(a - b) <= t, `${a} != ${b}`);
const strand = { width: 0.42, height: 0.2 };

describe('thermal model', () => {
  it('computes the rounded strand cross-section', () => {
    near(strandArea(0.42, 0.2), 7.54e-8, 0.01e-8);
  });

  it('cools faster with fan and with a strand underneath', () => {
    near(timeConstant(inputs, { ...strand, fan: 0, contact: false }), 20.5, 0.2);
    near(timeConstant(inputs, { ...strand, fan: 1, contact: false }), 4.67, 0.1);
    near(timeConstant(inputs, { ...strand, fan: 0, contact: true }), 1.83, 0.05);
  });

  it('settles between the air and the strand below, by how well each conducts', () => {
    const eq = equilibrium(inputs, { ...strand, fan: 0, airTemp: 22, belowTemp: 60 });
    near(eq, (0.0082 * 22 + 0.084 * 60) / 0.0922, 0.01);
    assert.strictEqual(equilibrium(inputs, { ...strand, fan: 0, airTemp: 22, belowTemp: null }), 22);
  });

  it('matches exponential cooling', () => {
    near(temperatureAt(215, 25, 10, 10), 25 + 190 / Math.E, 1e-9);
    near(secondsUntil(215, 22, 10, 60), 16.25, 0.05);
    assert.strictEqual(secondsUntil(215, 70, 10, 60), Infinity);
    assert.strictEqual(secondsUntil(50, 22, 10, 60), 0);
  });

  it('warms the air near a heated bed', () => {
    near(ambientAt(0, 22, 60), 60, 1e-9);
    near(ambientAt(100, 22, 60), 22, 0.01);
    assert.strictEqual(ambientAt(0, 22, null), 22);
  });
});
