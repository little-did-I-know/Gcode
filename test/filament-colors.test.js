import { describe, it } from 'node:test';
import assert from 'node:assert';
import { FILAMENT_CATALOG } from '../src/filament-colors.js';

describe('FILAMENT_CATALOG', () => {
  it('has valid, unique Bambu entries', () => {
    assert.ok(FILAMENT_CATALOG.length > 250);
    assert.ok(FILAMENT_CATALOG.every(([m, n, h]) => m && n && /^#[0-9A-F]{6}$/.test(h)));
    assert.strictEqual(new Set(FILAMENT_CATALOG.map(e => e.join('|'))).size, FILAMENT_CATALOG.length);
    assert.ok(FILAMENT_CATALOG.some(([m, n, h]) => m === 'PLA Basic' && n === 'Orange' && h === '#FF6A13'));
  });
});
