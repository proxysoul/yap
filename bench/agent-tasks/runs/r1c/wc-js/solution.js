#!/usr/bin/env node
'use strict';
const fs = require('fs');

function main(argv) {
  if (argv.length < 1) return 1;
  let buf;
  try {
    buf = fs.readFileSync(argv[0]);
  } catch (e) {
    return 1;
  }
  let lines = 0;
  let words = 0;
  let inWord = false;
  for (let i = 0; i < buf.length; i++) {
    const b = buf[i];
    if (b === 0x0a) lines++;
    if (b === 0x20 || b === 0x09 || b === 0x0a) {
      inWord = false;
    } else if (!inWord) {
      inWord = true;
      words++;
    }
  }
  process.stdout.write(`${lines} ${words} ${buf.length}\n`);
  return 0;
}

process.exitCode = main(process.argv.slice(2));
