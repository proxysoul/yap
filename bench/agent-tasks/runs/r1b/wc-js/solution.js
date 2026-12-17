#!/usr/bin/env node
'use strict';

const fs = require('fs');

const args = process.argv.slice(2);
if (args.length < 1) {
  process.stderr.write('usage: node solution.js FILE\n');
  process.exitCode = 1;
} else {
  let buf;
  try {
    buf = fs.readFileSync(args[0]);
  } catch (err) {
    process.stderr.write(`cannot read ${args[0]}: ${err.code || err.message}\n`);
    process.exitCode = 1;
  }

  if (buf !== undefined) {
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
  }
}
