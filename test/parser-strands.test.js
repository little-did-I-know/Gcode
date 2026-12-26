import { describe, it } from 'node:test';
import assert from 'node:assert';
import { GcodeParser } from '../src/parser.js';

const parse = async (lines) => {
  const p = new GcodeParser();
  await p.parseAsync(lines.join('\n'), 't.gcode');
  return p;
};

describe('parser strand state', () => {
  it('tracks tool, Bambu and Prusa width/height comments by line', async () => {
    const p = await parse([';LAYER:0', '; LINE_WIDTH: 0.5', '; LAYER_HEIGHT: 0.2', 'G1 X10 E1', 'T2 H-1', ';WIDTH:0.45', ';HEIGHT:0.3', 'G1 X20 E2']);
    assert.deepStrictEqual(p.strandStateAt(3), { tool: 0, width: 0.5, height: 0.2 });
    assert.deepStrictEqual(p.strandStateAt(7), { tool: 2, width: 0.45, height: 0.3 });
  });

  it('ignores pseudo tools T255 and T1000', async () => {
    const p = await parse([';LAYER:0', 'T1', 'T1000', 'T255', 'G1 X10 E1']);
    assert.strictEqual(p.strandStateAt(4).tool, 1);
  });

  it('reads colours and diameters wherever they appear, and nothing from lookalike keys', async () => {
    const p = await parse(['; default_filament_colour = #111111', ';LAYER:0', 'G1 X10 E1', '; filament_colour = #0078BF;bad;#FF000080', '; filament_colour_type = 2;2', '; filament_diameter: 1.75,2.85']);
    assert.deepStrictEqual(p.filamentColours, ['#0078BF', null, '#FF0000']);
    assert.deepStrictEqual(p.filamentDiameters, [1.75, 2.85]);
  });

  it('resets between files', async () => {
    const p = await parse([';LAYER:0', 'T3', 'G1 X10 E1']);
    await p.parseAsync(';LAYER:0\nG1 X5 E1', 'b.gcode');
    assert.strictEqual(p.strandStateAt(1).tool, 0);
  });
});
