// Draws the print as lit strands: one shared tube shape, instanced once per extrusion move.
import { packLayerBeads, buildStrandShape, layerStepFor, BEAD_FLOATS } from './beads.js';

export class RealisticRenderer {
  static VS = `#version 300 es
    uniform mat4 u_mvp;
    uniform vec3 u_colors[32];
    in vec3 a_corner;   // t along the segment, cos, sin
    in vec4 a_segment;  // x1, y1, x2, y2
    in vec4 a_size;     // zTop, width, height, filament slot
    out vec3 v_color;
    out vec3 v_normal;
    out vec3 v_worldPos;
    void main() {
      vec2 dir = normalize(a_segment.zw - a_segment.xy);
      vec3 side = vec3(-dir.y, dir.x, 0.0);
      float width = a_size.y, height = a_size.z;
      vec3 pos = vec3(mix(a_segment.xy, a_segment.zw, a_corner.x), a_size.x - height * 0.5);
      // Ends overlap by a quarter width to hide notches at corners
      pos.xy += dir * (a_corner.x * 2.0 - 1.0) * width * 0.25;
      pos += side * a_corner.y * width * 0.5;
      pos.z += a_corner.z * height * 0.5;
      v_normal = normalize(side * a_corner.y / width + vec3(0.0, 0.0, a_corner.z / height));
      v_color = u_colors[int(a_size.w)];
      v_worldPos = pos;
      gl_Position = u_mvp * vec4(pos, 1.0);
    }
  `;

  static FS = `#version 300 es
    precision mediump float;
    uniform vec4 u_clipPlane;
    uniform vec3 u_lightDir;
    in vec3 v_color;
    in vec3 v_normal;
    in vec3 v_worldPos;
    out vec4 fragColor;
    void main() {
      if (dot(u_clipPlane.xyz, u_clipPlane.xyz) > 0.0 &&
          dot(u_clipPlane.xyz, v_worldPos) + u_clipPlane.w > 0.0) discard;
      float light = 0.35 + 0.65 * max(dot(normalize(v_normal), u_lightDir), 0.0);
      // A floor on the albedo keeps the shape of black filament visible
      fragColor = vec4(max(v_color, vec3(0.06)) * light, 1.0);
    }
  `;

  // `lightAbove`: bead count past which a moving view draws half strands to stay responsive
  constructor(gl, { maxBeads = 3_000_000, lightAbove = 300_000 } = {}) {
    this.gl = gl;
    this.maxBeads = maxBeads;
    this.lightAbove = lightAbove;
    this.layers = new Map(); // layer number -> { vbo, vaoFull, vaoLight, count, prefix }
    this._extrusions = new Map(); // layer number -> extrusion move count
    this._initProgram();
    // The light shape is the top two faces of a diamond: a quarter of the full strand's triangles
    this.shapes = { full: this._createShape(8), light: this._createShape(4, 2) };
  }

  _initProgram() {
    const gl = this.gl;
    const compile = (source, type) => {
      const shader = gl.createShader(type);
      gl.shaderSource(shader, source);
      gl.compileShader(shader);
      if (!gl.getShaderParameter(shader, gl.COMPILE_STATUS)) {
        throw new Error('Realistic view shader: ' + gl.getShaderInfoLog(shader));
      }
      return shader;
    };
    const prog = gl.createProgram();
    gl.attachShader(prog, compile(RealisticRenderer.VS, gl.VERTEX_SHADER));
    gl.attachShader(prog, compile(RealisticRenderer.FS, gl.FRAGMENT_SHADER));
    gl.linkProgram(prog);
    if (!gl.getProgramParameter(prog, gl.LINK_STATUS)) {
      throw new Error('Realistic view program: ' + gl.getProgramInfoLog(prog));
    }
    this.prog = prog;
    this.uniforms = Object.fromEntries(['u_mvp', 'u_colors', 'u_lightDir', 'u_clipPlane']
      .map(n => [n, gl.getUniformLocation(prog, n)]));
    this.attribs = Object.fromEntries(['a_corner', 'a_segment', 'a_size']
      .map(n => [n, gl.getAttribLocation(prog, n)]));
  }

  _createShape(sides, faces = sides) {
    const gl = this.gl;
    const vbo = gl.createBuffer();
    gl.bindBuffer(gl.ARRAY_BUFFER, vbo);
    gl.bufferData(gl.ARRAY_BUFFER, buildStrandShape(sides), gl.STATIC_DRAW);
    return { vbo, vertices: faces * 6 };
  }

