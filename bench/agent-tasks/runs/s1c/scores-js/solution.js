#!/usr/bin/env node
'use strict';

const fs = require('fs');

const file = process.argv[2];
const text = fs.readFileSync(file, 'utf8');

let total = 0;
let bestName = null;
let bestScore = -Infinity;

for (const rawLine of text.split(/\r?\n/)) {
  const line = rawLine.trim();
  if (line === '') continue;
  const comma = line.indexOf(',');
  const name = line.slice(0, comma);
  const score = Number(line.slice(comma + 1));
  total += score;
  if (score > bestScore) {
    bestScore = score;
    bestName = name;
  }
}

process.stdout.write(`total ${total}\n`);
process.stdout.write(`best ${bestName === null ? 'none' : bestName}\n`);
process.exitCode = 0;
