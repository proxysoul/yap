'use strict';
const fs = require('fs');

const [inPath, outPath] = process.argv.slice(2);
const data = Buffer.from(fs.readFileSync(inPath));

for (let i = 0; i < data.length; i++) {
  const c = data[i];
  if (c >= 65 && c <= 90) {
    data[i] = ((c - 65 + 13) % 26) + 65;
  } else if (c >= 97 && c <= 122) {
    data[i] = ((c - 97 + 13) % 26) + 97;
  }
}

fs.writeFileSync(outPath, data);
