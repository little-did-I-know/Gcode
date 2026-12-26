import { describe, it } from 'node:test';
import assert from 'node:assert';
import { getMaterialProfile } from '../src/material-profiles.js';
import { emptyProfile, resolveInputs } from '../src/print-profile.js';
import { bondAt, bridgeSag, overhangOf, liftOn, calibrate } from '../src/outcome-physics.js';

const inputsFor = type => resolveInputs(getMaterialProfile(type), emptyProfile()).values;
const pla = inputsFor('PLA');
const abs = inputsFor('ABS');
const strand = { width: 0.42, height: 0.2, fan: 0.4, nozzle: 215, airTemp: 22 };
const sag = (spanMm, extra = {}) => bridgeSag(pla, { ...strand, spanMm, ...extra });
const lift = (inputs, halfLengthMm, extra = {}) =>
  liftOn(inputs, { halfLengthMm, heightMm: 20, airTemp: 22, hasBrim: false, ...extra });

describe('outcome physics', () => {
  it('judges the bond from the temperature where strands meet', () => {
    assert.deepStrictEqual(bondAt(pla, { nozzle: 215, substrate: 40 }), { interfaceTemp: 127.5, verdict: 'fine' });
    assert.strictEqual(bondAt(pla, { nozzle: 190, substrate: -10 }).verdict, 'watch');
    assert.strictEqual(bondAt(pla, { nozzle: 130, substrate: 0 }).verdict, 'change');
  });

  it('passes a short bridge and fails a long one', () => {
    assert.ok(sag(34).sagMm > 0.75 && sag(34).sagMm < 1.0, sag(34).sagMm);
    assert.strictEqual(sag(34).verdict, 'change');
    assert.strictEqual(sag(8).verdict, 'fine');
    assert.ok(sag(100).sagMm > 3);
  });

  it('sags less with more fan', () => {
    assert.ok(sag(34, { fan: 1 }).sagMm < sag(34, { fan: 0 }).sagMm);
    assert.ok(sag(40).sagMm > sag(34).sagMm);
  });

  it('judges overhangs by how much of the strand hangs out', () => {
    const at = offset => overhangOf(pla, { offset, width: 0.42, height: 0.2 });
    assert.strictEqual(at(0.1).verdict, 'fine');
    assert.ok(Math.abs(at(0.2).angleDeg - 45) < 0.01);
    assert.strictEqual(at(0.2).verdict, 'fine');
    assert.strictEqual(at(0.4).verdict, 'change');
    assert.strictEqual(at(Infinity).unsupported, 1);
    assert.strictEqual(overhangOf(pla, { offset: 0.4, width: 0.42, height: 0.2, cleanAngle: 70 }).verdict, 'fine');
  });

  it('lifts large flat parts and shrinking materials first', () => {
    assert.strictEqual(lift(pla, 14).verdict, 'fine');
    assert.strictEqual(lift(pla, 106).verdict, 'watch');
    assert.strictEqual(lift(abs, 106).verdict, 'change');
    assert.ok(lift(abs, 106, { airTemp: 60 }).ratio < lift(abs, 106).ratio);
    assert.ok(lift(abs, 106, { hasBrim: true }).ratio < lift(abs, 106).ratio);
  });

  it('corrects estimates from measured results', () => {
    const base = bridgeSag(pla, { ...strand, fan: 1, nozzle: 210, spanMm: 20 }).sagMm;
    const c = calibrate(pla, [{ kind: 'bridge', spanMm: 20, sagMm: base * 2 }], 210);
    assert.ok(Math.abs(c.bridge - 2) < 0.01, c.bridge);
    assert.deepStrictEqual(c.calibrated, { bridge: true, overhang: false, lift: false });

    const lifted = calibrate(pla, [{ kind: 'lift', halfLengthMm: 14, heightMm: 20, lifted: true }], 210);
    assert.strictEqual(lift(pla, 14, { factor: lifted.lift }).verdict, 'change');
    const held = calibrate(pla, [{ kind: 'lift', halfLengthMm: 106, heightMm: 20, lifted: false }], 210);
    assert.ok(lift(pla, 106, { factor: held.lift }).ratio < 1);

    assert.strictEqual(calibrate(pla, [{ kind: 'overhang', angleDeg: 55 }, { kind: 'overhang', angleDeg: 65 }], 210).overhang, 65);
  });

  it('ignores empty or nonsense measurements', () => {
    const c = calibrate(pla, [{ kind: 'bridge', spanMm: 'x', sagMm: 1 }, { kind: 'overhang' }, { kind: 'nope' }], 210);
    assert.deepStrictEqual(c, { bridge: 1, overhang: null, lift: 1, calibrated: { bridge: false, overhang: false, lift: false } });
  });
});
