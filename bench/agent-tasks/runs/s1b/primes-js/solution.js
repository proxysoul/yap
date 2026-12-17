#!/usr/bin/env node
'use strict';

const arg = process.argv[2];
const n = Number(arg);

if (arg === undefined || arg.trim() === '' || !Number.isFinite(n) || n < 0 || n > 10000000) {
  console.error('Usage: node solution.js N  (N is a decimal number from 0 to 10000000)');
  process.exit(1);
}

// Count primes strictly below n. Largest candidate value is ceil(n) - 1.
const limit = Math.ceil(n) - 1;

function countPrimesUpTo(m) {
  if (m < 2) return 0;
  const composite = new Uint8Array(m + 1);
  let count = 0;
  for (let i = 2; i <= m; i++) {
    if (composite[i] === 0) {
      count++;
      if (i * i <= m) {
        for (let j = i * i; j <= m; j += i) composite[j] = 1;
      }
    }
  }
  return count;
}

process.stdout.write(countPrimesUpTo(limit) + '\n');
