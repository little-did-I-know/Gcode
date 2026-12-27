import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const SRC = path.join(__dirname, 'src');

// Dependency order — modules listed before their dependents
const FILES = [
  'firmware.js',
  'bgcode.js',
  'undo-stack.js',
  'insert-manager.js',
  'hole-detector.js',
  'e-repair.js',
  'parser.js',
  'tweaks.js',
  'modifier.js',
  'line-diff.js',
  'gcode-dictionary.js',
  'material-profiles.js',      // NEW - no deps
  'print-conditions.js',
  'print-profile.js',
  'thermal-model.js',
  'support-geometry.js',
  'outcome-physics.js',
  'motion-analyzer.js',
  'analysis-manager.js',        // NEW - no deps
  'structural-analyzer.js',     // NEW - depends on material-profiles
  'thermal-analyzer.js',        // NEW - depends on material-profiles
  'retraction-analyzer.js',
  'flow-analyzer.js',
  'outcome-engine.js',
  'outcome-ui.js',
  'outcome-compare.js',
  'fan-profile.js',
  'diagnostics.js',
  'insights.js',
  'stats-overlay.js',
  'measure.js',
  'arrows.js',
  'comparison.js',
  'context-menu.js',
  'pa-tuner.js',
  'toolhead-hud.js',
  'filament-colors.js',
  'beads.js',
  'filament-picker.js',
  'realistic.js',
  'viewer3d.js',
  'review.js',
  'tooltips.js',
  'command-palette.js',
  'onboarding.js',
  'ui.js',
  'app.js',
];

let html = fs.readFileSync(path.join(SRC, 'index.html'), 'utf8');

let js = '';
for (const file of FILES) {
  let code = fs.readFileSync(path.join(SRC, file), 'utf8');
  // Strip ES module syntax: remove import lines, strip export keyword from declarations
  code = code.replace(/^import\s.+$/gm, '');
  code = code.replace(/^export\s+default\s+/gm, '');
  code = code.replace(/^export\s+(?=(async\s+function|class|function|const|let|var)\s)/gm, '');
  code = code.replace(/^export\s*\{[^}]*\}\s*;?\s*$/gm, '');
  js += code + '\n';
}

// A function, so that $ sequences in the code are not treated as replacement patterns
html = html.replace('<!-- SCRIPTS -->', () => '<script>\n' + js + '</script>');
fs.writeFileSync(path.join(__dirname, 'gcode-modifier.html'), html);
console.log('Built gcode-modifier.html');
