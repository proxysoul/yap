'use strict';
const fs = require('fs');

const file = process.argv[2];
const text = fs.readFileSync(file, 'utf8');

const rows = [];
for (const raw of text.split(/\r?\n/)) {
  const line = raw.trim();
  if (line === '') continue;
  const idx = line.lastIndexOf(',');
  if (idx < 0) continue;
  rows.push({ name: line.slice(0, idx).trim(), score: line.slice(idx + 1).trim() });
}

// Use the largest number of fractional digits so sums stay exact (no float drift).
let d = 0;
for (const r of rows) {
  const dot = r.score.indexOf('.');
  if (dot >= 0) d = Math.max(d, r.score.length - dot - 1);
}
const scale = 10n ** BigInt(d);

let total = 0n;
let best = null;
let bestName = 'none';
for (const r of rows) {
  const dot = r.score.indexOf('.');
  const intPart = dot < 0 ? r.score : r.score.slice(0, dot);
  const frac = dot < 0 ? '' : r.score.slice(dot + 1);
  const v = BigInt(intPart || '0') * scale + BigInt(frac + '0'.repeat(d - frac.length) || '0');
  total += v;
  if (best === null || v > best) {
    best = v;
    bestName = r.name;
  }
}

const s = total.toString().padStart(d + 1, '0');
const whole = s.slice(0, s.length - d);
const fraction = s.slice(s.length - d).replace(/0+$/, '');
const totalStr = fraction ? whole + '.' + fraction : whole;

process.stdout.write(`total ${totalStr}\nbest ${bestName}\n`);
process.exitCode = 0;
