#!/usr/bin/env node
'use strict';

const arg = process.argv[2];
if (arg === undefined) {
  process.stderr.write('Usage: node solution.js N\n');
  process.exit(1);
}

const n = Math.floor(Number(arg));
if (!Number.isFinite(n) || n < 0) {
  process.stderr.write('N must be a non-negative decimal number\n');
  process.exit(1);
}

// Sieve of Eratosthenes over [0, n): composite[i] = 1 if i is not prime.
const composite = new Uint8Array(n);
for (let i = 2; i * i < n; i++) {
  if (composite[i] === 0) {
    for (let j = i * i; j < n; j += i) {
      composite[j] = 1;
    }
  }
}

let count = 0;
for (let i = 2; i < n; i++) {
  if (composite[i] === 0) count++;
}

process.stdout.write(count + '\n');
