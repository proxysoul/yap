'use strict';
const fs = require('fs');

const file = process.argv[2];
const text = fs.readFileSync(file, 'utf8');

const rows = [];
for (const raw of text.split('\n')) {
  const line = raw.replace(/\r$/, '').trim();
  if (line === '') continue;
  const comma = line.lastIndexOf(',');
  if (comma < 0) continue;
  const name = line.slice(0, comma).trim();
  const score = line.slice(comma + 1).trim();
  const m = score.match(/^(\d*)\.?(\d*)$/);
  if (!m || (m[1] === '' && m[2] === '')) continue;
  rows.push({ name, intPart: m[1] || '0', frac: m[2] || '' });
}

// Exact decimal arithmetic: scale every score to the same number of decimal places.
let D = 0;
for (const r of rows) D = Math.max(D, r.frac.length);

let total = 0n;
let bestName = null;
let bestVal = -1n;
for (const r of rows) {
  const v = BigInt(r.intPart + r.frac.padEnd(D, '0'));
  total += v;
  if (bestName === null || v > bestVal) {
    bestVal = v;
    bestName = r.name;
  }
}

function formatScaled(v) {
  if (D === 0) return v.toString();
  const s = v.toString().padStart(D + 1, '0');
  const intPart = s.slice(0, s.length - D);
  const frac = s.slice(s.length - D).replace(/0+$/, '');
  return frac ? intPart + '.' + frac : intPart;
}

const out = [];
out.push('total ' + formatScaled(total));
out.push('best ' + (bestName === null ? 'none' : bestName));
process.stdout.write(out.join('\n') + '\n');
process.exitCode = 0;
