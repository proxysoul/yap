'use strict';

const fs = require('fs');

function main() {
  const file = process.argv[2];
  const text = fs.readFileSync(file, 'utf8');

  let total = 0;
  let bestName = null;
  let bestScore = -Infinity;

  for (const raw of text.split(/\r?\n/)) {
    const line = raw.trim();
    if (line === '') continue;

    const comma = line.indexOf(',');
    const name = line.slice(0, comma);
    const score = Number(line.slice(comma + 1));

    total += score;
    if (score > bestScore) {
      bestScore = score;
      bestName = name;
    }
  }

  const best = bestName === null ? 'none' : bestName;
  process.stdout.write(`total ${total}\nbest ${best}\n`);
  process.exit(0);
}

main();
