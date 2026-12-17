'use strict';
const fs = require('fs');

try {
  if (process.argv.length < 3) {
    throw new Error('usage: node solution.js FILE');
  }
  const buf = fs.readFileSync(process.argv[2]);
  let lines = 0;
  let words = 0;
  let inWord = false;
  for (const b of buf) {
    if (b === 0x0a) lines++;
    if (b === 0x20 || b === 0x09 || b === 0x0a) {
      inWord = false;
    } else if (!inWord) {
      inWord = true;
      words++;
    }
  }
  process.stdout.write(`${lines} ${words} ${buf.length}\n`);
  process.exitCode = 0;
} catch (e) {
  process.stderr.write(`${e.message}\n`);
  process.exitCode = 1;
}
