// Grinding comes from the gears pulling the same filament again and again, so
// retractions are counted per stretch of filament one retraction long. Cura caps
// that at 90; no measured damage point was found, so 25 is a judgment call.
const MAX_RETRACTIONS_PER_STRETCH = 25;
const FIRMWARE_RETRACT_MM = 0.8; // G10 carries no length
const MAX_TOOL = 31; // higher T numbers are printer commands, not filaments

export class RetractionAnalyzer {
  constructor() {
    this.name = 'retraction';
    this._findings = [];
    this._overlayData = new Map(); // "layerNum:moveIndex" -> { retractionDensity, stringingRisk }
    this._retractionEvents = [];   // { lineIndex, type: 'retract'|'deretract', x, y, e }
  }

  // --- Engine Interface ---

  getSupportedOverlays() {
    return [
      { id: 'retraction-density', label: 'Retraction Density', unit: 'count' },
      { id: 'stringing-risk', label: 'Stringing Risk', unit: '' },
    ];
  }

  getOverlayData(overlayId, layerNum, moveIndex) {
    const key = `${layerNum}:${moveIndex}`;
    const data = this._overlayData.get(key);
    if (!data) return 0;
    switch (overlayId) {
      case 'retraction-density': return data.retractionDensity ?? 0;
      case 'stringing-risk': return data.stringingRisk ?? 0;
      default: return 0;
    }
  }

  getFindings() {
    return this._findings;
  }

  clear() {
    this._findings = [];
    this._overlayData.clear();
    this._retractionEvents = [];
  }

  // --- Retraction Event Parsing ---

