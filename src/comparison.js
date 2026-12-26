// Layer & File Comparison Mode
// Allows comparing two layers side-by-side or comparing against a second file.

export const LayerComparison = {
  active: false,
  compareLayerNum: null,
  compareParser: null,  // For file comparison (second parsed file)
  compareFindingsSummary: null, // { total, bySeverity } for the loaded compare file's motion/flow findings
  compareTint: [1.0, 0.5, 0.2], // Orange tint for compare layer

  activate(compareLayer) {
    this.active = true;
    this.compareLayerNum = compareLayer;
  },

  deactivate() {
    this.active = false;
    this.compareLayerNum = null;
    this.compareParser = null;
    this.compareFindingsSummary = null;
  },

  loadCompareFile(file, callback) {
    const reader = new FileReader();
    reader.onload = async (e) => {
      const p = new GcodeParser();
      await p.parseAsync(e.target.result, file.name);
      this.compareParser = p;
      this.compareFindingsSummary = this._computeFindingsSummary(p);
      if (callback) callback(p);
    };
    reader.readAsText(file);
  },

  // Cheap, eager-only findings (motion + flow) for the compare file, so loading
  // a second file doesn't trigger the expensive structural/thermal/retraction
  // engines just to show a comparison summary.
  _computeFindingsSummary(p) {
    if (typeof MotionAnalyzer === 'undefined' || typeof FlowAnalyzer === 'undefined') return null;
    const motion = new MotionAnalyzer(MotionAnalyzer.inferProfile(p.lines));
    motion.analyze(p.layerMoves, {});
    const flow = new FlowAnalyzer();
    const material = typeof getMaterialProfile !== 'undefined'
      ? getMaterialProfile(typeof inferMaterial !== 'undefined' ? inferMaterial(p.lines) : 'PLA')
      : { type: 'PLA' };
    flow.analyze(p.layerMoves, { material, _parsedLines: p.lines });

    const findings = [...motion.getFindings(), ...flow.getFindings()];
    const bySeverity = { critical: 0, warning: 0, info: 0 };
    for (const f of findings) bySeverity[f.severity] = (bySeverity[f.severity] || 0) + 1;
    return { total: findings.length, bySeverity };
  },

  // Finds the compare file's layer whose Z height is closest to the current
  // file's layer `layerNum`. Comparing by raw layer index breaks down as soon
  // as the two files don't share the same layer height (e.g. a reslice at a
  // different quality setting), since the same index then points at
  // different physical heights.
  _matchedCompareLayerNumber(layerNum) {
    if (typeof parser === 'undefined' || !this.compareParser) return layerNum;
    const currentLayer = parser.layers && parser.layers.find(l => l.number === layerNum);
    const targetZ = currentLayer ? currentLayer.zHeight : null;
    if (targetZ == null) return layerNum;

    const compareLayers = this.compareParser.layers;
    if (!compareLayers || compareLayers.length === 0) return layerNum;
    let best = null, bestDelta = Infinity;
    for (const l of compareLayers) {
      if (l.zHeight == null) continue;
      const delta = Math.abs(l.zHeight - targetZ);
      if (delta < bestDelta) { bestDelta = delta; best = l.number; }
    }
    return best != null ? best : layerNum;
  },

  getCompareMoves(layerNum) {
    if (this.compareParser) {
      const matched = this._matchedCompareLayerNumber(layerNum);
      return this.compareParser.layerMoves[matched] || [];
    }
    if (this.compareLayerNum != null) {
      return parser.layerMoves[this.compareLayerNum] || [];
    }
    return [];
  },

  getCompareZ(layerNum) {
    if (this.compareParser) {
      const matched = this._matchedCompareLayerNumber(layerNum);
      const l = this.compareParser.layers.find(x => x.number === matched);
      return l ? l.zHeight || 0 : 0;
    }
    if (this.compareLayerNum != null) {
      const l = parser.layers[this.compareLayerNum];
      return l ? l.zHeight || 0 : 0;
    }
    return 0;
  },

  computeDiffStats(movesA, movesB) {
    let extCountA = 0, extCountB = 0, extLenA = 0, extLenB = 0;
    for (const m of movesA) if (m.extrude) { extCountA++; extLenA += (m.eLength || 0); }
    for (const m of movesB) if (m.extrude) { extCountB++; extLenB += (m.eLength || 0); }
    return {
      moveCountA: extCountA, moveCountB: extCountB,
      moveDelta: extCountB - extCountA,
      extLenA: extLenA.toFixed(1), extLenB: extLenB.toFixed(1),
      extDelta: (extLenB - extLenA).toFixed(1)
    };
  }
};
