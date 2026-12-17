#!/usr/bin/env node
'use strict';

const fs = require('fs');

let buf;
try {
  buf = fs.readFileSync(process.argv[2]);
} catch (err) {
  process.stderr.write(`error: cannot read ${process.argv[2]}\n`);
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
