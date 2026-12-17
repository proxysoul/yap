#!/usr/bin/env node
'use strict';

const fs = require('fs');

const file = process.argv[2];

if (file === undefined) {
  process.stderr.write('usage: node solution.js FILE\n');
  process.exitCode = 1;
} else {
  let data;
  try {
    data = fs.readFileSync(file);
  } catch (err) {
    process.stderr.write(`cannot read ${file}: ${err.code || err.message}\n`);
    process.exitCode = 1;
  }

  if (data !== undefined) {
    let lines = 0;
    let words = 0;
    let inWord = false;
    for (let i = 0; i < data.length; i++) {
      const b = data[i];
      if (b === 0x0a) lines++;
      if (b === 0x20 || b === 0x09 || b === 0x0a) {
        inWord = false;
      } else if (!inWord) {
        inWord = true;
        words++;
      }
    }
    process.stdout.write(`${lines} ${words} ${data.length}\n`);
    process.exitCode = 0;
  }
}
