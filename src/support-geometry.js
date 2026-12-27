// What lies under each strand: distances to the layer below, bridge spans and overhang offsets.

const TOUCHING_MM = 0.01;
// A strand still overlapping the one below is leaning on it (an overhang), not bridging
const BRIDGE_OVERLAP = 0.95;
// A strand in air holds only its own straight line; further off it than this, it is not bridging
const BRIDGE_BOW_MM = 1;
// Lines below on both sides, this many widths apart at most, leave no real gap under a strand
const GROOVE_WIDTHS = 1.2;
const cellKey = (gx, gy) => gx * 100003 + gy;

export function buildSegmentIndex(moves, times, cellMm = 2) {
  const cells = new Map();
  for (let i = 0; i < moves.length; i++) {
    const m = moves[i];
    if (!m.extrude) continue;
    const steps = Math.max(1, Math.ceil(Math.hypot(m.x2 - m.x1, m.y2 - m.y1) / (cellMm / 2)));
    let last = null;
    for (let s = 0; s <= steps; s++) {
      const t = s / steps;
      const key = cellKey(Math.floor((m.x1 + (m.x2 - m.x1) * t) / cellMm), Math.floor((m.y1 + (m.y2 - m.y1) * t) / cellMm));
      if (key === last) continue;
      last = key;
      const list = cells.get(key);
      if (list) list.push(i); else cells.set(key, [i]);
    }
  }
  return { moves, times, cells, cellMm };
}

function closestPoint(x, y, m) {
  const dx = m.x2 - m.x1, dy = m.y2 - m.y1;
  const lengthSq = dx * dx + dy * dy;
  const t = lengthSq === 0 ? 0 : Math.max(0, Math.min(1, ((x - m.x1) * dx + (y - m.y1) * dy) / lengthSq));
  return { x: m.x1 + t * dx, y: m.y1 + t * dy };
}

function distanceToSegment(x, y, m) {
  const p = closestPoint(x, y, m);
  return Math.hypot(x - p.x, y - p.y);
}

// How far a point of `move` hangs out: nothing when it rests in the groove between two lines.
function overhangAt(move, index, x, y, width) {
  const length = Math.hypot(move.x2 - move.x1, move.y2 - move.y1) || 1;
  const nx = -(move.y2 - move.y1) / length, ny = (move.x2 - move.x1) / length;
  // lines beside the strand, not ones merely ahead of or behind the point
  const beside = sign => p => sign * ((p.x - x) * nx + (p.y - y) * ny) > Math.hypot(p.x - x, p.y - y) / 2;
  const nearest = nearestBelow(index, x, y);
  if (!nearest) return Infinity;
  const left = nearestBelow(index, x, y, beside(1)), right = nearestBelow(index, x, y, beside(-1));
  return left && right && left.distance + right.distance <= width * GROOVE_WIDTHS ? 0 : nearest.distance;
}

// `keep(point)` limits the search to closest points it accepts.
export function nearestBelow(index, x, y, keep = null) {
  const gx = Math.floor(x / index.cellMm), gy = Math.floor(y / index.cellMm);
  let distance = Infinity, nearest = -1;
  for (let ix = gx - 1; ix <= gx + 1; ix++) {
    for (let iy = gy - 1; iy <= gy + 1; iy++) {
      const list = index.cells.get(cellKey(ix, iy));
      if (!list) continue;
      for (const i of list) {
        const d = distanceToSegment(x, y, index.moves[i]);
        if (d < distance && (keep === null || keep(closestPoint(x, y, index.moves[i])))) { distance = d; nearest = i; }
      }
    }
  }
  return nearest < 0 ? null : { distance, time: index.times[nearest] };
}

// Sample spacing is capped below the width so a single crossing strand cannot be stepped over.
function sampleCount(move, width, stepMm) {
  const length = Math.hypot(move.x2 - move.x1, move.y2 - move.y1);
  return { count: Math.max(1, Math.ceil(length / Math.min(stepMm, width * 0.8))) };
}

// Unsupported runs that go straight from one support to another, across touching extrusions.
// The span is how far the run reaches from its anchor, so a zigzag is not summed end to end.
// `isHeld(x, y)` marks points held by something other than the layer below.
export function bridgeSpans(moves, index, width, stepMm = 0.5, isHeld = null) {
  const spans = [];
  let previous = null;       // last extrusion of the current chain
  let anchor = null;         // last supported sample
  let gap = [];              // unsupported samples since the anchor
  let reach = 0;             // farthest the current gap has got from the anchor

  for (let i = 0; i < moves.length; i++) {
    const m = moves[i];
    if (!m.extrude) { previous = null; continue; }
    if (!previous || Math.hypot(m.x1 - previous.x2, m.y1 - previous.y2) > TOUCHING_MM) {
      anchor = null;
      gap = [];
    }
    const { count } = sampleCount(m, width, stepMm);
    for (let s = 0; s <= count; s++) {
      const t = s / count;
      const x = m.x1 + (m.x2 - m.x1) * t, y = m.y1 + (m.y2 - m.y1) * t;
      const hit = nearestBelow(index, x, y);
      const supported = (hit && hit.distance < width * BRIDGE_OVERLAP) || (isHeld !== null && isHeld(x, y));
      const away = anchor ? Math.hypot(x - anchor.x, y - anchor.y) : 0;
      if (supported) {
        if (gap.length && anchor) {
          // a loop out from a ledge and back is held at both ends too, but sags
          const chord = { x1: anchor.x, y1: anchor.y, x2: x, y2: y };
          if (gap.every(p => distanceToSegment(p.x, p.y, chord) <= BRIDGE_BOW_MM)) {
            spans.push({ start: anchor.move, end: i, spanMm: Math.max(reach, away) });
          }
        }
        gap = [];
        reach = 0;
        anchor = { x, y, move: i };
      } else {
        gap.push({ x, y });
        reach = Math.max(reach, away);
      }
    }
    previous = m;
  }
  return spans;
}

export function strandSupport(move, index, width, stepMm = 0.5) {
  const { count } = sampleCount(move, width, stepMm);
  const distances = [];
  for (let s = 0; s <= count; s++) {
    const t = s / count;
    distances.push(overhangAt(move, index, move.x1 + (move.x2 - move.x1) * t, move.y1 + (move.y2 - move.y1) * t, width));
  }
  distances.sort((a, b) => a - b);
  const mid = nearestBelow(index, (move.x1 + move.x2) / 2, (move.y1 + move.y2) / 2);
  return { offset: distances[Math.floor(distances.length / 2)], belowTime: mid ? mid.time : null };
}
