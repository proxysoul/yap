'use strict';
const fs = require('fs');

const file = process.argv[2];
const text = fs.readFileSync(file, 'utf8');

const entries = [];
let maxDec = 0;
for (const raw of text.split('\n')) {
  const line = raw.replace(/\r$/, '');
  if (line.trim() === '') continue;
  const comma = line.lastIndexOf(',');
  const name = line.slice(0, comma).trim();
  const score = line.slice(comma + 1).trim();
  const m = /^(\d+)(?:\.(\d+))?$/.exec(score);
  if (!m) continue;
  const frac = m[2] || '';
  if (frac.length > maxDec) maxDec = frac.length;
  entries.push({ name, int: m[1], frac });
}

let total = 0n;
let best = null;
let bestName = 'none';
for (const e of entries) {
  const value = BigInt(e.int + e.frac.padEnd(maxDec, '0'));
  total += value;
  if (best === null || value > best) {
    best = value;
    bestName = e.name;
  }
}

function format(v) {
  if (maxDec === 0) return v.toString();
  const s = v.toString().padStart(maxDec + 1, '0');
  return s.slice(0, -maxDec) + '.' + s.slice(-maxDec);
}

process.stdout.write(`total ${format(total)}\nbest ${bestName}\n`);
process.exit(0);
