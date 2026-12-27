import { describe, it } from 'node:test';
import assert from 'node:assert';
import fs from 'node:fs';
import { applyTweaks } from '../src/tweaks.js';
import { GcodeModifier } from '../src/modifier.js';
import { GcodeParser } from '../src/parser.js';
import { scanConditions, conditionsAt } from '../src/print-conditions.js';
import { FanProfileEngine } from '../src/fan-profile.js';

const layer = (number, ...body) => ['; CHANGE_LAYER', `; layer num/total_layer_count: ${number + 1}/4`, ...body];

const PRINT = [
  'M104 S220',
  'M106 S0',
  ...layer(0, 'M106 S0', 'G1 X1 Y1 E1'),
  ...layer(1, 'M106 S255 ; overhang', 'M106 P2 S100', 'G1 X2 Y2 E1'),
  ...layer(2, 'M104 S230 ; set nozzle temperature', 'M106 S127', 'G1 X3 Y3 E1'),
  ...layer(3, 'G1 X4 Y4 E1', 'G1 E-1'),
  '; MACHINE_END_GCODE_START',
  'M106 S0',
  'M104 S0',
];

const layersOf = lines => {
  const starts = lines.map((l, i) => (l === '; CHANGE_LAYER' ? i : -1)).filter(i => i >= 0);
  return starts.map((start, n) => ({ number: n, startLine: start, endLine: (starts[n + 1] ?? lines.length) - 1 }));
};

const fan = (from, to, value, extra = {}) => ({ id: 'f', setting: 'fan', from, to, value, enabled: true, ...extra });
const temp = (from, to, value, extra = {}) => ({ id: 't', setting: 'nozzle', from, to, value, enabled: true, ...extra });
const run = (tweaks, lines = PRINT) => applyTweaks(lines, layersOf(lines), tweaks);

// Value in effect at every extruding line of the output, by layer
const effective = (lines, key) => {
  const events = scanConditions(lines);
  return layersOf(lines).map(l => {
    const seen = new Set();
    for (let i = l.startLine; i <= l.endLine; i++) {
      if (/^G1 X.*E[\d.]/.test(lines[i])) seen.add(conditionsAt(events, i)[key]);
    }
    return [...seen];
  });
};

describe('applyTweaks', () => {
  it('returns the original lines when every tweak is off', () => {
    const result = run([fan(1, 2, 40, { enabled: false }), temp(0, null, 200, { enabled: false })]);
    assert.deepStrictEqual(result.lines, PRINT);
  });

  it('holds the fan over the range against the slicer and restores it afterwards', () => {
    const { lines } = run([fan(1, 2, 60)]);
    assert.deepStrictEqual(effective(lines, 'fan'), [[0], [0.6], [0.6], [127 / 255]]);
  });

  it('leaves other fans and comments alone', () => {
    const { lines } = run([fan(1, 2, 60)]);
    assert.ok(lines.includes('M106 P2 S100'));
    assert.ok(lines.includes('M106 S153 ; overhang'));
  });

  it('holds the nozzle temperature and restores the value the file would have had', () => {
    const { lines } = run([temp(1, 2, 210)]);
    assert.deepStrictEqual(effective(lines, 'nozzle'), [[220], [210], [210], [230]]);
  });

  it('never touches the end sequence, and restores before it', () => {
    const { lines } = run([fan(2, null, 80), temp(2, null, 210)]);
    const end = lines.indexOf('; MACHINE_END_GCODE_START');
    assert.deepStrictEqual(lines.slice(end), ['; MACHINE_END_GCODE_START', 'M106 S0', 'M104 S0']);
    const events = scanConditions(lines);
    assert.strictEqual(conditionsAt(events, end - 1).nozzle, 230);
    assert.strictEqual(conditionsAt(events, end - 1).fan, 127 / 255);
  });

  it('stops at the last printing move when the end sequence is not marked', () => {
    const lines = PRINT.filter(l => l !== '; MACHINE_END_GCODE_START');
    const out = run([fan(3, null, 80)], lines).lines;
    assert.deepStrictEqual(out.slice(-2), ['M106 S0', 'M104 S0']);
  });

  it('lets a later tweak win where two overlap', () => {
    const { lines } = run([fan(0, 3, 20), fan(1, 1, 90)]);
    assert.deepStrictEqual(effective(lines, 'fan').map(v => Math.round(v[0] * 100)), [20, 90, 20, 20]);
  });

  it('reports a layer range that is not in the file and changes nothing', () => {
    const result = run([fan(9, 12, 50)]);
    assert.deepStrictEqual(result.lines, PRINT);
    assert.match(result.problems[0], /layers 9/i);
  });

  it('refuses values that make no sense', () => {
    for (const bad of [fan(0, 1, 101), fan(0, 1, -1), temp(0, 1, 20), temp(0, 1, NaN), fan(2, 1, 50)]) {
      const result = run([bad]);
      assert.deepStrictEqual(result.lines, PRINT);
      assert.strictEqual(result.problems.length, 1);
    }
  });

  it('maps every original line to its new position', () => {
    const { lines, newIndex } = run([fan(1, 2, 60)]);
    PRINT.forEach((line, i) => {
      if (!line.startsWith('M106')) assert.strictEqual(lines[newIndex[i]], line);
    });
  });

  it('does not change its input', () => {
    const copy = [...PRINT];
    run([fan(0, 3, 50), temp(0, 3, 210)]);
    assert.deepStrictEqual(PRINT, copy);
  });
});

