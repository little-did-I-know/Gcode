// "Will It Print" summary and the Advanced menu for the printer profile.

import { PROFILE_FIELDS, setValue, emptyProfile, parseProfile } from './print-profile.js';

const OUTCOME_VERDICTS = {
  fine: 'Will print as sliced',
  watch: 'Will print, but watch these spots',
  change: 'Change needed before printing',
};
const MEASURED_FORMS = [
  { kind: 'bridge', title: 'Longest clean bridge', fields: [['spanMm', 'Span mm'], ['sagMm', 'Sag mm']] },
  { kind: 'overhang', title: 'Steepest clean overhang', fields: [['angleDeg', 'Degrees from vertical']] },
  { kind: 'lift', title: 'A part that lifted or held', fields: [['acrossMm', 'Width across mm'], ['heightMm', 'Height mm']] },
];

export const escapeOutcome = text => String(text).replace(/[&<>"']/g, c =>
  ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));

export function summaryHtml(summary) {
  if (!summary?.analyzed) {
    return `<div class="outcome-summary">Not analyzed. ${escapeOutcome(summary?.reason || 'Run analysis on a file with layers to check it.')}</div>`;
  }
  const { verdict, counts, calibrated, assumed, material } = summary;
  const done = Object.keys(calibrated).filter(k => calibrated[k]);
  return `<div class="outcome-summary outcome-${escapeOutcome(verdict)}">` +
    `<strong>${OUTCOME_VERDICTS[verdict]}</strong>` +
    `<div>${counts.change} to change, ${counts.watch} to watch. Material: ${escapeOutcome(material)}.</div>` +
    `<div>${done.length ? 'Calibrated: ' + escapeOutcome(done.join(', ')) + '. Other results are estimates.' : 'All results are estimates, not yet calibrated to your printer.'}</div>` +
    (assumed.length ? `<details><summary>${assumed.length} values assumed</summary>${escapeOutcome(assumed.join(', '))}</details>` : '') +
    '</div>';
}

function fieldRow(spec, inputs) {
  const value = inputs.values[spec.key] ?? '';
  const control = spec.options
    ? `<select data-key="${spec.key}">${spec.options.map(o => `<option${o === value ? ' selected' : ''}>${o}</option>`).join('')}</select>`
    : `<input type="number" step="any" data-key="${spec.key}" value="${escapeOutcome(value)}" placeholder="from file">`;
  return `<div class="outcome-field"><label>${spec.label}${spec.unit ? ' (' + spec.unit + ')' : ''}</label>${control}` +
    `<span class="outcome-source">${escapeOutcome(inputs.sources[spec.key])}</span>` +
    `<button class="btn-sm" data-reset="${spec.key}" title="Back to the default">Reset</button></div>`;
}

function measuredRow(entry, i) {
  const details = Object.entries(entry).filter(([k]) => k !== 'kind').map(([k, v]) => `${k} ${v}`).join(', ');
  return `<div class="outcome-measured"><span>${escapeOutcome(entry.kind)}: ${escapeOutcome(details)}</span>` +
    `<button class="btn-sm" data-remove="${i}">Remove</button></div>`;
}

function measuredForm({ kind, title, fields }) {
  return `<div class="outcome-add" data-form="${kind}"><label>${title}</label>` +
    fields.map(([name, hint]) => `<input type="number" step="any" data-m="${name}" placeholder="${hint}">`).join('') +
    (kind === 'lift' ? '<select data-m="lifted"><option value="yes">lifted</option><option value="no">held</option></select>' : '') +
    `<button class="btn-sm" data-add="${kind}">Add</button></div>`;
}

