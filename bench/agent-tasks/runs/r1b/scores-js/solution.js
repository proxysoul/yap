#!/usr/bin/env node
'use strict';

const fs = require('fs');

const file = process.argv[2];
if (!file) {
  console.error('usage: node solution.js FILE');
  process.exit(1);
}

const text = fs.readFileSync(file, 'utf8');
let total = 0;
let bestName = null;
let bestScore = -Infinity;

for (const raw of text.split('\n')) {
  const line = raw.replace(/\r$/, '');
  if (line === '') continue;
  const comma = line.indexOf(',');
  if (comma < 0) continue;
  const name = line.slice(0, comma);
  const score = Number(line.slice(comma + 1));
  total += score;
  if (score > bestScore) {
    bestScore = score;
    bestName = name;
  }
}

console.log(`total ${total}`);
console.log(`best ${bestName === null ? 'none' : bestName}`);
process.exit(0);