describe('applyTweaks across tool changes', () => {
  const change = (tool, temperature) => [
    '; CP TOOLCHANGE START', `M620 S${tool}A`, 'M106 P1 S0', `T${tool}`, `M109 S${temperature}`,
    `M621 S${tool}A`, 'M106 S51', '; CP TOOLCHANGE END',
  ];
  const TWO = [
    'T0', 'M104 S220',
    ...layer(0, 'G1 X1 Y1 E1', ...change(1, 250), 'G1 X2 Y2 E1', ...change(0, 220), 'G1 X3 Y3 E1'),
    ...layer(1, 'G1 X4 Y4 E1'),
    '; MACHINE_END_GCODE_START',
  ];

  it('asks which filament a temperature change is for', () => {
    const result = run([temp(0, 1, 210)], TWO);
    assert.deepStrictEqual(result.lines, TWO);
    assert.match(result.problems[0], /filament/i);
  });

  it('changes only the named filament and never rewrites a tool change', () => {
    const { lines } = run([temp(0, 1, 210, { filament: 0 })], TWO);
    assert.deepStrictEqual(effective(lines, 'nozzle'), [[210, 250], [210]]);
    for (const line of change(1, 250).concat(change(0, 220))) assert.ok(lines.includes(line), line);
  });

  it('sets the fan again after a tool change changed it', () => {
    const { lines } = run([fan(0, 1, 60)], TWO);
    assert.deepStrictEqual(effective(lines, 'fan'), [[0.6], [0.6]]);
  });
});

describe('tweaks in the export', () => {
  const parse = async lines => {
    const parser = new GcodeParser();
    await parser.parseAsync(lines.join('\n'), 'x.gcode');
    return parser;
  };

  it('keeps other changes on their layer after lines are added', async () => {
    const parser = await parse(PRINT);
    const modifier = new GcodeModifier();
    modifier.addTweak({ setting: 'fan', from: 0, to: 3, value: 40 });
    modifier.addCustom(2, 'M117 here');
    const out = modifier.applyAll(parser.lines, parser);
    const at = out.indexOf('M117 here');
    const starts = layersOf(out);
    assert.ok(at > starts[2].startLine && at < starts[3].startLine);
  });

  it('can switch a tweak off and on', async () => {
    const parser = await parse(PRINT);
    const modifier = new GcodeModifier();
    const mod = modifier.addTweak({ setting: 'fan', from: 0, to: 3, value: 40 });
    modifier.toggleTweak(mod.id);
    assert.deepStrictEqual(modifier.applyAll(parser.lines, parser), parser.lines);
    modifier.toggleTweak(mod.id);
    assert.notDeepStrictEqual(modifier.applyAll(parser.lines, parser), parser.lines);
  });

  it('replaces the list entry when toggled, so undo history is not rewritten', () => {
    const modifier = new GcodeModifier();
    const mod = modifier.addTweak({ setting: 'fan', from: 0, to: 3, value: 40 });
    modifier.toggleTweak(mod.id);
    assert.strictEqual(mod.enabled, true);
    assert.strictEqual(modifier.modifications[0].enabled, false);
  });
});