  _createVao(shape, instanceVbo) {
    const gl = this.gl;
    const { a_corner, a_segment, a_size } = this.attribs;
    const vao = gl.createVertexArray();
    gl.bindVertexArray(vao);
    gl.bindBuffer(gl.ARRAY_BUFFER, shape.vbo);
    gl.enableVertexAttribArray(a_corner);
    gl.vertexAttribPointer(a_corner, 3, gl.FLOAT, false, 0, 0);
    gl.bindBuffer(gl.ARRAY_BUFFER, instanceVbo);
    [a_segment, a_size].forEach((location, i) => {
      gl.enableVertexAttribArray(location);
      gl.vertexAttribPointer(location, 4, gl.FLOAT, false, BEAD_FLOATS * 4, i * 16);
      gl.vertexAttribDivisor(location, 1);
    });
    gl.bindVertexArray(null);
    return vao;
  }

  _extrusionCount(parser, number) {
    let count = this._extrusions.get(number);
    if (count === undefined) {
      count = 0;
      for (const move of parser.layerMoves[number] || []) if (move.extrude) count++;
      this._extrusions.set(number, count);
    }
    return count;
  }

  // Builds missing layers up to `topLayer` until the time budget is spent (at least one).
  build(parser, topLayer, isVisible, budgetMs = 30) {
    const wanted = [];
    let beads = 0;
    parser.layers.forEach((layer, index) => {
      if (layer.number > topLayer) return;
      wanted.push(index);
      beads += this._extrusionCount(parser, layer.number);
    });
    const total = wanted.length;
    if (beads > this.maxBeads) return { done: false, built: 0, total, tooLarge: true };

    const start = performance.now();
    let built = 0, added = 0;
    for (const index of wanted) {
      const layer = parser.layers[index];
      if (!this.layers.has(layer.number)) {
        if (added > 0 && performance.now() - start >= budgetMs) continue;
        this._buildLayer(parser, index, isVisible);
        added++;
      }
      built++;
    }
    return { done: built === total, built, total, tooLarge: false };
  }

  _buildLayer(parser, index, isVisible) {
    const gl = this.gl;
    const layer = parser.layers[index];
    const { data, count, prefix } = packLayerBeads(parser.layerMoves[layer.number] || [], {
      parser, isVisible, zTop: layer.zHeight || 0, layerStep: layerStepFor(parser.layers, index),
    });
    const entry = { vbo: null, vaoFull: null, vaoLight: null, count, prefix };
    if (count > 0) {
      entry.vbo = gl.createBuffer();
      gl.bindBuffer(gl.ARRAY_BUFFER, entry.vbo);
      gl.bufferData(gl.ARRAY_BUFFER, data, gl.STATIC_DRAW);
      entry.vaoFull = this._createVao(this.shapes.full, entry.vbo);
      entry.vaoLight = this._createVao(this.shapes.light, entry.vbo);
    }
    this.layers.set(layer.number, entry);
  }

  draw({ mvp, colors, lightDir, clipPlane, topLayer, currentLayer, moveLimit, light }) {
    const gl = this.gl;
    const { u_mvp, u_colors, u_lightDir, u_clipPlane } = this.uniforms;
    gl.useProgram(this.prog);
    gl.uniformMatrix4fv(u_mvp, false, mvp);
    gl.uniform3fv(u_colors, colors);
    gl.uniform3fv(u_lightDir, lightDir);
    gl.uniform4fv(u_clipPlane, clipPlane || [0, 0, 0, 0]);
    let beads = 0;
    for (const [number, entry] of this.layers) if (number <= topLayer) beads += entry.count;
    const simplify = light && beads > this.lightAbove;
    const shape = simplify ? this.shapes.light : this.shapes.full;
    for (const [number, entry] of this.layers) {
      if (number > topLayer) continue;
      let count = entry.count;
      if (number === currentLayer && moveLimit !== null) {
        count = entry.prefix[Math.max(0, Math.min(moveLimit + 1, entry.prefix.length - 1))];
      }
      if (count === 0) continue;
      gl.bindVertexArray(simplify ? entry.vaoLight : entry.vaoFull);
      gl.drawArraysInstanced(gl.TRIANGLES, 0, shape.vertices, count);
    }
    gl.bindVertexArray(null);
  }

  clear() {
    const gl = this.gl;
    for (const entry of this.layers.values()) {
      if (!entry.vbo) continue;
      gl.deleteVertexArray(entry.vaoFull);
      gl.deleteVertexArray(entry.vaoLight);
      gl.deleteBuffer(entry.vbo);
    }
    this.layers.clear();
    this._extrusions.clear();
  }
}
