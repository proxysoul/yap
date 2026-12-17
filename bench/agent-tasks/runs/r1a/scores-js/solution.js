const fs = require('fs');

const file = process.argv[2];
const text = fs.readFileSync(file, 'utf8');

const entries = [];
for (const raw of text.split('\n')) {
  const line = raw.trim();
  if (!line) continue;
  const idx = line.indexOf(',');
  const name = line.slice(0, idx).trim();
  const s = line.slice(idx + 1).trim();
  const m = /^(\d+)(?:\.(\d+))?$/.exec(s);
  entries.push({ name, int: m ? m[1] : '0', frac: m && m[2] ? m[2] : '' });
}

let maxFrac = 0;
for (const e of entries) maxFrac = Math.max(maxFrac, e.frac.length);

let total = 0n;
let bestName = null;
let bestVal = -1n;
for (const e of entries) {
  const v = BigInt(e.int + e.frac.padEnd(maxFrac, '0'));
  total += v;
  if (v > bestVal) {
    bestVal = v;
    bestName = e.name;
  }
}

function fmt(scaled) {
  if (maxFrac === 0) return scaled.toString();
  const s = scaled.toString().padStart(maxFrac + 1, '0');
  const intPart = s.slice(0, s.length - maxFrac);
  const frac = s.slice(s.length - maxFrac).replace(/0+$/, '');
  return frac ? `${intPart}.${frac}` : intPart;
}

process.stdout.write(`total ${fmt(total)}\n`);
process.stdout.write(`best ${bestName === null ? 'none' : bestName}\n`);
process.exitCode = 0;