describe('applyTweaks on the sample H2C files', () => {
  for (const name of ['3DBenchy_ASA_h2c', 'test_cube_h2c_multi_material_dual_nozzle_pla']) {
    const path = new URL(`../gcode_files/bambu-tests/${name}.gcode`, import.meta.url);
    it(`holds the fan outside tool changes in ${name}`, { skip: !fs.existsSync(path) && 'sample not present' }, async () => {
      const parser = new GcodeParser();
      await parser.parseAsync(fs.readFileSync(path, 'utf8'), `${name}.gcode`);
      const last = parser.layers.at(-1).number;
      const { lines, problems } = applyTweaks(parser.lines, parser.layers, [fan(1, last - 1, 60)]);
      assert.deepStrictEqual(problems, []);
      let inRange = false, inBlock = false, inSwap = false, wrong = 0;
      for (const line of lines) {
        const layerNum = line.match(/^; layer num\/total_layer_count: (\d+)/);
        if (layerNum) inRange = layerNum[1] - 1 >= 1 && layerNum[1] - 1 <= last - 1;
        if (/^; CP[ _]TOOLCHANGE START/.test(line)) inBlock = true;
        if (/^; CP[ _]TOOLCHANGE END/.test(line)) inBlock = false;
        if (/^M620 S\d+A/.test(line)) inSwap = true;
        if (/^M621 S\d+A/.test(line)) inSwap = false;
        const isFan = /^M106 (?!P[^1])/.test(line) && !line.includes('tweak: restore');
        if (inRange && !inBlock && !inSwap && isFan && !/S153\b/.test(line)) wrong++;
      }
      assert.strictEqual(wrong, 0);
    });
  }
});

describe('nozzle temperature limits', () => {
  const header = ['; filament_type = PLA', '; nozzle_temperature_range_low = 190', '; nozzle_temperature_range_high = 240'];

  it("stays inside the range the file gives for the filament", () => {
    const lines = [...header, ...PRINT];
    const result = run([temp(1, 2, 250)], lines);
    assert.deepStrictEqual(result.lines, lines);
    assert.match(result.problems[0], /190.*240/);
    assert.deepStrictEqual(run([temp(1, 2, 240)], lines).problems, []);
  });

  it('falls back to the material table when the file gives only the material', () => {
    const result = run([temp(1, 2, 270)], ['; filament_type = PLA', ...PRINT]);
    assert.match(result.problems[0], /190.*230/);
  });
});

describe('fan rules as tweaks', () => {
  it('gives one range for each stretch of layers the rules cover, part fan only', () => {
    const engine = new FanProfileEngine();
    engine.clearRules();
    engine.addRule({ type: 'layer-range', startLayer: 0, endLayer: 2, channel: 0, speed: 0 });
    engine.addRule({ type: 'layer-range', startLayer: 6, endLayer: Infinity, channel: 0, speed: 80 });
    engine.addRule({ type: 'layer-range', startLayer: 0, endLayer: 9, channel: 1, speed: 30 });
    assert.deepStrictEqual(engine.partFanRanges(10), [{ from: 0, to: 2, value: 0 }, { from: 6, to: 9, value: 80 }]);
  });

  it('gives nothing when no rule touches the part fan', () => {
    const engine = new FanProfileEngine();
    engine.clearRules();
    assert.deepStrictEqual(engine.partFanRanges(10), []);
  });
});

describe('tweaks with print recovery', () => {
  it('still applies when the range starts below the resume layer', async () => {
    const parser = new GcodeParser();
    const lines = PRINT.map(l => l.replace(/^; CHANGE_LAYER$/, '; CHANGE_LAYER\n; Z_HEIGHT: 1')).join('\n');
    await parser.parseAsync(lines, 'x.gcode');
    const modifier = new GcodeModifier();
    modifier.addRecovery(2);
    modifier.addTweak({ setting: 'fan', from: 0, to: 3, value: 40 });
    const out = modifier.applyAll(parser.lines, parser);
    const resumed = out.indexOf('; === END RECOVERY HEADER ===');
    assert.ok(out.indexOf('M106 S102 ; tweak') > resumed);
  });
});
