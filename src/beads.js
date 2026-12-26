// Pure math for the Realistic view: strand size, filament colour, instance packing
// and the shared strand shape.

export const NEUTRAL_FILAMENT = '#b8b8b8';
// Instance layout: x1, y1, x2, y2, zTop, width, height, filament slot
export const BEAD_FLOATS = 8;

const DEFAULT_LAYER_STEP = 0.2;
const DEFAULT_BEAD_WIDTH = 0.42;
const DEFAULT_DIAMETER = 1.75;
const MIN_BEAD_LENGTH = 0.001;

const clamp = (v, lo, hi) => Math.min(hi, Math.max(lo, v));

export function layerStepFor(layers, index) {
  const z = layers[index]?.zHeight || 0;
  const below = index > 0 ? layers[index - 1].zHeight || 0 : 0;
  const step = z - below;
  return step > 0 ? step : DEFAULT_LAYER_STEP;
}

export function beadSize(move, state, layerStep, diameter = DEFAULT_DIAMETER) {
  const height = state.height ?? layerStep;
  let width = state.width;
  if (width === null || width === undefined) {
    const length = Math.hypot(move.x2 - move.x1, move.y2 - move.y1);
    if (move.eLength > 0 && length >= MIN_BEAD_LENGTH) {
      // Rounded-rectangle cross-section holding the extruded filament volume
      const area = move.eLength * Math.PI * (diameter / 2) ** 2 / length;
      width = area / height + height * (1 - Math.PI / 4);
    } else {
      width = DEFAULT_BEAD_WIDTH;
    }
  }
  return { width: clamp(width, 0.1, 2.0), height: clamp(height, 0.04, 1.2) };
}

export function resolveFilamentColor(slot, overrides, headerColours) {
  return overrides[slot] || headerColours[slot] || NEUTRAL_FILAMENT;
}

export function packLayerBeads(moves, { parser, zTop, layerStep, isVisible }) {
  const data = new Float32Array(moves.length * BEAD_FLOATS);
  const prefix = new Uint32Array(moves.length + 1);
  const diameters = parser.filamentDiameters;
  let count = 0;
  for (let i = 0; i < moves.length; i++) {
    const move = moves[i];
    prefix[i] = count;
    if (!move.extrude || !isVisible(move)) continue;
    if (Math.hypot(move.x2 - move.x1, move.y2 - move.y1) < MIN_BEAD_LENGTH) continue;
    const state = parser.strandStateAt(move.lineIndex);
    const diameter = diameters[state.tool] ?? diameters[0] ?? DEFAULT_DIAMETER;
    const { width, height } = beadSize(move, state, layerStep, diameter);
    data.set([move.x1, move.y1, move.x2, move.y2, zTop, width, height, state.tool], count * BEAD_FLOATS);
    count++;
  }
  prefix[moves.length] = count;
  return { data: data.slice(0, count * BEAD_FLOATS), count, prefix };
}

// A tube of `sides` quads. Each vertex is (t along the segment, cos, sin of the angle).
export function buildStrandShape(sides) {
  const out = [];
  const corner = (t, k) => {
    const a = 2 * Math.PI * k / sides;
    out.push(t, Math.cos(a), Math.sin(a));
  };
  for (let k = 0; k < sides; k++) {
    corner(0, k); corner(1, k); corner(1, k + 1);
    corner(0, k); corner(1, k + 1); corner(0, k + 1);
  }
  return new Float32Array(out);
}
