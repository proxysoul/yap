#!/usr/bin/env node
'use strict';

const arg = process.argv[2];
if (arg === undefined) {
  console.error('Usage: node solution.js N');
  process.exit(1);
}

const n = Number(arg.trim());
if (!Number.isFinite(n) || n < 0 || n > 10000000) {
  console.error('N must be a decimal number from 0 to 10000000');
  process.exit(1);
}

// Sieve of Eratosthenes: counts primes p with p < n.
const size = Math.ceil(n) + 1;
const composite = new Uint8Array(size);
let count = 0;
for (let i = 2; i < n; i++) {
  if (composite[i] === 0) {
    count++;
    if (i * i < n) {
      for (let j = i * i; j < n; j += i) {
        composite[j] = 1;
      }
    }
  }
}

console.log(count);
