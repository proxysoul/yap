const fs = require('fs');

const file = process.argv[2];
const text = file ? fs.readFileSync(file, 'utf8') : '';

let total = 0;
let bestName = null;
let bestScore = -Infinity;

for (const raw of text.split('\n')) {
  const line = raw.replace(/\r$/, '');
  if (line.trim() === '') continue;
  const idx = line.lastIndexOf(',');
  if (idx < 0) continue;
  const name = line.slice(0, idx).trim();
  const score = Number(line.slice(idx + 1).trim());
  if (Number.isNaN(score)) continue;
  total += score;
  if (score > bestScore) {
    bestScore = score;
    bestName = name;
  }
}

process.stdout.write(`total ${total}\n`);
process.stdout.write(`best ${bestName === null ? 'none' : bestName}\n`);
process.exit(0);
