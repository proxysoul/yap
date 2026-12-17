const fs = require('fs');

const text = fs.readFileSync(process.argv[2], 'utf8');
let total = 0;
let best = null;
let bestScore = -Infinity;

for (const raw of text.split('\n')) {
  const line = raw.trim();
  if (line === '') continue;
  const comma = line.indexOf(',');
  const name = line.slice(0, comma);
  const score = Number(line.slice(comma + 1));
  total += score;
  if (score > bestScore) {
    bestScore = score;
    best = name;
  }
}

console.log(`total ${total}`);
console.log(`best ${best === null ? 'none' : best}`);
process.exitCode = 0;
