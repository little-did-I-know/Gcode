import { describe, it } from 'node:test';
import assert from 'node:assert';
import { getMaterialProfile } from '../src/material-profiles.js';
import { PROFILE_FIELDS, emptyProfile, setValue, resolveInputs, parseProfile, loadProfile, saveProfile } from '../src/print-profile.js';

const pla = getMaterialProfile('PLA');

describe('print profile', () => {
  it('fills every field with a sourced default', () => {
    const r = resolveInputs(pla, emptyProfile());
    for (const f of PROFILE_FIELDS) {
      assert.ok(f.key === 'chamberTemp' || r.values[f.key] !== undefined, f.key);
      assert.ok(r.sources[f.key], f.key);
    }
    assert.strictEqual(r.values.glassTransition, 60);
    assert.strictEqual(r.values.bondTemp, 100);
    assert.strictEqual(r.values.bedGrip, 200);
    assert.strictEqual(r.values.density, 1240);
    assert.strictEqual(r.sources.glassTransition, 'material profile');
    assert.strictEqual(r.sources.hotTension, 'assumed');
  });

  it('takes grip from the chosen bed surface', () => {
    const p = setValue(emptyProfile(), 'bedSurface', 'glass');
    assert.strictEqual(resolveInputs(pla, p).values.bedGrip, 150);
  });

  it('prefers the user value without changing the old profile', () => {
    const before = emptyProfile();
    const p = setValue(before, 'bedGrip', '300');
    assert.deepStrictEqual(before, emptyProfile());
    assert.strictEqual(resolveInputs(pla, p).values.bedGrip, 300);
    assert.strictEqual(resolveInputs(pla, p).sources.bedGrip, 'yours');
  });

  it('refuses blank, negative, non-numeric and unknown entries', () => {
    const p = setValue(emptyProfile(), 'bedGrip', '300');
    for (const bad of ['', '-5', 'abc']) {
      assert.strictEqual(resolveInputs(pla, setValue(p, 'bedGrip', bad)).values.bedGrip, 200, bad);
    }
    assert.deepStrictEqual(setValue(emptyProfile(), 'bedSurface', 'ice').values, {});
    assert.deepStrictEqual(setValue(emptyProfile(), '__proto__', '1').values, {});
  });

  it('imports, saves and survives rubbish', () => {
    const p = setValue(emptyProfile(), 'bedGrip', '300');
    assert.throws(() => parseProfile('{nope'), /profile/i);
    assert.throws(() => parseProfile('[1]'), /profile/i);
    assert.deepStrictEqual(parseProfile(JSON.stringify(p)), p);
    const store = {};
    const storage = { getItem: k => store[k] ?? null, setItem: (k, v) => { store[k] = v; } };
    saveProfile(storage, p);
    assert.deepStrictEqual(loadProfile(storage), p);
    assert.deepStrictEqual(loadProfile({ getItem: () => 'garbage' }), emptyProfile());
  });
});

describe('print profile - partial material', () => {
  it('fills a material given only by name, as the app has before a file is analyzed', () => {
    const r = resolveInputs({ type: 'PLA' }, emptyProfile());
    for (const value of Object.values(r.values)) assert.ok(typeof value === 'string' || Number.isFinite(value), String(value));
  });
});
