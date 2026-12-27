# STEP regression fixtures for G-Code Modifier

16 original CAD fixtures for generating reproducible slicer outputs for
[little-did-I-know/Gcode](https://github.com/little-did-I-know/Gcode).
Designed against the uploaded G-Code Modifier implementation and the
repository's existing `test/*.test.js` structure. No application code is modified.

## Quick start

1. Import one STEP from `models/` into Bambu Studio or OrcaSlicer. Preserve the
   1:1 millimeter scale and orientation; all models are grounded at Z=0.
2. Use your printer's normal, verified profile. Start with the baseline settings
   below. For multipart models, retain the original body positions and print by
   layer (not sequentially), unless testing a deliberate alternate configuration.
3. Slice, inspect the slicer's preview, and export **plain text G-code** to your
   local fixture directory. Keep the unmodified slicer file as the golden input.
4. Open the G-code in G-Code Modifier. Run the matching checks in the table.
   Export the edited result to a separate file and compare it with the original.
5. Record exact slicer version, printer preset, filament preset, process
   settings, model name, and any profile overrides. Save the slicer project
   (e.g. 3MF) next to the output if repeatability is important.

### Baseline profile (suggested, not a bundled printer preset)

| Setting | Suggested value |
|---|---|
| Printer | Bambu X1C 0.4 mm; repeat selected cases for any supported H-series profile and a non-Bambu printer |
| Nozzle | 0.4 mm |
| Filament | PLA, manufacturer's standard profile |
| First/other layer height | 0.20 / 0.20 mm |
| Walls | 2 |
| Top/bottom shell layers | 3 / 3 |
| Infill | 15%, rectilinear |
| Supports | Off except where specified |
| Brim | Off for baseline, unless needed for real printing |
| Print sequence | By layer |
| Arc fitting | Off for baseline; make an enabled variant of case 03 where supported |
| Variable layers, vase | Off except variants of cases 10 and 14 |
| Retraction, fan, speeds, acceleration, start/end code | Normal printer/material defaults; record exact values |
| Output | Plain text .gcode; optionally also .bgcode for compatible binary-parser tests |

Use the preview and export only for regression tests. These instructions do not
require sending any G-code to a printer. Eject, recovery, layer offsets, tool
changes and manual motion edits may be unsafe on actual hardware; verify
machine bounds, clearance, extrusion state and firmware compatibility
independently before considering any physical print.

## Model/test matrix

Dimensions and feature values are nominal CAD geometry, not exact extrusion
bounds. Slicer tessellation, line width, layer rounding, brim, purge lines,
prime towers and machine start/end movements can change G-code statistics.
Film/filament or command variants are **not** automatically encoded by STEP.

| ID | Fixture | Target tests and expected observations | Variant / action |
|---|---|---|---|
| 01 | Baseline cube (20×20×10) | Basic parse, 50 nominal 0.2-mm object layers, constant rectangular contour; nonempty render, unchanged no-op export, correct pause/custom insertion and recovery | Insert a pause and a uniquely identifiable comment at a middle layer; edit/export separately |
| 02 | Step tower (28×24×16) | Cross-section shrinks at Z=4, 8, 12 mm; verify layer navigation, offset range, pause/recovery, comparison | Use temporary +0.10 mm offset on a short selected middle range in an offline copy; verify neighboring layers unchanged |
| 03 | Annulus Ø30, ID14, H8 | Two circular boundaries, center remains open; compare G1 paths with arc-fitted output, circular hole and realistic strands | Slice with arc fitting off/on; compare bounds within slicer tolerance, G2/G3 when generated |
| 04 | Through holes Ø3, 5, 8, 12 | Four nominal through bores throughout height; threshold and hole persistence; larger holes are positive controls, Ø3 is below 4-mm threshold | Solid infill for controlled closed regions, scan with infill ignored and compare; vary threshold. 0.5-mm rasterization means marginal 5-mm detection is not guaranteed |
| 05 | Blind/capped cavities | Pocket Ø8 opens above Z=2; Ø10 above Z=5; internal Ø8 cavity exists between Z=2 and 8. Check scan birth/death and depths | Supports off for isolated void geometry; compare detected depths to sliced layers; no actual insert or hardware pause |
| 06 | Thin walls | Ribs 0.45, 0.8, 1.2, 1.6 and 2.4 mm on 1.2-mm base; line-width/flow and bead rendering | Slice with classic and variable-width wall generator; some thin ribs may vanish |
| 07 | Retraction islands | Three isolated Ø6×18 cylinders; repeated disconnected travel, retraction and optional Z-hop | Export normal and approved alternate retraction/Z-hop settings; inspect travel visualization and retraction analysis |
| 08 | Bridge spans | Three open spans 8, 16, 24 mm, underside Z=7, cap 2 mm. Inspect bridge regions and cooling/sag analysis | Supports off; apply offline fan rule for bridge moves, check export and reset |
| 09 | Overhang angles | Three wedges, 30°, 45°, 60° from vertical; inspect unsupported-area ordering and support/thermal overlays | Supports off/on paired exports; slicer severity labels vary |
| 10 | Sloped roof | Solid wedge rises 4–16 mm; progressively changing contour, variable layer thickness when adaptive enabled | Fixed vs adaptive layer heights; verify parsed Z and thickness versus slicer preview |
| 11 | Asymmetric edit key | L-shaped outline, side tab, off-center hole; mirror/rotation visibly distinguishable. Test edit/delete, undo/redo, compare and cross section | Transform a selected group offline; verify selected XY only, undo restores original, redo reproduces edit |
| 12 | Multifilament parts | Three separate shapes heights 8, 12, 16 mm; tool assignment changes during layers | Split to parts/objects if needed, assign 3 distinct filament slots; compare AMS/tool/nozzle events and displayed colors. Where supported, repeat with multi-nozzle mapping |
| 13 | Warp plate | Thin 85×45×2.4 mm rectangle with holes; long straight segments, first-layer and thermal/warp metrics | Compare brim off/on and normal vs slower process presets; do not treat predictions as physical measurements |
| 14 | Vase frustum | Taper Ø24→34 over 24 mm, solid CAD; spiral-vase slicer makes continuous outer wall | Slice standard and vase mode (one perimeter, zero top/infill); continuous-Z variant may not have conventional layer markers |
| 15 | Many objects | 36 separated 4-mm cubes on 9-mm pitch; many disconnected contours, travel and render load | Preserve relative grid positions; measure parse/render time on same machine, compare after edits |
| 16 | Support cantilever | 22-mm horizontal unsupported extension, underside Z=14; support and interface paths | Enable supports and interface; compare support-off export for analysis only |

## Expected invariants and negative cases

These are intended test goals rather than claims that the current application
passes them. Confirm against actual sliced files before promoting assertions
into automated regression tests.

- All geometry imports as valid solids (no mesh reconstruction), with nominal
  bounding box and volume in `manifest.json`. Multiple solids are intentional.
- Parse, layer navigation and rendering should complete without nonfinite
  coordinates, crashes, or unexpected empty layers.
- Inspect **object** extrusions separately from start/end, purge, brim, support
  and travels. Do not assert that whole-file bounds equal CAD dimensions.
- Pause/custom changes should land at requested valid insertion points.
  Test first/middle/last layer and invalid/out-of-range input rejection. Use
  a comment marker for custom-code tests.
- Offset, transform, deletion and extrusion repair should preserve unrelated
  commands and coherent motion/extrusion state. Test both absolute and relative E
  fixtures if your slicer supports exporting them. Undo/redo should restore the
  exact intended state.
- Verify export/reparse, diff review, and source file immutability. Do not
  rely on byte-identical no-op exports unless newline/encoding handling is
  expected to preserve bytes exactly; compare normalized text if appropriate.
- Recovery/eject tests should inspect exported sequences offline only; check
  machine-specific positioning and reestablishment of modal state.
- Verify fan and pressure-advance rule placement against actual roles/lines;
  use an appropriate firmware profile. Pressure-advance calibration itself
  is generated by the application and does not need a STEP model.
- Use synthetic text fixtures as well for corrupted G-code, malformed syntax,
  missing headers, G90/G91 switches, G92 resets, unusual arc commands and
  invalid tool indexes. Geometry cannot guarantee such command sequences.

## Suggested repository placement

The current repository uses Node's built-in test runner and ES modules in
`src/`. Keep this package isolated so CadQuery isn't a runtime dependency.

```
test/
  fixtures/
    cad/
      models/*.step
      generate.py
      requirements.txt
      manifest.json
      README.md
    sliced/
      <slicer>/<printer>/<fixture>_<variant>.gcode
      <slicer>/<printer>/<fixture>_<variant>.json
```

Use the slicer metadata template provided in this package. Capture SHA-256
for checked-in G-code; keep original exports separate from edited versions.
Avoid committing large duplicate G-code outputs without reviewing repository
size. Existing Node tests still run with `node --test`.

## Regenerate and verify CAD

Python 3.12 and CadQuery 2.7.0 were used to create the models.

```sh
python -m venv .venv
# Activate the environment for your operating system, then:
python -m pip install -r requirements.txt
python generate.py --verify-only   # does not overwrite model files
python generate.py                 # regenerate STEP + manifest
```

The generator re-imports every STEP file, checks its positive-volume valid
solids and Z grounding, and checks dimensions/count/volume against analytic
expectations. The manifest records measurements and SHA-256 hashes. The STEP
header timestamp may differ on regeneration; compare geometry rather than
requiring identical hashes across builds.

## Validation status

All 16 STEP exports were generated and successfully re-imported with CadQuery /
Open Cascade, then checked against independently specified geometric dimensions,
solid count and analytic volume. No physical prints were performed. Bambu Studio,
OrcaSlicer and other supported slicers were not available in the execution
environment, so slicer output and G-Code Modifier regression behavior still
require the next test phase.
