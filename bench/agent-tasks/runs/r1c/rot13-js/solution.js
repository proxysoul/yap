#!/usr/bin/env node
'use strict';
const fs = require('fs');

const [inPath, outPath] = process.argv.slice(2);
const buf = fs.readFileSync(inPath);

for (let i = 0; i < buf.length; i++) {
  const c = buf[i];
  if (c >= 65 && c <= 90) {
    buf[i] = ((c - 65 + 13) % 26) + 65;
  } else if (c >= 97 && c <= 122) {
    buf[i] = ((c - 97 + 13) % 26) + 97;
  }
}

fs.writeFileSync(outPath, buf);
