'use strict';

const fs = require('fs');

function main() {
  const file = process.argv[2];
  if (file === undefined) {
    process.stderr.write('usage: node solution.js FILE\n');
    return 1;
  }
  let buf;
  try {
    buf = fs.readFileSync(file);
  } catch (err) {
    process.stderr.write(`error: cannot read ${file}: ${err.code || err.message}\n`);
    return 1;
  }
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
  process.stdout.write(`${lines} ${words} ${buf.length}\n`);
  return 0;
}

process.exitCode = main();
