// What a set of changes does to the Will It Print result, in words.
const countsText = ({ change, watch }) => `${change} to change, ${watch} to watch`;

export function compareOutcomes(before, after) {
  const unchecked = [before, after].find(side => !side.summary.analyzed);
  if (unchecked) {
    const reason = unchecked.summary.reason ? ` ${unchecked.summary.reason}` : '';
    return { text: `Will It Print: could not check this file.${reason}`, detail: '' };
  }
  const titles = side => side.findings.map(f => f.title);
  const added = titles(after).filter(t => !titles(before).includes(t));
  const gone = titles(before).filter(t => !titles(after).includes(t));
  const detail = [...added.map(t => `New: ${t}`), ...gone.map(t => `Gone: ${t}`)].join('\n');
  const was = countsText(before.summary.counts);
  const now = countsText(after.summary.counts);
  const text = !detail && was === now
    ? `Will It Print: no difference (${now})`
    : `Will It Print: before ${was} → after ${now}`;
  return { text, detail };
}
