#!/usr/bin/env node
'use strict';
const fs = require('fs');

const [inPath, outPath] = process.argv.slice(2);
const data = fs.readFileSync(inPath);
const out = Buffer.allocUnsafe(data.length);

for (let i = 0; i < data.length; i++) {
  const b = data[i];
  if (b >= 65 && b <= 90) {
    out[i] = ((b - 65 + 13) % 26) + 65;
  } else if (b >= 97 && b <= 122) {
    out[i] = ((b - 97 + 13) % 26) + 97;
  } else {
    out[i] = b;
  }
}

fs.writeFileSync(outPath, out);