export function advancedHtml(inputs, profile) {
  const groups = [...new Set(PROFILE_FIELDS.map(f => f.group))];
  return '<details class="outcome-advanced"><summary>Advanced</summary>' +
    groups.map(g => `<h4>${g}</h4>` + PROFILE_FIELDS.filter(f => f.group === g).map(f => fieldRow(f, inputs)).join('')).join('') +
    '<h4>Measured results</h4>' + profile.measured.map(measuredRow).join('') + MEASURED_FORMS.map(measuredForm).join('') +
    '<div class="outcome-actions"><button class="btn-sm" data-action="export">Export profile</button>' +
    '<label class="btn-sm">Import profile<input type="file" accept=".json" data-action="import" hidden></label>' +
    '<button class="btn-sm" data-action="clear">Reset everything</button></div></details>';
}

// Returns the new profile, or null when the entry is incomplete or not positive.
// `context` records what the part was printed in: { material, airTemp }.
export function addMeasured(profile, kind, raw, context = {}) {
  const number = (key, allowZero = false) => {
    const n = String(raw[key] ?? '').trim() === '' ? NaN : Number(raw[key]);
    return Number.isFinite(n) && (n > 0 || (allowZero && n === 0)) ? n : NaN;
  };
  let entry;
  if (kind === 'bridge') entry = { kind, spanMm: number('spanMm'), sagMm: number('sagMm', true) };
  else if (kind === 'overhang') entry = { kind, angleDeg: number('angleDeg') };
  else if (kind === 'lift') entry = { kind, halfLengthMm: number('acrossMm') / 2, heightMm: number('heightMm'), lifted: raw.lifted === 'yes' };
  else return null;
  if (Object.values(entry).some(v => Number.isNaN(v))) return null;
  if (context.material) entry.material = context.material;
  if (kind === 'lift' && Number.isFinite(context.airTemp)) entry.airTemp = context.airTemp;
  return { ...profile, measured: [...profile.measured, entry] };
}

// Re-runs the simulation after a settings change. True when its results are up to date.
export async function rerunOutcome(manager, engine) {
  if (!engine.isActive()) return false;
  manager.invalidate('outcome');
  await manager.ensureEngineAsync('outcome');
  return manager.isAnalyzed('outcome');
}

export function removeMeasured(profile, index) {
  return { ...profile, measured: profile.measured.filter((_, i) => i !== index) };
}

function downloadProfile(profile) {
  const link = document.createElement('a');
  link.href = URL.createObjectURL(new Blob([JSON.stringify(profile, null, 2)], { type: 'application/json' }));
  link.download = 'printer-profile.json';
  link.click();
  URL.revokeObjectURL(link.href);
}

export function bindAdvanced(root, getProfile, onChange, onError, getContext) {
  root.addEventListener('change', async e => {
    const { key, action } = e.target.dataset;
    if (key) onChange(setValue(getProfile(), key, e.target.value));
    else if (action === 'import' && e.target.files[0]) {
      try {
        onChange(parseProfile(await e.target.files[0].text()));
      } catch (err) {
        onError(err.message);
      }
    }
  });
  root.addEventListener('click', e => {
    const { reset, remove, add, action } = e.target.dataset;
    if (reset) onChange(setValue(getProfile(), reset, ''));
    else if (remove !== undefined) onChange(removeMeasured(getProfile(), Number(remove)));
    else if (add) {
      const form = e.target.closest('[data-form]');
      const raw = Object.fromEntries([...form.querySelectorAll('[data-m]')].map(el => [el.dataset.m, el.value]));
      const next = addMeasured(getProfile(), add, raw, getContext?.());
      if (next) onChange(next); else onError('Fill in every number with a positive value.');
    } else if (action === 'export') downloadProfile(getProfile());
    else if (action === 'clear') onChange(emptyProfile());
  });
}

// The material and air temperature a measured part was printed in.
export function measureContext(summary, dropdownMaterial, values, chamberType) {
  return {
    material: summary?.material?.split(' + ')[0] || dropdownMaterial || 'PLA',
    airTemp: values.chamberTemp ?? { enclosed: 35, heated: 60 }[chamberType] ?? values.roomTemp ?? 22,
  };
}
