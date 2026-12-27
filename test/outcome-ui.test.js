import { describe, it } from 'node:test';
import assert from 'node:assert';
import { getMaterialProfile } from '../src/material-profiles.js';
import { emptyProfile, resolveInputs } from '../src/print-profile.js';
import { summaryHtml, advancedHtml, addMeasured, removeMeasured } from '../src/outcome-ui.js';

const inputs = resolveInputs(getMaterialProfile('PLA'), emptyProfile());
const summary = extra => ({ analyzed: true, verdict: 'fine', counts: { change: 0, watch: 0 }, calibrated: {}, assumed: [], material: 'PLA', ...extra });

describe('outcome UI', () => {
  it('never says a file will print when nothing was analyzed', () => {
    const html = summaryHtml({ analyzed: false, verdict: null });
    assert.match(html, /Not analyzed/);
    assert.doesNotMatch(html, /will print/i);
  });

  it('states the verdict, the material and what was assumed', () => {
    const html = summaryHtml(summary({ verdict: 'change', counts: { change: 2, watch: 1 }, assumed: ['nozzle temperature'] }));
    assert.match(html, /Change needed/);
    assert.match(html, /2 to change, 1 to watch/);
    assert.match(html, /PLA/);
    assert.match(html, /nozzle temperature/);
    assert.match(html, /estimate/i);
  });

  it('says which results are calibrated', () => {
    assert.match(summaryHtml(summary({ calibrated: { bridge: true, lift: false } })), /Calibrated: bridge/);
  });

  it('shows each input with its source and escapes text', () => {
    const profile = { ...emptyProfile(), measured: [{ kind: '<img>', spanMm: '<b>' }] };
    const html = advancedHtml(inputs, profile);
    assert.match(html, /<summary>Advanced<\/summary>/);
    assert.match(html, /data-key="hotTension"/);
    assert.match(html, /assumed/);
    assert.doesNotMatch(html, /<img>|<b>/);
    assert.doesNotMatch(html, /<details[^>]*\bopen\b/);
  });

  it('adds only complete, positive measurements', () => {
    const p = addMeasured(emptyProfile(), 'bridge', { spanMm: '20', sagMm: '0' });
    assert.deepStrictEqual(p.measured, [{ kind: 'bridge', spanMm: 20, sagMm: 0 }]);
    assert.strictEqual(addMeasured(emptyProfile(), 'bridge', { spanMm: '', sagMm: '1' }), null);
    assert.strictEqual(addMeasured(emptyProfile(), 'overhang', { angleDeg: '-3' }), null);
    assert.deepStrictEqual(addMeasured(emptyProfile(), 'lift', { acrossMm: '100', heightMm: '20', lifted: 'yes' }).measured,
      [{ kind: 'lift', halfLengthMm: 50, heightMm: 20, lifted: true }]);
    assert.deepStrictEqual(removeMeasured(p, 0).measured, []);
  });
});
