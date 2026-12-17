#!/usr/bin/env node
'use strict';

const arg = process.argv[2];

if (arg === undefined || !/^\s*\d+(\.\d+)?\s*$/.test(arg)) {
  console.error('usage: node solution.js N  (N is a decimal number from 0 to 10000000)');
  process.exit(1);
}

const N = Number(arg);
if (N > 10000000) {
  console.error('error: N must be at most 10000000');
  process.exit(1);
}

// Largest integer strictly below N.
const max = Math.ceil(N) - 1;

let count = 0;
if (max >= 2) {
  // Sieve of Eratosthenes over 0..max; composite[i] = 1 means i is not prime.
  const composite = new Uint8Array(max + 1);
  for (let i = 2; i <= max; i++) {
    if (composite[i] === 0) {
      count++;
      if (i * i <= max) {
        for (let j = i * i; j <= max; j += i) {
          composite[j] = 1;
        }
      }
    }
  }
}

process.stdout.write(count + '\n');
