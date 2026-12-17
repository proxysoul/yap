#!/usr/bin/env node
'use strict';

// Usage: node solution.js N
// Prints the number of primes strictly below N (N: decimal, 0..10000000).

function countPrimesBelow(n) {
  if (n <= 2) return 0;
  // Sieve over [0, limit], where limit is the largest integer < n.
  const limit = Math.ceil(n) - 1;
  const composite = new Uint8Array(limit + 1);
  let count = 0;
  for (let i = 2; i <= limit; i++) {
    if (composite[i] === 0) {
      count++;
      if (i * i <= limit) {
        for (let j = i * i; j <= limit; j += i) composite[j] = 1;
      }
    }
  }
  return count;
}

const arg = process.argv[2];
const n = Number(arg);
if (arg === undefined || !Number.isFinite(n) || n < 0 || n > 10000000) {
  process.stderr.write('Usage: node solution.js N  (N is a decimal number from 0 to 10000000)\n');
  process.exit(1);
}

process.stdout.write(countPrimesBelow(n) + '\n');
