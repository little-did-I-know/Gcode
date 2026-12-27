# G-Code Modifier

A browser-based G-code editor and print analyzer for 3D printing. Inspect layers in 3D, simulate prints, detect potential failures before they happen, and modify G-code — all without installing anything.

**[Try it live](https://little-did-i-know.github.io/Gcode/gcode-modifier.html)** — no download required.

![A two-color cube in the realistic view](screenshots/29-realistic-hero.png)

## Realistic View

See the print as solid, lit strands in your filament colors before you print it, with a picker for Bambu filament colors (color data from [BambuStudio](https://github.com/bambulab/BambuStudio)).

| | |
|---|---|
| ![Two-color cube](screenshots/30-part-two-color.png) Two-color cube | ![Threaded screw](screenshots/31-part-screw.png) Threaded screw |
| ![MultiBoard plate](screenshots/32-part-multiboard.png) MultiBoard plate | ![Arch](screenshots/33-part-arch.png) Arch |

It works in the light theme too:

![The two-color cube in the light theme](screenshots/34-realistic-hero-light.png)

| | | | |
|---|---|---|---|
| ![Two-color cube, light theme](screenshots/30-part-two-color-light.png) | ![Threaded screw, light theme](screenshots/31-part-screw-light.png) | ![MultiBoard plate, light theme](screenshots/32-part-multiboard-light.png) | ![Arch, light theme](screenshots/33-part-arch-light.png) |

## Tweaks

Change the **nozzle temperature** or **part fan speed** over a range of layers without slicing again. The export review shows the Will It Print result before and after. [How to use tweaks](../../wiki/Tweaks).

![A tweak holds your value on a range of layers, then puts the file's value back](screenshots/37-tweak-diagram.png)

## Features

| | |
|---|---|
| ![3D Visualization](screenshots/03-visual-view.png) **3D Visualization** — WebGL layer viewer with motion-type coloring, travel moves, and interactive camera | ![Print Analysis](screenshots/22-analysis-overlay.png) **Print Analysis** — A will-it-print check plus thermal, structural, motion, retraction and flow checks, with 21 heatmap overlay modes |
| ![Warp Prediction](screenshots/23-warp-view.png) **Warp View** — 3D picture of where heat stress concentrates, with an adjustable deformation scale | ![Hole Detection](screenshots/10-hole-detection.png) **Hole Detection** — Scan all layers to find holes, calculate insert depths, and auto-add pauses |
| ![Simulation](screenshots/16-playback.gif) **Print Simulation** — Move-by-move playback with speed control and automatic pause detection | ![Edit Mode](screenshots/21-edit-mode.gif) **Edit Mode** — Select, edit, or delete individual G-code moves directly in 3D with live preview |
| ![Modifications](screenshots/05-visual-with-mod.png) **Layer Modifications** — Pauses, filament changes, Z-offsets, eject sequences, recovery, and custom G-code | ![Reference](screenshots/12-reference-tab.png) **G-code Reference** — 40+ commands with firmware-specific notes and click-to-insert |
| ![Realistic View](screenshots/24-realistic.gif) **Realistic View** — The print drawn as solid, lit strands in your filament colors | ![Will It Print](screenshots/25-will-it-print.png) **Will It Print** — Bridges, overhangs, layer bonding and lifting, reported in real units |
| ![Export Review](screenshots/26-export-review.png) **Export Review** — Compare before and after, line by line and in 3D, before saving | ![Vortek Toolhead](screenshots/27-vortek-hud.png) **Vortek Support** — Detects H2C toolhead changes and shows the active nozzle and filament |
| ![Fan Control](screenshots/28-fan-control.png) **Fan Control** — Set fan rules by layer range and preview the fan curve before applying | ![Light Theme](screenshots/08-light-theme.png) **Light and Dark Themes** — Switch at any time |

**Will it print:** the Analysis tab simulates cooling, bridges, overhangs, layer bonding and lifting from your file's temperatures, fan and speeds, and reports them in °C, mm, degrees and kPa. The results are estimates: several inputs are assumptions, not published values. Open **Advanced** to enter your own measurements (a test bridge, a part that lifted), which correct the estimates for your printer. Files that print objects one at a time from Cura can't be checked. On multi-material files, the Advanced menu shows only the selected material's defaults. No result has been compared with a real print yet. [How the method works and what it assumes](../../wiki/Analysis-Method).

## Getting Started

1. Open the **[live version](https://little-did-i-know.github.io/Gcode/gcode-modifier.html)** or open `gcode-modifier.html` locally (WebGL2 required)
2. Select your firmware from the dropdown (Bambu Lab, Klipper, Marlin, RepRapFirmware)
3. Drop a `.gcode` / `.gco` / `.g` file onto the page
4. Browse layers, run analysis, add modifications, and export

## Slicer Compatibility

| Slicer | Status |
|---|---|
| Cura, Bambu Studio, PrusaSlicer, OrcaSlicer, SuperSlicer, Simplify3D, ideaMaker | Fully supported |

> PrusaSlicer exports binary G-code by default. Uncheck the binary option in preferences to export plain `.gcode`.

> 🔵 **Note:** Colored marks in this documentation always have a word next to them: 🔵 Note, 🟢 Tip, 🟠 Check this, 🔴 Warning.

## For Developers

Source lives in `src/` as ES modules. A zero-dependency build script inlines everything into a single `gcode-modifier.html`.

```bash
node build.js            # build
node --test              # run tests
```

Edit files in `src/`, not `gcode-modifier.html` directly. Run both commands before committing.

The [printer test](companion/README.md) for the live companion is in `companion/`.

### Making a release

1. Merge your work into `main`.
2. Push a version tag, for example `git tag v1.0.0` and then `git push origin v1.0.0`.
3. GitHub builds a **draft** release with `gcode-modifier.html` attached.
4. Check the draft, then publish it.

## Documentation

- **[User Guide](../../wiki)** — detailed feature documentation, keyboard shortcuts, firmware profiles
- **[Analysis Method](../../wiki/Analysis-Method)** — decisions, assumptions and how to change them
- **[Analysis Theory](../../wiki/Analysis-Theory)** — formulas and thresholds
- **[DISCLAIMER.md](DISCLAIMER.md)** — safety notice and liability

## License

[MIT](LICENSE) — see [DISCLAIMER.md](DISCLAIMER.md) for safety and liability terms.
