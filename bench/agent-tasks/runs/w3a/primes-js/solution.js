#!/usr/bin/env node
'use strict';

const arg = process.argv[2];
const n = arg === undefined || arg.trim() === '' ? NaN : Number(arg);

if (!Number.isFinite(n) || n < 0) {
  console.error('Usage: node solution.js N');
  process.exit(1);
}

// Largest integer k with k < n.
const limit = Math.ceil(n) - 1;

// Sieve of Eratosthenes: composite[i] === 1 marks i as composite.
const composite = new Uint8Array(Math.max(limit + 1, 0));
let count = 0;

for (let i = 2; i <= limit; i++) {
  if (composite[i] === 0) {
    count++;
    if (i * i <= limit) {
      for (let j = i * i; j <= limit; j += i) {
        composite[j] = 1;
      }
    }
  }
}

console.log(count);
