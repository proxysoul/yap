const fs = require('fs');

let data;
try {
  data = fs.readFileSync(process.argv[2]);
} catch (e) {
  process.exit(1);
}

let lines = 0;
let words = 0;
let inWord = false;
for (const b of data) {
  if (b === 10) lines++;
  if (b === 32 || b === 9 || b === 10) {
    inWord = false;
  } else if (!inWord) {
    inWord = true;
    words++;
  }
}

process.stdout.write(`${lines} ${words} ${data.length}\n`);
process.exit(0);