  /**
   * Parse raw G-code lines to build retraction event timeline.
   * Tracks E position, relative/absolute mode, and X/Y position.
   */
  _parseRetractionEvents(lines) {
    const events = [];
    let currentX = 0;
    let currentY = 0;
    let currentE = 0;
    // Detect E mode: scan for M82/M83 to determine default
    // If M83 found first, use relative. If M82 found first, use absolute.
    // If neither found, default to relative (most slicers use M83).
    let relativeE = true;
    let modeExplicit = false;
    for (const scanLine of lines) {
      const trimScan = scanLine.trim();
      if (trimScan.match(/^M83\b/i)) { relativeE = true; modeExplicit = true; break; }
      if (trimScan.match(/^M82\b/i)) { relativeE = false; modeExplicit = true; break; }
    }
    // If no explicit mode, detect from E value patterns:
    // If we see G1 moves without XY where E values don't follow a negative pattern,
    // assume absolute mode (common in test data and some slicers)
    if (!modeExplicit) {
      let hasNegativeE = false;
      for (const scanLine of lines) {
        const trimScan = scanLine.trim().split(';')[0].trim();
        if (!trimScan.match(/^G[01]\b/i)) continue;
        const eMatch = trimScan.match(/E([-\d.]+)/i);
        if (eMatch && parseFloat(eMatch[1]) < 0) {
          hasNegativeE = true;
          break;
        }
      }
      // If negative E values are present, it's likely relative mode
      // If no negative E values, it's likely absolute mode
      relativeE = hasNegativeE;
    }
    let retracted = false;
    // Filament position and furthest point fed, kept separately for each tool
    const spools = new Map();
    let tool = 0;
    const spool = () => {
      if (!spools.has(tool)) spools.set(tool, { pos: 0, fed: 0 });
      return spools.get(tool);
    };
    let current = null; // the retraction being made, which a wipe may split over lines
    const retract = (i, length) => {
      current = { lineIndex: i, type: 'retract', x: currentX, y: currentY, tool, fed: spool().fed, length };
      events.push(current);
      retracted = true;
    };

    for (let i = 0; i < lines.length; i++) {
      const line = lines[i].trim();

      // Skip comments-only and empty lines
      if (!line || line.startsWith(';')) continue;

      // Strip inline comments
      const cmd = line.split(';')[0].trim();
      if (!cmd) continue;

      // E mode switches
      if (cmd.match(/^M83\b/i)) {
        relativeE = true;
        continue;
      }
      if (cmd.match(/^M82\b/i)) {
        relativeE = false;
        continue;
      }

      const toolMatch = cmd.match(/^T(\d+)\b/i);
      if (toolMatch && Number(toolMatch[1]) <= MAX_TOOL) {
        tool = Number(toolMatch[1]);
        continue;
      }
      if (cmd.match(/^G92\b/i)) {
        const e = cmd.match(/E([-\d.]+)/i);
        if (e) currentE = parseFloat(e[1]);
        continue;
      }

      // Firmware retraction
      if (cmd.match(/^G10\b/i)) {
        if (!retracted) retract(i, FIRMWARE_RETRACT_MM);
        continue;
      }

      // Firmware deretraction
      if (cmd.match(/^G11\b/i)) {
        if (retracted) {
          events.push({
            lineIndex: i,
            type: 'deretract',
            x: currentX,
            y: currentY,
          });
          retracted = false;
        }
        continue;
      }

      // Moves, arcs included: they feed filament too
      if (!cmd.match(/^G[0-3]\b/i)) continue;

      // Parse parameters
      const params = {};
      const paramRegex = /([XYEF])([-\d.]+)/gi;
      let m;
      while ((m = paramRegex.exec(cmd)) !== null) {
        params[m[1].toUpperCase()] = parseFloat(m[2]);
      }

      const hasX = 'X' in params;
      const hasY = 'Y' in params;
      const hasE = 'E' in params;

      // Update position
      if (hasX) currentX = params.X;
      if (hasY) currentY = params.Y;

      if (hasE) {
        let eDelta;
        if (relativeE) {
          eDelta = params.E;
          currentE += params.E;
        } else {
          eDelta = params.E - currentE;
          currentE = params.E;
        }

        const filament = spool();
        filament.pos += eDelta;
        filament.fed = Math.max(filament.fed, filament.pos);

        // Retraction: negative E (includes wipe moves with XY, e.g. BambuStudio)
        if (eDelta < -0.001) {
          if (!retracted) retract(i, -eDelta);
          else if (current) current.length -= eDelta;
        }
        // Deretraction: positive E, no XY movement (prime move)
        else if (eDelta > 0.001 && !hasX && !hasY) {
          if (retracted) {
            events.push({
              lineIndex: i,
              type: 'deretract',
              x: currentX,
              y: currentY,
            });
            retracted = false;
          }
        }
        // Extrusion with XY = normal printing move, clears retracted state
        else if (eDelta > 0.001 && (hasX || hasY)) {
          if (retracted) {
            // Implicitly deretracted by extrusion move
            retracted = false;
          }
        }
      }
    }

    return events;
  }

  /**
   * Build a Set of lineIndex values where retractions occur, and a Map from
   * lineIndex range to retraction events for fast lookup.
   */
  _buildRetractionIndexMap(events) {
    // Build sorted array for binary search in _hasRetractionBetween
    const indices = [];
    for (const evt of events) {
      if (evt.type === 'retract') {
        indices.push(evt.lineIndex);
      }
    }
    indices.sort((a, b) => a - b);
    return indices;
  }

  /**
   * Check if any retraction event exists between two line indices (exclusive).
   * Uses binary search on sorted array — O(log n) per call.
   */
  _hasRetractionBetween(retractionLineIndices, startLine, endLine) {
    const arr = retractionLineIndices;
    // Binary search for first index > startLine
    let lo = 0, hi = arr.length;
    while (lo < hi) {
      const mid = (lo + hi) >> 1;
      if (arr[mid] <= startLine) lo = mid + 1;
      else hi = mid;
    }
    // Check if that index is < endLine
    return lo < arr.length && arr[lo] < endLine;
  }

  // --- Grid Helpers ---

  _cellKey(x, y, cellSize) {
    const cx = Math.floor(x / cellSize);
    const cy = Math.floor(y / cellSize);
    return `${cx},${cy}`;
  }

