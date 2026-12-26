import { describe, it } from 'node:test';
import assert from 'node:assert';
import { FIRMWARE, GCODE_REFERENCE } from '../src/firmware.js';

describe('FIRMWARE profiles', () => {
  const keys = Object.keys(FIRMWARE);

  it('has at least the four supported firmware types', () => {
    assert.ok(keys.includes('bambu'));
    assert.ok(keys.includes('klipper'));
    assert.ok(keys.includes('marlin'));
    assert.ok(keys.includes('rrf'));
  });

  for (const key of keys) {
    describe(`FIRMWARE.${key}`, () => {
      const profile = FIRMWARE[key];

      it('has the required descriptive string fields', () => {
        for (const field of ['name', 'pauseHint', 'filamentHint', 'ejectHint']) {
          assert.strictEqual(typeof profile[field], 'string', `${field} should be a string`);
          assert.ok(profile[field].length > 0, `${field} should not be empty`);
        }
        assert.strictEqual(typeof profile.hasAMS, 'boolean');
      });

      it('every pause option has a value and label, and exactly one is default', () => {
        assert.ok(Array.isArray(profile.pause) && profile.pause.length > 0);
        for (const opt of profile.pause) {
          assert.strictEqual(typeof opt.value, 'string');
          assert.strictEqual(typeof opt.label, 'string');
        }
        const defaults = profile.pause.filter(o => o.default);
        assert.strictEqual(defaults.length, 1, `expected exactly one default pause option for ${key}`);
      });

      it('every pause option has a matching pauseGcode entry (modifier.js looks these up by value)', () => {
        for (const opt of profile.pause) {
          assert.ok(
            Object.prototype.hasOwnProperty.call(profile.pauseGcode, opt.value),
            `pauseGcode missing entry for pause value "${opt.value}"`
          );
          assert.strictEqual(typeof profile.pauseGcode[opt.value], 'string');
        }
        // And no orphan pauseGcode entries that don't correspond to a pause option.
        const pauseValues = new Set(profile.pause.map(o => o.value));
        for (const gcodeKey of Object.keys(profile.pauseGcode)) {
          assert.ok(pauseValues.has(gcodeKey), `pauseGcode has orphan key "${gcodeKey}" with no matching pause option`);
        }
      });

      it('restoresPosition only references real pause option values', () => {
        if (!profile.restoresPosition) return;
        const pauseValues = new Set(profile.pause.map(o => o.value));
        for (const v of profile.restoresPosition) {
          assert.ok(pauseValues.has(v), `restoresPosition references unknown pause value "${v}"`);
        }
      });

      it('every filament option has a value and label, and exactly one is default', () => {
        assert.ok(Array.isArray(profile.filament) && profile.filament.length > 0);
        for (const opt of profile.filament) {
          assert.strictEqual(typeof opt.value, 'string');
          assert.strictEqual(typeof opt.label, 'string');
        }
        const defaults = profile.filament.filter(o => o.default);
        assert.strictEqual(defaults.length, 1, `expected exactly one default filament option for ${key}`);
      });
    });
  }
});

describe('GCODE_REFERENCE', () => {
  it('has no duplicate command codes', () => {
    const codes = GCODE_REFERENCE.map(c => c.code);
    assert.strictEqual(new Set(codes).size, codes.length);
  });

  it('every entry has the fields the Reference tab renders', () => {
    for (const cmd of GCODE_REFERENCE) {
      assert.strictEqual(typeof cmd.code, 'string', `${cmd.code}: code`);
      assert.strictEqual(typeof cmd.name, 'string', `${cmd.code}: name`);
      assert.strictEqual(typeof cmd.category, 'string', `${cmd.code}: category`);
      assert.strictEqual(typeof cmd.description, 'string', `${cmd.code}: description`);
      assert.ok(Array.isArray(cmd.params), `${cmd.code}: params should be an array`);
      for (const p of cmd.params) {
        assert.strictEqual(typeof p.letter, 'string', `${cmd.code}: param letter`);
        assert.strictEqual(typeof p.name, 'string', `${cmd.code}: param name`);
      }
    }
  });

  it("every entry's per-firmware notes use exactly the keys FIRMWARE defines (ui.js looks up cmd.firmware[currentFirmware])", () => {
    const expectedKeys = Object.keys(FIRMWARE).sort();
    for (const cmd of GCODE_REFERENCE) {
      assert.ok(cmd.firmware && typeof cmd.firmware === 'object', `${cmd.code}: missing firmware notes object`);
      assert.deepStrictEqual(
        Object.keys(cmd.firmware).sort(),
        expectedKeys,
        `${cmd.code}: firmware notes keys ${JSON.stringify(Object.keys(cmd.firmware))} don't match FIRMWARE keys ${JSON.stringify(expectedKeys)}`
      );
    }
  });
});
