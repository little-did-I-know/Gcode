// What lies under each strand: distances to the layer below, bridge spans and overhang offsets.

const TOUCHING_MM = 0.01;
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

function distanceToSegment(x, y, m) {
  const dx = m.x2 - m.x1, dy = m.y2 - m.y1;
  const lengthSq = dx * dx + dy * dy;
  const t = lengthSq === 0 ? 0 : Math.max(0, Math.min(1, ((x - m.x1) * dx + (y - m.y1) * dy) / lengthSq));
  return Math.hypot(x - m.x1 - t * dx, y - m.y1 - t * dy);
}

export function nearestBelow(index, x, y) {
  const gx = Math.floor(x / index.cellMm), gy = Math.floor(y / index.cellMm);
  let distance = Infinity, nearest = -1;
  for (let ix = gx - 1; ix <= gx + 1; ix++) {
    for (let iy = gy - 1; iy <= gy + 1; iy++) {
      const list = index.cells.get(cellKey(ix, iy));
      if (!list) continue;
      for (const i of list) {
        const d = distanceToSegment(x, y, index.moves[i]);
        if (d < distance) { distance = d; nearest = i; }
      }
    }
  }
  return nearest < 0 ? null : { distance, time: index.times[nearest] };
}

// Sample spacing is capped below the width so a single crossing strand cannot be stepped over.
function sampleCount(move, width, stepMm) {
  const length = Math.hypot(move.x2 - move.x1, move.y2 - move.y1);
  return { length, count: Math.max(1, Math.ceil(length / Math.min(stepMm, width * 0.8))) };
}

// Unsupported runs that have support at both ends, carried across touching extrusions.
export function bridgeSpans(moves, index, width, stepMm = 0.5) {
  const spans = [];
  let previous = null;       // last extrusion of the current chain
  let supportedAt = null;    // distance along the chain of the last supported sample
  let supportedMove = 0;
  let gap = false;
  let travelled = 0;

  for (let i = 0; i < moves.length; i++) {
    const m = moves[i];
    if (!m.extrude) { previous = null; continue; }
    if (!previous || Math.hypot(m.x1 - previous.x2, m.y1 - previous.y2) > TOUCHING_MM) {
      supportedAt = null;
      gap = false;
      travelled = 0;
    }
    const { length, count } = sampleCount(m, width, stepMm);
    for (let s = 0; s <= count; s++) {
      const t = s / count;
      const hit = nearestBelow(index, m.x1 + (m.x2 - m.x1) * t, m.y1 + (m.y2 - m.y1) * t);
      const at = travelled + length * t;
      if (hit && hit.distance <= width / 2) {
        if (gap && supportedAt !== null) spans.push({ start: supportedMove, end: i, spanMm: at - supportedAt });
        gap = false;
        supportedAt = at;
        supportedMove = i;
      } else {
        gap = true;
      }
    }
    travelled += length;
    previous = m;
  }
  return spans;
}

export function strandSupport(move, index, width, stepMm = 0.5) {
  const { count } = sampleCount(move, width, stepMm);
  const distances = [];
  for (let s = 0; s <= count; s++) {
    const t = s / count;
    const hit = nearestBelow(index, move.x1 + (move.x2 - move.x1) * t, move.y1 + (move.y2 - move.y1) * t);
    distances.push(hit ? hit.distance : Infinity);
  }
  distances.sort((a, b) => a - b);
  const mid = nearestBelow(index, (move.x1 + move.x2) / 2, (move.y1 + move.y2) / 2);
  return { offset: distances[Math.floor(distances.length / 2)], belowTime: mid ? mid.time : null };
}