  _buildCoverageGrid(moves, cellSize) {
    const grid = new Set();
    if (!moves) return grid;
    for (const move of moves) {
      if (!move.extrude) continue;
      // Mark cells along the extrusion path (start, mid, end points)
      const steps = Math.max(1, Math.ceil(Math.hypot(move.x2 - move.x1, move.y2 - move.y1) / cellSize));
      for (let s = 0; s <= steps; s++) {
        const t = s / steps;
        const x = move.x1 + (move.x2 - move.x1) * t;
        const y = move.y1 + (move.y2 - move.y1) * t;
        grid.add(this._cellKey(x, y, cellSize));
      }
    }
    return grid;
  }

  _isTravelOverMaterial(move, coverageGrid, cellSize) {
    if (coverageGrid.size === 0) return false;
    // Scale sample count with travel distance so long diagonals don't miss gaps
    const dist = Math.hypot(move.x2 - move.x1, move.y2 - move.y1);
    const numSamples = Math.max(3, Math.ceil(dist / cellSize));
    for (let i = 0; i <= numSamples; i++) {
      const t = i / numSamples;
      const x = move.x1 + (move.x2 - move.x1) * t;
      const y = move.y1 + (move.y2 - move.y1) * t;
      if (!coverageGrid.has(this._cellKey(x, y, cellSize))) return false;
    }
    return true;
  }

  // --- Where a string would show ---

  // A travel shows when it crosses an outer wall, or runs outside all of them
  // (between two parts). Inside the walls a string is hidden in the part.
  _travelShows(move, walls) {
    const side = (ax, ay, bx, by, px, py) => Math.sign((bx - ax) * (py - ay) - (by - ay) * (px - ax));
    const midX = (move.x1 + move.x2) / 2;
    const midY = (move.y1 + move.y2) / 2;
    let inside = false;
    for (const w of walls) {
      if (side(move.x1, move.y1, move.x2, move.y2, w.x1, w.y1) * side(move.x1, move.y1, move.x2, move.y2, w.x2, w.y2) < 0 &&
          side(w.x1, w.y1, w.x2, w.y2, move.x1, move.y1) * side(w.x1, w.y1, w.x2, w.y2, move.x2, move.y2) < 0) return true;
      // even-odd test for the midpoint: walls to its right
      if ((w.y1 > midY) !== (w.y2 > midY) && midX < w.x1 + (midY - w.y1) / (w.y2 - w.y1) * (w.x2 - w.x1)) inside = !inside;
    }
    return !inside;
  }

  // --- Context-Aware Threshold Logic ---

  static _TYPE_GROUPS = {
    WALL: new Set(['WALL-OUTER', 'WALL-INNER']),
    BRIDGE: new Set(['BRIDGE']),
    INFILL: new Set(['FILL', 'SOLID', 'TOP', 'BOTTOM']),
    SUPPORT: new Set(['SUPPORT', 'SUPPORT-INTERFACE']),
    GAP: new Set(['GAP INFILL']),
  };

