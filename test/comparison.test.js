import { describe, it, beforeEach, afterEach } from 'node:test';
import assert from 'node:assert';
import fs from 'node:fs';
import { GcodeParser } from '../src/parser.js';
import { MotionAnalyzer } from '../src/motion-analyzer.js';
import { FlowAnalyzer } from '../src/flow-analyzer.js';
import { inferMaterial, getMaterialProfile } from '../src/material-profiles.js';
import { LayerComparison } from '../src/comparison.js';

const SAMPLE = fs.readFileSync(new URL('./fixtures/fibreseeker_mini.gcode', import.meta.url), 'utf8');

// comparison.js reads GcodeParser / FileReader as browser globals; there is no DOM in the suite.
class FakeFileReader {
  readAsText(file) {
    queueMicrotask(() => this.onload({ target: { result: file.text } }));
  }
}

describe('LayerComparison.loadCompareFile', () => {
  beforeEach(() => {
    globalThis.GcodeParser = GcodeParser;
    globalThis.FileReader = FakeFileReader;
    LayerComparison.deactivate();
  });
  afterEach(() => {
    delete globalThis.GcodeParser;
    delete globalThis.FileReader;
    LayerComparison.deactivate();
  });

  it('parses the file and hands the parsed parser to the callback', async () => {
    const p = await new Promise((resolve, reject) => {
      LayerComparison.loadCompareFile({ name: 'other.gcode', text: SAMPLE }, resolve);
      setTimeout(() => reject(new Error('callback never fired')), 2000);
    });
    assert.ok(p.layers.length > 0, 'compare parser has layers');
    assert.strictEqual(LayerComparison.compareParser, p);
    assert.ok(LayerComparison.getCompareMoves(p.layers[0].number).length > 0);
  });

  it('computes a motion/flow findings summary for the compare file', async () => {
    globalThis.MotionAnalyzer = MotionAnalyzer;
    globalThis.FlowAnalyzer = FlowAnalyzer;
    globalThis.inferMaterial = inferMaterial;
    globalThis.getMaterialProfile = getMaterialProfile;
    try {
      await new Promise((resolve, reject) => {
        LayerComparison.loadCompareFile({ name: 'other.gcode', text: SAMPLE }, resolve);
        setTimeout(() => reject(new Error('callback never fired')), 2000);
      });
      assert.ok(LayerComparison.compareFindingsSummary, 'expected a findings summary');
      assert.strictEqual(typeof LayerComparison.compareFindingsSummary.total, 'number');
      assert.deepStrictEqual(
        Object.keys(LayerComparison.compareFindingsSummary.bySeverity).sort(),
        ['critical', 'info', 'warning']
      );
    } finally {
      delete globalThis.MotionAnalyzer;
      delete globalThis.FlowAnalyzer;
      delete globalThis.inferMaterial;
      delete globalThis.getMaterialProfile;
    }
  });
});

describe('LayerComparison Z-height alignment', () => {
  afterEach(() => {
    delete globalThis.parser;
    LayerComparison.deactivate();
  });

  it('matches the compare layer by closest Z height, not by raw index, when layer heights differ', () => {
    // Current file: 0.2mm layers (Z 0.2, 0.4, 0.6 at indices 0,1,2).
    globalThis.parser = {
      layers: [{ number: 0, zHeight: 0.2 }, { number: 1, zHeight: 0.4 }, { number: 2, zHeight: 0.6 }],
    };
    // Compare file (reslice at 0.3mm layers): Z 0.3, 0.6, 0.9 at indices 0,1,2.
    LayerComparison.compareParser = {
      layers: [{ number: 0, zHeight: 0.3 }, { number: 1, zHeight: 0.6 }, { number: 2, zHeight: 0.9 }],
      layerMoves: { 0: ['layer0-moves'], 1: ['layer1-moves'], 2: ['layer2-moves'] },
    };

    // Current layer 1 is at Z 0.4. Same index (1) in the compare file is Z 0.6 (delta 0.2),
    // but compare layer 0 (Z 0.3) is closer (delta 0.1) and is the physically correct match.
    assert.strictEqual(LayerComparison.getCompareZ(1), 0.3);
    assert.deepStrictEqual(LayerComparison.getCompareMoves(1), ['layer0-moves']);
  });

  it('falls back to matching by raw index when there is no current file to read a Z height from', () => {
    LayerComparison.compareParser = {
      layers: [{ number: 0, zHeight: 0.3 }, { number: 1, zHeight: 0.6 }],
      layerMoves: { 0: ['layer0-moves'], 1: ['layer1-moves'] },
    };
    assert.deepStrictEqual(LayerComparison.getCompareMoves(1), ['layer1-moves']);
  });
});
