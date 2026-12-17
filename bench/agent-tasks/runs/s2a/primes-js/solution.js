#!/usr/bin/env node
'use strict';

const arg = process.argv[2];
const MAX_N = 10000000;

if (arg === undefined || !/^\s*\d+\s*$/.test(arg)) {
  console.error('Usage: node solution.js N');
  process.exit(1);
}

const n = Number(arg);
if (!Number.isSafeInteger(n) || n > MAX_N) {
  console.error(`N must be an integer from 0 to ${MAX_N}`);
  process.exit(1);
}

// Sieve of Eratosthenes: composite[i] === 1 means i is not prime.
// Counts primes p with 2 <= p < n.
let count = 0;
if (n > 2) {
  const composite = new Uint8Array(n);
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
}

console.log(count);
