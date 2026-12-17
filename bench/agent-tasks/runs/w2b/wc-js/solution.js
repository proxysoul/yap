'use strict';
const fs = require('fs');

function main() {
  const file = process.argv[2];
  let buf;
  try {
    if (file === undefined) throw new Error('missing FILE argument');
    buf = fs.readFileSync(file);
  } catch (err) {
    process.stderr.write(`error: cannot read ${file}\n`);
    process.exitCode = 1;
    return;
  }

  let lines = 0;
  let words = 0;
  let inWord = false;
  for (const b of buf) {
    if (b === 0x0a) lines++;
    const isSpace = b === 0x20 || b === 0x09 || b === 0x0a;
    if (isSpace) {
      inWord = false;
    } else if (!inWord) {
      inWord = true;
      words++;
    }
  }

  process.stdout.write(`${lines} ${words} ${buf.length}\n`);
  process.exitCode = 0;
}

main();
