import { describe, it, beforeEach, afterEach } from 'node:test';
import assert from 'node:assert';
import { HoleDetector } from '../src/hole-detector.js';

// hole-detector.js reads the current file's parser as a bare global
// (parser.bounds, parser.layerMoves, parser.layers, parser.getLayerByNumber);
// there is no app shell in the suite.

function wallMove(x1, y1, x2, y2) {
  return { x1, y1, x2, y2, extrude: true, type: 'WALL-OUTER' };
}
function infillMove(x1, y1, x2, y2) {
  return { x1, y1, x2, y2, extrude: true, type: 'FILL' };
}

// A 10x10mm square outline only (no infill) — a hollow box with one hole in the middle.
function squareOutlineMoves() {
  return [
    wallMove(0, 0, 10, 0),
    wallMove(10, 0, 10, 10),
    wallMove(10, 10, 0, 10),
    wallMove(0, 10, 0, 0),
  ];
}

// A 10x10mm square fully filled with horizontal infill lines — no hole.
function solidSquareMoves() {
  const lines = [];
  for (let y = 0; y <= 10; y++) lines.push(infillMove(0, y, 10, y));
  return lines;
}

describe('HoleDetector', () => {
  let detector;
  beforeEach(() => {
    detector = new HoleDetector();
    detector.resolution = 1;
    detector.lineWidth = 1;
    globalThis.parser = {
      bounds: { minX: 0, maxX: 10, minY: 0, maxY: 10 },
      layerMoves: { 0: squareOutlineMoves() },
      layers: [{ number: 0 }],
      getLayerByNumber: (n) => ({ number: n, zHeight: n * 0.2 }),
    };
  });
  afterEach(() => {
    delete globalThis.parser;
  });

  it('rasterizes a wall outline into a grid with both filled and empty cells, and caches the result', () => {
    const { grid } = detector.rasterizeLayer(0, false);
    assert.ok(grid.some(v => v === 1), 'expected some filled cells (the wall)');
    assert.ok(grid.some(v => v === 0), 'expected some empty cells (outside + the hole)');
    const cached = detector.rasterizeLayer(0, false);
    assert.strictEqual(cached.grid, grid, 'second call for the same layer/ignoreInfill must hit the cache');
  });

  it('ignoreInfill skips infill-type moves when rasterizing', () => {
    globalThis.parser.layerMoves[0] = solidSquareMoves();
    const withInfill = detector.rasterizeLayer(0, false);
    const withoutInfill = detector.rasterizeLayer(0, true);
    assert.ok(withInfill.grid.some(v => v === 1));
    assert.ok(withoutInfill.grid.every(v => v === 0), 'infill-only layer should rasterize empty when ignored');
  });

  it('detects the hollow interior of a square outline as a single hole near its center', () => {
    const holes = detector.detectHoles(0, 1, false);
    assert.strictEqual(holes.length, 1);
    assert.ok(holes[0].diameterMm > 1);
    assert.ok(Math.abs(holes[0].centroid.x - 5) < 2, `centroid.x should be near 5, got ${holes[0].centroid.x}`);
    assert.ok(Math.abs(holes[0].centroid.y - 5) < 2, `centroid.y should be near 5, got ${holes[0].centroid.y}`);
  });

  it('a fully solid square has no hole', () => {
    globalThis.parser.layerMoves[0] = solidSquareMoves();
    const holes = detector.detectHoles(0, 1, false);
    assert.strictEqual(holes.length, 0);
  });

  it('filters out holes smaller than minDiameterMm', () => {
    const holes = detector.detectHoles(0, 1000, false);
    assert.strictEqual(holes.length, 0);
  });

  it('findHoleAtPoint finds the hole for an interior point and returns null outside it', () => {
    detector.detectHoles(0, 1, false);
    const found = detector.findHoleAtPoint(5, 5, 0);
    assert.ok(found, 'expected to find hole at center');
    const outside = detector.findHoleAtPoint(-5, -5, 0);
    assert.strictEqual(outside, null);
  });

  it('clearCache resets grid cache and hole state', () => {
    detector.detectHoles(0, 1, false);
    assert.ok(detector.holes.size > 0);
    detector.clearCache();
    assert.strictEqual(detector.holes.size, 0);
    assert.strictEqual(detector.gridCache.size, 0);
  });
});

