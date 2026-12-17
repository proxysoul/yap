#!/usr/bin/env node
'use strict';
const fs = require('fs');

const [, , inPath, outPath] = process.argv;
const data = fs.readFileSync(inPath);

for (let i = 0; i < data.length; i++) {
  const b = data[i];
  if (b >= 65 && b <= 90) {
    data[i] = ((b - 65 + 13) % 26) + 65;
  } else if (b >= 97 && b <= 122) {
    data[i] = ((b - 97 + 13) % 26) + 97;
  }
}

fs.writeFileSync(outPath, data);
process.exitCode = 0;
