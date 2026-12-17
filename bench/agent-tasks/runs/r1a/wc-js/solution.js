'use strict';

const fs = require('fs');

function count(buf) {
  let lines = 0;
  let words = 0;
  let inWord = false;
  for (const b of buf) {
    if (b === 10) lines++;
    if (b === 32 || b === 9 || b === 10) {
      inWord = false;
    } else if (!inWord) {
      inWord = true;
      words++;
    }
  }
  return `${lines} ${words} ${buf.length}`;
}

try {
  const buf = fs.readFileSync(process.argv[2]);
  process.stdout.write(count(buf) + '\n');
  process.exitCode = 0;
} catch (err) {
  process.stderr.write(`error: cannot read file\n`);
  process.exitCode = 1;
}
