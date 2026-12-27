// Lumped cooling of one deposited strand. Widths and heights in mm, everything else SI and °C.

const BED_WARMTH_HEIGHT_MM = 5; // how far up a heated bed still warms the air around the part

export function strandArea(width, height) {
  const h = Math.min(height, width);
  return ((width - h) * h + Math.PI * h * h / 4) * 1e-6;
}

// Heat paths per metre of strand (W/mK): to the air, and into the strand below.
function conductances(inputs, { width, height, fan }) {
  return {
    air: (inputs.hAir + fan * inputs.hFan) * (width + 2 * height) * 1e-3,
    below: inputs.hContact * width * 1e-3,
  };
}

export function timeConstant(inputs, strand) {
  const { air, below } = conductances(inputs, strand);
  const capacity = inputs.density * inputs.heatCapacity * strandArea(strand.width, strand.height);
  return capacity / (air + (strand.contact ? below : 0));
}

export function equilibrium(inputs, { airTemp, belowTemp, ...strand }) {
  if (belowTemp === null) return airTemp;
  const { air, below } = conductances(inputs, strand);
  return (air * airTemp + below * belowTemp) / (air + below);
}

export function temperatureAt(start, settle, tau, seconds) {
  return settle + (start - settle) * Math.exp(-seconds / tau);
}

export function secondsUntil(start, settle, tau, target) {
  if (start <= target) return 0;
  if (settle >= target) return Infinity;
  return tau * Math.log((start - settle) / (target - settle));
}

export function ambientAt(z, airTemp, bedTemp) {
  if (bedTemp === null) return airTemp;
  return airTemp + (bedTemp - airTemp) * Math.exp(-z / BED_WARMTH_HEIGHT_MM);
}
