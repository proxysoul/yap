#!/usr/bin/env node
'use strict';

const arg = process.argv[2];

if (arg === undefined || !/^\d+$/.test(arg)) {
  process.stderr.write('Usage: node solution.js N\n');
  process.exit(1);
}

const N = Number(arg);

if (N > 10000000) {
  process.stderr.write('N must be between 0 and 10000000\n');
  process.exit(1);
}

// Sieve of Eratosthenes: composite[i] === 1 means i is not prime.
const composite = new Uint8Array(Math.max(N, 2));
let count = 0;

for (let i = 2; i < N; i++) {
  if (composite[i] === 0) {
    count++;
    if (i * i < N) {
      for (let j = i * i; j < N; j += i) {
        composite[j] = 1;
      }
    }
  }
}

process.stdout.write(count + '\n');
