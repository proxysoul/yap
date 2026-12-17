#!/usr/bin/env node
'use strict';

function countPrimesBelow(n) {
  if (n <= 2) return 0;
  const composite = new Uint8Array(n);
  let count = 0;
  for (let i = 2; i < n; i++) {
    if (composite[i] === 0) {
      count++;
      if (i * i < n) {
        for (let j = i * i; j < n; j += i) composite[j] = 1;
      }
    }
  }
  return count;
}

const arg = process.argv[2];
if (arg === undefined) {
  console.error('Usage: node solution.js N');
  process.exit(1);
}

const n = Number(arg.trim());
if (!Number.isInteger(n) || n < 0 || n > 10000000) {
  console.error('N must be an integer from 0 to 10000000');
  process.exit(1);
}

process.stdout.write(countPrimesBelow(n) + '\n');
