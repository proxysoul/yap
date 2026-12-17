'use strict';
const fs = require('fs');

const file = process.argv[2];
if (!file) {
  process.stderr.write('usage: node solution.js FILE\n');
  process.exit(1);
}

const text = fs.readFileSync(file, 'utf8');
const rows = [];
for (const raw of text.split('\n')) {
  const line = raw.replace(/\r$/, '');
  if (line.trim() === '') continue;
  const idx = line.indexOf(',');
  const name = line.slice(0, idx).trim();
  const score = line.slice(idx + 1).trim();
  const m = /^(\d*)(?:\.(\d*))?$/.exec(score);
  if (!m || (m[1] === '' && (m[2] || '') === '')) continue;
  rows.push({ name, intPart: m[1] || '0', frac: m[2] || '' });
}

// Exact decimal arithmetic: scale every score to the same number of decimals.
let scale = 0;
for (const r of rows) scale = Math.max(scale, r.frac.length);
for (const r of rows) {
  r.value = BigInt(r.intPart + r.frac.padEnd(scale, '0'));
}

let total = 0n;
let best = null;
for (const r of rows) {
  total += r.value;
  if (best === null || r.value > best.value) best = r;
}

function formatDecimal(v) {
  if (scale === 0) return v.toString();
  const s = v.toString().padStart(scale + 1, '0');
  const ip = s.slice(0, s.length - scale);
  const fp = s.slice(s.length - scale).replace(/0+$/, '');
  return fp === '' ? ip : `${ip}.${fp}`;
}

const out = [];
out.push(`total ${formatDecimal(total)}`);
out.push(`best ${best ? best.name : 'none'}`);
process.stdout.write(out.join('\n') + '\n');
process.exit(0);
