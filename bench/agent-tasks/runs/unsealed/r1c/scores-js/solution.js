const fs = require('fs');

const file = process.argv[2];
const text = fs.readFileSync(file, 'utf8');

let total = 0;
let bestName = null;
let bestScore = -Infinity;

for (const raw of text.split('\n')) {
  const line = raw.replace(/\r$/, '');
  if (line === '') continue;
  const comma = line.indexOf(',');
  const name = line.slice(0, comma);
  const score = Number(line.slice(comma + 1).trim());
  total += score;
  if (score > bestScore) {
    bestScore = score;
    bestName = name;
  }
}

console.log(`total ${total}`);
console.log(`best ${bestName === null ? 'none' : bestName}`);
process.exitCode = 0;
