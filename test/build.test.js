import { describe, it } from 'node:test';
import assert from 'node:assert';
import { execFileSync } from 'node:child_process';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';

describe('build', () => {
  it('pastes the source in exactly as written', () => {
    const root = path.join(os.tmpdir(), `gcode-build-${process.pid}`);
    fs.cpSync(new URL('../src', import.meta.url), path.join(root, 'src'), { recursive: true });
    for (const file of ['build.js', 'package.json']) fs.copyFileSync(new URL(`../${file}`, import.meta.url), path.join(root, file));
    try {
      // A pattern String.replace would otherwise expand in the pasted code
      const marker = 'const BUILD_MARKER = `(.+)$` + "$&" + "$\'";';
      fs.appendFileSync(path.join(root, 'src', 'app.js'), `\n${marker}\n`);
      execFileSync(process.execPath, ['build.js'], { cwd: root, stdio: 'ignore' });
      const html = fs.readFileSync(path.join(root, 'gcode-modifier.html'), 'utf8');
      assert.ok(html.includes(marker), 'the marker was altered');
      assert.strictEqual(html.split('<!DOCTYPE html>').length, 2, 'part of the page was pasted into itself');
    } finally {
      fs.rmSync(root, { recursive: true, force: true });
    }
  });
});
