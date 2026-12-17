const fs = require('fs');

const file = process.argv[2];
if (!file) {
  process.stderr.write('usage: node solution.js FILE\n');
  process.exit(1);
}

let buf;
try {
  buf = fs.readFileSync(file);
} catch (e) {
  process.stderr.write(`cannot read ${file}\n`);
  process.exit(1);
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
    words++;
    inWord = true;
  }
}

process.stdout.write(`${lines} ${words} ${buf.length}\n`);
process.exit(0);
