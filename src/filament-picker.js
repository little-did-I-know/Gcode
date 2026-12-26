// Per-slot filament colour picker shown over the Realistic view.
import { FILAMENT_CATALOG } from './filament-colors.js';
import { resolveFilamentColor } from './beads.js';

// Filament slots the print actually uses; slot 0 covers anything printed before the first change.
export function usedSlots(parser) {
  const events = parser.strandEvents;
  const slots = new Set(events.map(e => e.tool));
  const first = events.length ? events[0].lineIndex : Infinity;
  const printsBeforeFirst = events.length === 0 ||
    Object.values(parser.layerMoves).some(moves => moves.some(m => m.extrude && m.lineIndex < first));
  if (printsBeforeFirst) slots.add(0);
  return [...slots].sort((a, b) => a - b);
}

export function searchCatalog(query, limit = 20) {
  const words = query.toLowerCase().split(/\s+/).filter(Boolean);
  if (words.length === 0) return [];
  return FILAMENT_CATALOG
    .filter(([material, name]) => {
      const text = `${material} ${name}`.toLowerCase();
      return words.every(w => text.includes(w));
    })
    .slice(0, limit);
}

export const FilamentPicker = {
  _panel: null,
  _signature: '',
  _slotCache: new WeakMap(), // strandEvents array -> slots

  hide() {
    if (this._panel) this._panel.style.display = 'none';
  },

  // Cheap to call every frame: the DOM is only rebuilt when slots or colours change.
  render(container, parser, overrides, onChange) {
    let slots = this._slotCache.get(parser.strandEvents);
    if (!slots) {
      slots = usedSlots(parser);
      this._slotCache.set(parser.strandEvents, slots);
    }
    if (!this._panel) {
      this._panel = document.createElement('div');
      this._panel.className = 'filament-picker';
      container.appendChild(this._panel);
    }
    this._panel.style.display = '';
    const colours = slots.map(s => resolveFilamentColor(s, overrides, parser.filamentColours));
    const signature = slots.join() + '|' + colours.join();
    // The handlers hold `overrides`, which is a new object for every loaded file
    if (signature === this._signature && overrides === this._overrides) return;
    this._signature = signature;
    this._overrides = overrides;

    const title = this._element('div', 'filament-title', 'Filament colors');
    this._panel.replaceChildren(title, ...slots.map((slot, i) => this._row(slot, colours[i], overrides, onChange)));
  },

  _element(tag, className, text) {
    const el = document.createElement(tag);
    el.className = className;
    if (text) el.textContent = text;
    return el;
  },

  _row(slot, colour, overrides, onChange) {
    const row = this._element('div', 'filament-row');
    const head = this._element('div', 'filament-head');

    const input = this._element('input', 'filament-swatch');
    input.type = 'color';
    input.value = colour.toLowerCase();
    input.title = 'Pick any color';
    input.onchange = () => { overrides[slot] = input.value; onChange(); };

    const search = this._element('input', 'filament-search');
    search.type = 'text';
    search.placeholder = 'Search Bambu colors';
    const results = this._element('div', 'filament-results');
    search.oninput = () => {
      results.replaceChildren(...searchCatalog(search.value).map(([material, name, hex]) => {
        const item = this._element('button', 'filament-result');
        const dot = this._element('span', 'filament-dot');
        dot.style.background = hex;
        item.append(dot, `${material} ${name}`);
        item.onclick = () => { overrides[slot] = hex; onChange(); };
        return item;
      }));
    };

    head.append(input, this._element('span', 'filament-slot', `Filament ${slot + 1}`), search);
    row.append(head, results);

    if (overrides[slot]) {
      const reset = this._element('button', 'filament-reset', 'Reset to file color');
      reset.onclick = () => { delete overrides[slot]; onChange(); };
      row.append(reset);
    }
    return row;
  },
};
