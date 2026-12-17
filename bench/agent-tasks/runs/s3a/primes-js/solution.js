#!/usr/bin/env node
'use strict';

// Usage: node solution.js N
// Prints the number of primes strictly below N.

const n = Number(process.argv[2]);
if (process.argv[2] === undefined || !Number.isFinite(n) || n < 0) {
  console.error('usage: node solution.js N');
  process.exit(1);
}

// Largest candidate that is strictly below N.
const max = Math.ceil(n) - 1;
let count = 0;

if (max >= 2) {
  // Sieve of Eratosthenes: composite[i] = 1 means i is not prime.
  const composite = new Uint8Array(max + 1);
  for (let i = 2; i * i <= max; i++) {
    if (composite[i] === 0) {
      for (let j = i * i; j <= max; j += i) {
        composite[j] = 1;
      }
    }
  }
  for (let i = 2; i <= max; i++) {
    if (composite[i] === 0) count++;
  }
}

console.log(count);
