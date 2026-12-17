const fs = require('fs');

const data = fs.readFileSync(process.argv[2], 'utf8');

let total = 0;
let bestName = null;
let bestScore = -Infinity;

for (const raw of data.split('\n')) {
  const line = raw.trim();
  if (line === '') continue;
  const comma = line.indexOf(',');
  const name = line.slice(0, comma).trim();
  const score = Number(line.slice(comma + 1).trim());
  total += score;
  if (score > bestScore) {
    bestScore = score;
    bestName = name;
  }
}

process.stdout.write(`total ${total}\n`);
process.stdout.write(`best ${bestName === null ? 'none' : bestName}\n`);
process.exitCode = 0;
