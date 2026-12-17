const fs = require('fs');

const file = process.argv[2];
const text = fs.readFileSync(file, 'utf8');

let total = 0;
let bestName = null;
let bestScore = -Infinity;

for (const raw of text.split('\n')) {
  const line = raw.replace(/\r$/, '');
  if (line === '') continue;
  const idx = line.lastIndexOf(',');
  if (idx < 0) continue;
  const name = line.slice(0, idx);
  const score = Number(line.slice(idx + 1));
  total += score;
  if (score > bestScore) {
    bestScore = score;
    bestName = name;
  }
}

process.stdout.write(`total ${total}\n`);
process.stdout.write(`best ${bestName === null ? 'none' : bestName}\n`);
process.exitCode = 0;