describe('HoleDetector.analyzeHoleDepth', () => {
  afterEach(() => { delete globalThis.parser; });

  it('finds the floor layer where the footprint becomes solid, and computes depth from zHeight', () => {
    const detector = new HoleDetector();
    detector.resolution = 1;
    detector.lineWidth = 1;
    globalThis.parser = {
      bounds: { minX: 0, maxX: 10, minY: 0, maxY: 10 },
      layerMoves: {
        2: squareOutlineMoves(),
        1: squareOutlineMoves(),
        0: solidSquareMoves(), // floor: fully filled footprint
      },
      getLayerByNumber: (n) => ({ number: n, zHeight: n * 0.2 }),
    };
    const holes = detector.detectHoles(2, 1, false);
    assert.strictEqual(holes.length, 1);
    const hole = detector.analyzeHoleDepth(holes[0], 2);
    assert.strictEqual(hole.floorLayer, 0);
    assert.ok(Math.abs(hole.depthMm - 0.4) < 1e-9, `expected depth 0.4, got ${hole.depthMm}`);
  });

  it('reports a through-hole (no floor, depthMm null) when no layer below closes it off', () => {
    const detector = new HoleDetector();
    detector.resolution = 1;
    detector.lineWidth = 1;
    globalThis.parser = {
      bounds: { minX: 0, maxX: 10, minY: 0, maxY: 10 },
      layerMoves: { 0: squareOutlineMoves(), 1: squareOutlineMoves() },
      getLayerByNumber: (n) => ({ number: n, zHeight: n * 0.2 }),
    };
    const holes = detector.detectHoles(1, 1, false);
    const hole = detector.analyzeHoleDepth(holes[0], 1);
    assert.strictEqual(hole.floorLayer, -1);
    assert.strictEqual(hole.depthMm, null);
  });
});

describe('HoleDetector.scanAllLayers', () => {
  afterEach(() => { delete globalThis.parser; });

  it('deduplicates the same hole seen across multiple layers and reports progress', async () => {
    const detector = new HoleDetector();
    detector.resolution = 1;
    detector.lineWidth = 1;
    globalThis.parser = {
      bounds: { minX: 0, maxX: 10, minY: 0, maxY: 10 },
      layerMoves: { 0: squareOutlineMoves(), 1: squareOutlineMoves() },
      layers: [{ number: 0 }, { number: 1 }],
      getLayerByNumber: (n) => ({ number: n, zHeight: n * 0.2 }),
    };
    const progress = [];
    const holes = await detector.scanAllLayers(1, false, (done, total) => progress.push([done, total]));
    assert.strictEqual(holes.length, 1, 'the same hole seen on both layers should be deduplicated to one');
    assert.ok(progress.length > 0, 'expected progress callbacks');
  });

  it('keeps two holes separate when they do not overlap', async () => {
    const detector = new HoleDetector();
    detector.resolution = 1;
    detector.lineWidth = 1;
    globalThis.parser = {
      bounds: { minX: 0, maxX: 30, minY: 0, maxY: 10 },
      layerMoves: {
        0: [
          ...squareOutlineMoves(), // hole near (5,5)
          wallMove(20, 0, 30, 0), wallMove(30, 0, 30, 10), wallMove(30, 10, 20, 10), wallMove(20, 10, 20, 0), // hole near (25,5)
        ],
      },
      layers: [{ number: 0 }],
      getLayerByNumber: (n) => ({ number: n, zHeight: n * 0.2 }),
    };
    const holes = await detector.scanAllLayers(1, false, () => {});
    assert.strictEqual(holes.length, 2);
  });
});
