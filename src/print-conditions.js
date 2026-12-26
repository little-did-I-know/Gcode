// Temperatures and part-cooling fan in effect over a print, as change events by line.

export function scanConditions(lines) {
  const events = [];
  let state = { nozzle: null, bed: null, chamber: null, fan: 0 };
  for (let i = 0; i < lines.length; i++) {
    if (lines[i].charCodeAt(0) !== 77) continue; // 'M'
    const change = readCondition(lines[i]);
    if (!change || state[change[0]] === change[1]) continue;
    state = { ...state, [change[0]]: change[1] };
    events.push({ ...state, lineIndex: i });
  }
  return events;
}

function readCondition(line) {
  const command = line.split(';')[0].trim().toUpperCase();
  const code = command.match(/^M(104|109|140|190|141|191|106|107)\b/)?.[1];
  if (!code) return null;
  const param = letter => {
    const m = command.match(new RegExp('\\s' + letter + '\\s*([\\d.]+)'));
    return m ? Number(m[1]) : null;
  };
  if (code === '106' || code === '107') {
    const port = param('P');
    if (port !== null && port !== 1) return null; // aux and chamber fans
    if (code === '107') return ['fan', 0];
    return ['fan', Math.min(1, (param('S') ?? 255) / 255)];
  }
  // Bambu's M109 also takes R (wait while cooling)
  const value = param('S') ?? param('R');
  if (value === null) return null;
  if (code === '104' || code === '109') return value > 0 ? ['nozzle', value] : null;
  if (code === '140' || code === '190') return ['bed', value];
  return ['chamber', value > 0 ? value : null]; // S0 is heater off, not a 0 °C chamber
}

export function conditionsAt(events, lineIndex) {
  let lo = 0, hi = events.length;
  while (lo < hi) {
    const mid = (lo + hi) >> 1;
    if (events[mid].lineIndex <= lineIndex) lo = mid + 1; else hi = mid;
  }
  if (lo === 0) return { nozzle: null, bed: null, chamber: null, fan: 0 };
  const { nozzle, bed, chamber, fan } = events[lo - 1];
  return { nozzle, bed, chamber, fan };
}
