#!/usr/bin/env node
'use strict';

const fs = require('fs');

const file = process.argv[2];

let buf;
try {
  if (file === undefined) {
    throw new Error('usage: node solution.js FILE');
  }
  buf = fs.readFileSync(file);
} catch (err) {
  process.stderr.write(`error: ${err.message}\n`);
  process.exit(1);
}

let lines = 0;
let words = 0;
let inWord = false;

for (const b of buf) {
  if (b === 0x0a) {
    lines++;
  }
  if (b === 0x20 || b === 0x09 || b === 0x0a) {
    inWord = false;
  } else if (!inWord) {
    inWord = true;
    words++;
  }
}

process.stdout.write(`${lines} ${words} ${buf.length}\n`);
