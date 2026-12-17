'use strict';
const fs = require('fs');

const file = process.argv[2];
if (!file) {
  process.stderr.write('usage: node solution.js FILE\n');
  process.exit(1);
}

const text = fs.readFileSync(file, 'utf8');
const rows = [];
let scale = 0;

for (const raw of text.split('\n')) {
  const line = raw.replace(/\r$/, '');
  if (line === '') continue;
  const comma = line.indexOf(',');
  if (comma < 0) continue;
  const name = line.slice(0, comma);
  const score = line.slice(comma + 1).trim();
  const m = /^(\d+)(?:\.(\d+))?$/.exec(score);
  if (!m) continue;
  const frac = m[2] || '';
  if (frac.length > scale) scale = frac.length;
  rows.push({ name, intPart: m[1], frac });
}

// Exact decimal arithmetic: scale every score to a common number of fractional digits.
const scaled = rows.map((r) => ({
  name: r.name,
  value: BigInt(r.intPart + r.frac.padEnd(scale, '0')),
}));

let total = 0n;
let best = null;
for (const r of scaled) {
  total += r.value;
  if (best === null || r.value > best.value) best = r;
}

function fmt(v) {
  if (scale === 0) return v.toString();
  const s = v.toString().padStart(scale + 1, '0');
  const intPart = s.slice(0, s.length - scale);
  const fracPart = s.slice(s.length - scale).replace(/0+$/, '');
  return fracPart === '' ? intPart : intPart + '.' + fracPart;
}

process.stdout.write('total ' + fmt(total) + '\n');
process.stdout.write('best ' + (best === null ? 'none' : best.name) + '\n');
process.exitCode = 0;
