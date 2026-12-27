// The user's printer profile and the defaults behind every simulation input.

import { getMaterialProfile } from './material-profiles.js';

const PROFILE_STORAGE_KEY = 'gcode_print_profile';
const BED_GRIP_KPA = { 'textured-pei': 200, 'smooth-pei': 250, cool: 180, engineering: 220, glass: 150 };
const DENSITY_BY_TYPE = { PLA: 1240, PETG: 1270, ABS: 1040, ASA: 1070, TPU: 1210, PC: 1200, Nylon: 1140, PA: 1140, PA6: 1140, PAHT: 1140 };

const field = (key, label, group, unit, min, max, fallback, source) =>
  ({ key, label, group, unit, min, max, fallback, source });
const assumed = (key, label, group, unit, min, max, fallback) =>
  field(key, label, group, unit, min, max, fallback, 'assumed');
const fromMaterial = (key, label, unit, min, max, property) =>
  field(key, label, 'Material', unit, min, max, m => m[property], 'material profile');

// `fallback` is a value or a function of (material, valuesSoFar), so order matters.
export const PROFILE_FIELDS = [
  assumed('roomTemp', 'Room temperature', 'Room and machine', '°C', 0, 60, 22),
  field('chamberTemp', 'Chamber temperature', 'Room and machine', '°C', 0, 100, undefined, 'file or chamber type'),
  assumed('hAir', 'Cooling in still air', 'Room and machine', 'W/m²K', 1, 200, 10),
  assumed('hFan', 'Extra cooling at 100% fan', 'Room and machine', 'W/m²K', 0, 500, 34),
  assumed('hContact', 'Heat flow into the strand below', 'Room and machine', 'W/m²K', 1, 5000, 200),
  { ...assumed('bedSurface', 'Bed surface', 'Bed', '', null, null, 'textured-pei'), options: Object.keys(BED_GRIP_KPA) },
  assumed('bedGrip', 'Bed grip strength', 'Bed', 'kPa', 1, 5000, (m, v) => BED_GRIP_KPA[v.bedSurface]),
  assumed('density', 'Density', 'Material', 'kg/m³', 500, 3000, m => DENSITY_BY_TYPE[m.type.split('-')[0]] ?? 1200),
  fromMaterial('heatCapacity', 'Heat capacity', 'J/kgK', 500, 4000, 'specificHeatCapacity'),
  fromMaterial('conductivity', 'Heat conductivity', 'W/mK', 0.01, 5, 'thermalConductivity'),
  fromMaterial('glassTransition', 'Glass transition', '°C', -50, 300, 'glassTransition'),
  assumed('bondTemp', 'Bonding temperature', 'Material', '°C', 20, 350, (m, v) => v.glassTransition + 40),
  fromMaterial('coldModulus', 'Stiffness when cold', 'MPa', 1, 50000, 'bendingModulus'),
  assumed('hotModulus', 'Stiffness while hot', 'Material', 'MPa', 0.01, 1000, 1),
  assumed('hotTension', 'Tension in a hot strand', 'Material', 'Pa', 10, 1e6, 1800),
  fromMaterial('expansion', 'Thermal expansion', '1/°C', 1e-6, 1e-3, 'cte'),
];

export function emptyProfile() {
  return { version: 1, values: {}, measured: [] };
}

function acceptValue(spec, raw) {
  if (spec.options) return spec.options.includes(raw) ? raw : null;
  if (raw === null || String(raw).trim() === '') return null;
  const n = Number(raw);
  return Number.isFinite(n) && n >= spec.min && n <= spec.max ? n : null;
}

// Returns a new profile; an invalid or blank value goes back to the default.
export function setValue(profile, key, raw) {
  const spec = PROFILE_FIELDS.find(f => f.key === key);
  if (!spec) return profile;
  const { [key]: _old, ...rest } = profile.values;
  const value = acceptValue(spec, raw);
  return { ...profile, values: value === null ? rest : { ...rest, [key]: value } };
}

export function resolveInputs(partial, profile) {
  const material = getMaterialProfile(partial.type, partial);
  const values = {}, sources = {};
  for (const spec of PROFILE_FIELDS) {
    const own = Object.hasOwn(profile.values, spec.key);
    const value = own ? profile.values[spec.key]
      : typeof spec.fallback === 'function' ? spec.fallback(material, values) : spec.fallback;
    if (value !== undefined) values[spec.key] = value;
    sources[spec.key] = own ? 'yours' : spec.source;
  }
  return { values, sources };
}

export function parseProfile(json) {
  let data;
  try {
    data = JSON.parse(json);
  } catch {
    throw new Error('This is not a printer profile file.');
  }
  if (data?.version !== 1 || typeof data.values !== 'object' || data.values === null) {
    throw new Error('This is not a printer profile file.');
  }
  const measured = Array.isArray(data.measured) ? data.measured.filter(e => e && typeof e.kind === 'string') : [];
  return Object.entries(data.values).reduce(
    (p, [key, raw]) => setValue(p, key, raw), { ...emptyProfile(), measured });
}

export function loadProfile(storage) {
  try {
    const json = storage.getItem(PROFILE_STORAGE_KEY);
    return json ? parseProfile(json) : emptyProfile();
  } catch (err) {
    console.warn('Saved printer profile ignored:', err.message);
    return emptyProfile();
  }
}

export function saveProfile(storage, profile) {
  storage.setItem(PROFILE_STORAGE_KEY, JSON.stringify(profile));
}
