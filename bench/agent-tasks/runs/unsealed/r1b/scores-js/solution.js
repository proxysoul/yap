#!/usr/bin/env node
'use strict';

const fs = require('fs');

const file = process.argv[2];
if (!file) {
  console.error('Usage: node solution.js FILE');
  process.exit(1);
}

const text = fs.readFileSync(file, 'utf8');
let total = 0;
let bestName = null;
let bestScore = -Infinity;

for (const raw of text.split(/\r?\n/)) {
  const line = raw.trim();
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
process.exit(0);