  _getRetractionThreshold(moves, travelIndex, travelDist) {
    const G = RetractionAnalyzer._TYPE_GROUPS;

    let prevType = '';
    for (let i = travelIndex - 1; i >= 0; i--) {
      if (moves[i].extrude) {
        prevType = (moves[i].type || '').toUpperCase();
        break;
      }
    }

    let nextType = '';
    for (let i = travelIndex + 1; i < moves.length; i++) {
      if (moves[i].extrude) {
        nextType = (moves[i].type || '').toUpperCase();
        break;
      }
    }

    const prevIsBridge = G.BRIDGE.has(prevType);
    const nextIsBridge = G.BRIDGE.has(nextType);
    const prevIsWall = G.WALL.has(prevType);
    const nextIsWall = G.WALL.has(nextType);

    if (prevIsBridge && nextIsBridge) {
      return { threshold: Infinity, severity: 'info', suppress: true, riskMultiplier: 0.3 };
    }

    if (prevIsBridge || nextIsBridge) {
      return { threshold: 20, severity: 'info', suppress: false, riskMultiplier: 0.3 };
    }

    if (prevIsWall || nextIsWall) {
      return {
        threshold: 2,
        severity: travelDist > 10 ? 'critical' : 'warning',
        suppress: false,
        riskMultiplier: 1,
      };
    }

    const prevIsInfill = G.INFILL.has(prevType);
    const nextIsInfill = G.INFILL.has(nextType);
    if (prevIsInfill && nextIsInfill) {
      return {
        threshold: 10,
        severity: travelDist > 20 ? 'warning' : 'info',
        suppress: false,
        riskMultiplier: 0.5,
      };
    }

    const prevIsSupport = G.SUPPORT.has(prevType);
    const nextIsSupport = G.SUPPORT.has(nextType);
    if (prevIsSupport && nextIsSupport) {
      return {
        threshold: 10,
        severity: 'info',
        suppress: false,
        riskMultiplier: 0.4,
      };
    }

    const prevIsGap = G.GAP.has(prevType);
    const nextIsGap = G.GAP.has(nextType);
    if (prevIsGap && nextIsGap) {
      return {
        threshold: 8,
        severity: travelDist > 15 ? 'warning' : 'info',
        suppress: false,
        riskMultiplier: 0.5,
      };
    }

    return {
      threshold: 2,
      severity: travelDist > 10 ? 'critical' : 'warning',
      suppress: false,
      riskMultiplier: 1,
    };
  }

  // --- Main Analysis ---

  analyze(layerMoves, profile) {
    this.clear();

    const lines = profile._parsedLines || [];
    if (lines.length === 0) return;

    // Step 1: Parse retraction events from raw G-code
    const events = this._parseRetractionEvents(lines);
    this._retractionEvents = events;

    // Step 2: Build retraction index lookup
    const retractionLineIndices = this._buildRetractionIndexMap(events);

    // Step 3: Build retraction event grid for density overlay (cellSize 2mm)
    const cellSize = 2;
    const retractionGrid = new Map(); // cellKey -> count
    for (const evt of events) {
      if (evt.type === 'retract') {
        const key = this._cellKey(evt.x, evt.y, cellSize);
        retractionGrid.set(key, (retractionGrid.get(key) || 0) + 1);
      }
    }

    // Step 4: Walk layerMoves, compute overlays, and detect findings
    const layerNums = Object.keys(layerMoves).map(Number).sort((a, b) => a - b);

    for (let li = 0; li < layerNums.length; li++) {
      const layerNum = layerNums[li];
      const moves = layerMoves[layerNum];
      if (!moves || moves.length === 0) continue;

      // Build coverage grid from previous layer for stringing suppression
      const prevLayerMoves = li > 0 ? layerMoves[layerNums[li - 1]] : null;
      const coverageGrid = this._buildCoverageGrid(prevLayerMoves, cellSize);
      const outerWalls = moves.filter(m => m.extrude && /^(WALL-OUTER|OVERHANG)$/i.test(m.type || ''));

      for (let mi = 0; mi < moves.length; mi++) {
        const move = moves[mi];
        const travelDist = Math.hypot(move.x2 - move.x1, move.y2 - move.y1);

        if (move.extrude) {
          // Extrusion move: compute retraction density
          const midX = (move.x1 + move.x2) / 2;
          const midY = (move.y1 + move.y2) / 2;
          const midKey = this._cellKey(midX, midY, cellSize);

          // Count retractions in nearby cells (3x3 neighborhood)
          const cx = Math.floor(midX / cellSize);
          const cy = Math.floor(midY / cellSize);
          let density = 0;
          for (let dx = -1; dx <= 1; dx++) {
            for (let dy = -1; dy <= 1; dy++) {
              const neighborKey = `${cx + dx},${cy + dy}`;
              density += retractionGrid.get(neighborKey) || 0;
            }
          }

          this._overlayData.set(`${layerNum}:${mi}`, {
            retractionDensity: density,
            stringingRisk: 0, // extrusion moves have 0 stringing risk
          });
        } else {
          // Travel move: compute stringing risk and check for missing retraction
          // Find preceding extrusion move's lineIndex
          let precedingExtrusionLineIndex = -1;
          for (let pi = mi - 1; pi >= 0; pi--) {
            if (moves[pi].extrude) {
              precedingExtrusionLineIndex = moves[pi].lineIndex;
              break;
            }
          }

          // Check if retracted for this travel
          const travelRetracted = precedingExtrusionLineIndex >= 0 &&
            // up to and including this line: a wipe retracts while it moves
            this._hasRetractionBetween(retractionLineIndices, precedingExtrusionLineIndex, move.lineIndex + 1);

          // Context-aware threshold and risk multiplier
          const ctx = this._getRetractionThreshold(moves, mi, travelDist);

          // Suppress if travel is over material from previous layer
          const overMaterial = this._isTravelOverMaterial(move, coverageGrid, cellSize);

          // Stringing risk: modulated by context and retraction state
          const riskMultiplier = travelRetracted ? 0.1 : (overMaterial ? 0.15 : ctx.riskMultiplier);
          const stringingRisk = travelDist * riskMultiplier;

          this._overlayData.set(`${layerNum}:${mi}`, {
            retractionDensity: 0,
            stringingRisk,
          });

          // Missing retraction detection (context-aware)
          if (!ctx.suppress && !overMaterial && travelDist > ctx.threshold && precedingExtrusionLineIndex >= 0 && !travelRetracted &&
              this._travelShows(move, outerWalls)) {
            this._addFinding(ctx.severity, 'missing-retraction', layerNum, mi, move,
              'Missing retraction before travel move',
              `Travel of ${travelDist.toFixed(1)}mm without retraction on layer ${layerNum}. This may cause stringing.`,
              'Enable retraction in slicer settings or increase retraction trigger distance.',
              { travelDistance: travelDist });
          }
        }

      }
    }

    this._detectExcessiveRetractions(events, layerMoves, layerNums);
  }

