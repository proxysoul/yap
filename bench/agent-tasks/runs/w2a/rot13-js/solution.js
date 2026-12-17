#!/usr/bin/env node
'use strict';
const fs = require('fs');

const [, , inPath, outPath] = process.argv;
const input = fs.readFileSync(inPath);
const output = Buffer.from(input);

for (let i = 0; i < output.length; i++) {
  const b = output[i];
  if (b >= 65 && b <= 90) {
    output[i] = ((b - 65 + 13) % 26) + 65;
  } else if (b >= 97 && b <= 122) {
    output[i] = ((b - 97 + 13) % 26) + 97;
  }
}

fs.writeFileSync(outPath, output);
process.exitCode = 0;
