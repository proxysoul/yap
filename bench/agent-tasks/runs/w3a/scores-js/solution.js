const fs = require('fs');

const file = process.argv[2];
const text = fs.readFileSync(file, 'utf8');

let total = 0;
let best = null;
let bestScore = -Infinity;

for (const raw of text.split('\n')) {
  const line = raw.trim();
  if (line === '') continue;
  const idx = line.indexOf(',');
  const name = line.slice(0, idx).trim();
  const score = Number(line.slice(idx + 1).trim());
  total += score;
  if (score > bestScore) {
    bestScore = score;
    best = name;
  }
}

if (best === null) {
  console.log('total 0');
  console.log('best none');
} else {
  console.log(`total ${total}`);
  console.log(`best ${best}`);
}
process.exitCode = 0;
