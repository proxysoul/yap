#!/usr/bin/env node
'use strict';

const fs = require('fs');

function main() {
  const file = process.argv[2];
  if (file === undefined) {
    process.stderr.write('usage: node solution.js FILE\n');
    process.exit(1);
  }

  let buf;
  try {
    buf = fs.readFileSync(file);
  } catch (err) {
    process.stderr.write(`cannot read ${file}\n`);
    process.exit(1);
  }

  let lines = 0;
  let words = 0;
  let inWord = false;
  for (let i = 0; i < buf.length; i++) {
    const b = buf[i];
    if (b === 0x0a) lines++;
    const isSep = b === 0x20 || b === 0x09 || b === 0x0a;
    if (isSep) {
      inWord = false;
    } else if (!inWord) {
      inWord = true;
      words++;
    }
  }

  process.stdout.write(`${lines} ${words} ${buf.length}\n`);
  process.exit(0);
}

main();
