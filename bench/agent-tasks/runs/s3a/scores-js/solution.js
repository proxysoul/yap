'use strict';
const fs = require('fs');

const text = fs.readFileSync(process.argv[2], 'utf8');
const rows = [];
let maxDec = 0;

for (const raw of text.split('\n')) {
  const line = raw.replace(/\r$/, '');
  if (line.trim() === '') continue;
  const idx = line.lastIndexOf(',');
  if (idx < 0) continue;
  const name = line.slice(0, idx).trim();
  const s = line.slice(idx + 1).trim();
  const dot = s.indexOf('.');
  const dec = dot < 0 ? 0 : s.length - dot - 1;
  if (dec > maxDec) maxDec = dec;
  rows.push({ name, s });
}

// Exact scaled-integer arithmetic (no floating-point drift).
const scale = 10n ** BigInt(maxDec);
const toScaled = (s) => {
  const [ip, fp = ''] = s.split('.');
  const frac = (fp + '0'.repeat(maxDec)).slice(0, maxDec);
  return BigInt(ip || '0') * scale + BigInt(frac || '0');
};

let total = 0n;
let best = null;
let bestName = null;
for (const { name, s } of rows) {
  const v = toScaled(s);
  total += v;
  if (best === null || v > best) {
    best = v;
    bestName = name;
  }
}

const fmt = (v) => {
  if (maxDec === 0) return v.toString();
  const ip = v / scale;
  const fp = (v % scale).toString().padStart(maxDec, '0');
  return `${ip}.${fp}`;
};

process.stdout.write(`total ${fmt(total)}\n`);
process.stdout.write(`best ${bestName === null ? 'none' : bestName}\n`);
process.exitCode = 0;
