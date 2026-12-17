#!/usr/bin/env node
'use strict';

const fs = require('fs');

const [inFile, outFile] = process.argv.slice(2);

if (inFile === undefined || outFile === undefined) {
  process.exit(1);
}

const data = fs.readFileSync(inFile);
const out = Buffer.allocUnsafe(data.length);

for (let i = 0; i < data.length; i++) {
  const c = data[i];
  if (c >= 65 && c <= 90) {
    out[i] = ((c - 65 + 13) % 26) + 65;
  } else if (c >= 97 && c <= 122) {
    out[i] = ((c - 97 + 13) % 26) + 97;
  } else {
    out[i] = c;
  }
}

fs.writeFileSync(outFile, out);
process.exit(0);