  // --- Finding Detectors ---

  // One finding each time the count on a stretch of filament passes the limit.
  _detectExcessiveRetractions(events, layerMoves, layerNums) {
    const layers = layerNums.filter(n => layerMoves[n]?.length);
    const histories = new Map(); // tool -> { fed: [], start, over }
    let li = 0;

    for (const evt of events) {
      if (evt.type !== 'retract') continue;
      if (!histories.has(evt.tool)) histories.set(evt.tool, { fed: [], start: 0, over: false });
      const h = histories.get(evt.tool);
      h.fed.push(evt.fed);
      while (evt.fed - h.fed[h.start] > evt.length + 1e-6) h.start++;
      const count = h.fed.length - h.start;

      const over = count > MAX_RETRACTIONS_PER_STRETCH;
      const isNew = over && !h.over;
      h.over = over;
      if (!isNew || layers.length === 0) continue;

      while (li + 1 < layers.length && layerMoves[layers[li + 1]][0].lineIndex <= evt.lineIndex) li++;
      const moves = layerMoves[layers[li]];
      let mi = 0;
      while (mi + 1 < moves.length && moves[mi + 1].lineIndex <= evt.lineIndex) mi++;

      this._addFinding('warning', 'excessive-retractions', layers[li], mi, moves[mi],
        'Same filament retracted many times',
        `${count} retractions within ${evt.length.toFixed(1)}mm of filament on layer ${layers[li]}. The gears pull the same spot again and again, which can grind it.`,
        'Set a maximum retraction count or a longer minimum travel for retraction in your slicer.',
        { count, filamentWindow: evt.length });
    }
  }

  // --- Finding Helper ---

  _addFinding(severity, category, layerNum, moveIndex, move, title, description, suggestion, metadata) {
    const id = `rt-${category}-${this._findings.length}`;
    const midX = (move.x1 + move.x2) / 2;
    const midY = (move.y1 + move.y2) / 2;
    this._findings.push({
      id,
      engine: 'retraction',
      severity,
      category,
      title,
      description,
      suggestion,
      location: {
        layer: layerNum,
        lineStart: move.lineIndex,
        lineEnd: move.lineIndex,
        xyz: { x: midX, y: midY, z: 0 },
      },
      metadata: metadata || {},
    });
  }
}
