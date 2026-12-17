#!/usr/bin/env node
'use strict';

const arg = process.argv[2];

if (arg === undefined || !/^\s*\d+(\.\d+)?\s*$/.test(arg)) {
  console.error('Usage: node solution.js N');
  process.exit(1);
}

const n = Number(arg);
// Largest integer strictly below n.
const limit = Math.ceil(n) - 1;

let count = 0;
if (limit >= 2) {
  // Sieve of Eratosthenes: composite[i] = 1 marks i as not prime.
  const composite = new Uint8Array(limit + 1);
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
}

console.log(count);
