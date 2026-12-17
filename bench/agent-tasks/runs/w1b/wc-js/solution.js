#!/usr/bin/env node
'use strict';

const fs = require('fs');

function main() {
  const file = process.argv[2];
  if (file === undefined) {
    process.stderr.write('usage: node solution.js FILE\n');
    return 1;
  }

  let buf;
  try {
    buf = fs.readFileSync(file);
  } catch (err) {
    process.stderr.write(`cannot read ${file}: ${err.code || err.message}\n`);
    return 1;
  }

  const NL = 0x0a;
  const SP = 0x20;
  const TAB = 0x09;

  let lines = 0;
  let words = 0;
  let inWord = false;

  for (let i = 0; i < buf.length; i++) {
    const b = buf[i];
    if (b === NL) lines++;
    if (b === SP || b === TAB || b === NL) {
      inWord = false;
    } else if (!inWord) {
      inWord = true;
      words++;
    }
  }

  process.stdout.write(`${lines} ${words} ${buf.length}\n`);
  return 0;
}

process.exitCode = main();
