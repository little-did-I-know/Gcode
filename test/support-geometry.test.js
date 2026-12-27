import { describe, it } from 'node:test';
import assert from 'node:assert';
import { buildSegmentIndex, nearestBelow, bridgeSpans, strandSupport } from '../src/support-geometry.js';

const line = (x1, y1, x2, y2) => ({ x1, y1, x2, y2, extrude: true });
const index = moves => buildSegmentIndex(moves, moves.map((_, i) => i + 1));
const towers = index([line(0, -5, 0, 5), line(34, -5, 34, 5)]);

describe('support geometry', () => {
  it('finds the exact distance and print time of what lies below', () => {
    const hit = nearestBelow(towers, 1, 0);
    assert.ok(Math.abs(hit.distance - 1) < 1e-9);
    assert.strictEqual(hit.time, 1);
    assert.strictEqual(nearestBelow(towers, 17, 0), null);
  });

  it('measures a span supported at both ends', () => {
    const spans = bridgeSpans([line(0, 0, 34, 0)], towers, 0.42);
    assert.strictEqual(spans.length, 1);
    assert.ok(Math.abs(spans[0].spanMm - 34) <= 1, spans[0].spanMm);
  });

  it('measures one span across several moves', () => {
    const moves = [line(0, 0, 8, 0), line(8, 0, 17, 0), line(17, 0, 26, 0), line(26, 0, 34, 0)];
    const spans = bridgeSpans(moves, towers, 0.42);
    assert.strictEqual(spans.length, 1);
    assert.ok(Math.abs(spans[0].spanMm - 34) <= 1, spans[0].spanMm);
    assert.deepStrictEqual([spans[0].start, spans[0].end], [0, 3]);
  });

  it('does not join spans across a travel move', () => {
    const moves = [line(0, 0, 17, 0), { ...line(17, 0, 17, 1), extrude: false }, line(17, 1, 34, 1)];
    assert.deepStrictEqual(bridgeSpans(moves, towers, 0.42), []);
  });

  it('ignores a strand that ends in mid-air', () => {
    assert.deepStrictEqual(bridgeSpans([line(0, 0, 20, 0)], towers, 0.42), []);
  });

  it('measures sideways offset from the strand below', () => {
    const below = index([line(0, 0, 20, 0)]);
    const s = strandSupport(line(0, 0.2, 20, 0.2), below, 0.42);
    assert.ok(Math.abs(s.offset - 0.2) <= 0.01, s.offset);
    assert.strictEqual(s.belowTime, 1);
  });

  it('reports no support at all', () => {
    const s = strandSupport(line(0, 0, 5, 0), index([]), 0.42);
    assert.strictEqual(s.offset, Infinity);
    assert.strictEqual(s.belowTime, null);
  });
});

describe('support geometry - span is the gap, not the path', () => {
  it('measures a zigzag over air by how far it reaches, not how long it runs', () => {
    const turns = index([line(0, -5, 0, -1), line(34, -5, 34, -1)]);
    const zigzag = [line(0, -3, 34, -3), line(34, -3, 34, 0.5), line(34, 0.5, 0, 0.5), line(0, 0.5, 0, 1), line(0, 1, 34, 1), line(34, 1, 34, -3)];
    for (const span of bridgeSpans(zigzag, turns, 0.42)) assert.ok(span.spanMm < 36, span.spanMm);
  });

  it('counts anything the caller says is held up', () => {
    assert.deepStrictEqual(bridgeSpans([line(0, 0, 34, 0)], towers, 0.42, 0.5, () => true), []);
  });
});

describe('support geometry - a bridge runs from one anchor to the other', () => {
  const ledge = index([line(0, -5, 0, 17)]);

  it('rejects a loop that goes out into air and returns to the same side', () => {
    const loop = [line(0, 0, 22, 0), line(22, 0, 22, 12), line(22, 12, 0, 12)];
    assert.deepStrictEqual(bridgeSpans(loop, ledge, 0.42), []);
  });

  it('rejects a narrow prong that goes out and straight back', () => {
    const prong = [line(0, 0, 22, 0), line(22, 0, 22, 0.8), line(22, 0.8, 0, 0.8)];
    assert.deepStrictEqual(bridgeSpans(prong, ledge, 0.42), []);
  });

  it('keeps a span that bows only slightly', () => {
    assert.strictEqual(bridgeSpans([line(0, 0, 17, 0.6), line(17, 0.6, 34, 0)], towers, 0.42).length, 1);
  });
});

describe('support geometry - resting between two strands', () => {
  const run = line(0, 0, 20, 0);
  const offset = (...ys) => strandSupport(run, index(ys.map(y => line(0, y, 20, y))), 0.45).offset;

  it('is supported by lines below on both sides', () => {
    assert.strictEqual(offset(0.2, -0.25), 0);
  });

  it('still hangs when the lines below are all on one side', () => {
    assert.ok(Math.abs(offset(0.25, 0.7) - 0.25) <= 0.01);
  });

  it('still hangs when the two sides are too far apart to meet under it', () => {
    assert.ok(Math.abs(offset(0.3, -0.35) - 0.3) <= 0.01);
  });
});
