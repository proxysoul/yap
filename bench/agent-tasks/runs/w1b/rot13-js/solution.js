#!/usr/bin/env node
'use strict';

const fs = require('fs');

const [inPath, outPath] = process.argv.slice(2);

const input = fs.readFileSync(inPath);
const output = Buffer.allocUnsafe(input.length);

for (let i = 0; i < input.length; i++) {
  const b = input[i];
  if (b >= 0x61 && b <= 0x7a) {
    output[i] = ((b - 0x61 + 13) % 26) + 0x61;
  } else if (b >= 0x41 && b <= 0x5a) {
    output[i] = ((b - 0x41 + 13) % 26) + 0x41;
  } else {
    output[i] = b;
  }
}

fs.writeFileSync(outPath, output);
process.exitCode = 0;
