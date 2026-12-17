const fs = require('fs');

const args = process.argv.slice(2);
if (args.length < 1) {
  process.stderr.write('usage: node solution.js FILE\n');
  process.exit(1);
}

let buf;
try {
  buf = fs.readFileSync(args[0]);
} catch (err) {
  process.stderr.write(`cannot read ${args[0]}\n`);
  process.exit(1);
}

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
