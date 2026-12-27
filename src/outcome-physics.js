// Verdicts in real units: bond temperature, bridge sag, overhang angle and lifting.
// The constants marked "assumed" are model choices, not measurements; measured results correct them.

import { strandArea, timeConstant, secondsUntil } from './thermal-model.js';

const GRAVITY = 9.81;
const SAG_SETTLE_SECONDS = 4;   // assumed: how long a soft strand needs to reach full sag
const PEEL_SHARE = 0.02;        // assumed: share of shrinkage stress that pulls at the corner
const PEEL_LENGTH_MM = 30;      // assumed: footprint length over which the pull builds up
const PEEL_HEIGHT_MM = 5;       // assumed: part height beyond which more layers add no pull
const BRIM_GRIP = 1.5;          // assumed
const REFERENCE_STRAND = { width: 0.42, height: 0.2, fan: 1 };

export function bondAt(inputs, { nozzle, substrate }) {
  const interfaceTemp = (nozzle + substrate) / 2;
  const verdict = interfaceTemp >= inputs.bondTemp ? 'fine'
    : interfaceTemp < inputs.glassTransition + 10 ? 'change' : 'watch';
  return { interfaceTemp, verdict };
}

// A soft strand over a gap: held by its stretch (string) and its stiffness (beam).
export function bridgeSag(inputs, { spanMm, width, height, fan, nozzle, airTemp, factor = 1 }) {
  const L = spanMm * 1e-3, w = width * 1e-3, h = height * 1e-3;
  const string = inputs.density * GRAVITY * L * L / (8 * inputs.hotTension);
  const load = inputs.density * strandArea(width, height) * GRAVITY;
  const beam = load * L ** 4 / (384 * inputs.hotModulus * 1e6 * w * h ** 3 / 12);
  const tau = timeConstant(inputs, { width, height, fan, contact: false });
  const softSeconds = secondsUntil(nozzle, airTemp, tau, inputs.glassTransition);
  const settled = 1 - Math.exp(-softSeconds / SAG_SETTLE_SECONDS);
  const sagMm = string > 0 ? factor * settled / (1 / string + 1 / beam) * 1000 : 0;
  const verdict = sagMm <= height ? 'fine' : sagMm <= 3 * height ? 'watch' : 'change';
  return { sagMm, softSeconds, verdict };
}

export function overhangOf(inputs, { offset, width, height, cleanAngle = null }) {
  const angleDeg = Math.atan(offset / height) * 180 / Math.PI;
  const unsupported = Math.min(1, offset / width);
  const verdict = unsupported <= 0.5 || (cleanAngle !== null && angleDeg <= cleanAngle) ? 'fine'
    : unsupported <= 0.75 ? 'watch' : 'change';
  return { angleDeg, unsupported, verdict };
}

export function liftOn(inputs, { halfLengthMm, heightMm, airTemp, hasBrim, factor = 1 }) {
  const stress = inputs.coldModulus * 1e6 * inputs.expansion * Math.max(0, inputs.glassTransition - airTemp);
  const pullKpa = factor * stress * PEEL_SHARE * Math.tanh(halfLengthMm / PEEL_LENGTH_MM)
    * Math.min(1, heightMm / PEEL_HEIGHT_MM) / 1000;
  const gripKpa = inputs.bedGrip * (hasBrim ? BRIM_GRIP : 1);
  const ratio = pullKpa / gripKpa;
  return { pullKpa, gripKpa, ratio, verdict: ratio < 0.6 ? 'fine' : ratio < 1 ? 'watch' : 'change' };
}

const positive = (...values) => values.every(v => Number.isFinite(v) && v > 0);

// Entries recorded against another material are left out.
export function calibrate(inputs, measured, nozzle, type = null) {
  const ratios = [];
  let overhang = null, lift = 1, liftSeen = false;
  for (const entry of measured) {
    if (entry.material && type && entry.material !== type) continue;
    if (entry.kind === 'bridge' && positive(entry.spanMm) && Number.isFinite(entry.sagMm) && entry.sagMm >= 0) {
      const estimate = bridgeSag(inputs, { ...REFERENCE_STRAND, spanMm: entry.spanMm, nozzle, airTemp: inputs.roomTemp }).sagMm;
      if (estimate > 0) ratios.push(Math.max(entry.sagMm, 0.05) / estimate);
    } else if (entry.kind === 'overhang' && positive(entry.angleDeg)) {
      overhang = Math.max(overhang ?? 0, entry.angleDeg);
    } else if (entry.kind === 'lift' && positive(entry.halfLengthMm, entry.heightMm)) {
      const { ratio } = liftOn(inputs, { ...entry, airTemp: entry.airTemp ?? inputs.roomTemp, hasBrim: false, factor: lift });
      if (ratio <= 0) continue;
      lift = entry.lifted ? Math.max(lift, 1.05 * lift / ratio) : Math.min(lift, 0.95 * lift / ratio);
      liftSeen = true;
    }
  }
  const mean = ratios.length ? Math.exp(ratios.reduce((s, r) => s + Math.log(r), 0) / ratios.length) : 1;
  return {
    bridge: Math.max(0.1, Math.min(10, mean)),
    overhang,
    lift,
    calibrated: { bridge: ratios.length > 0, overhang: overhang !== null, lift: liftSeen },
  };
}
