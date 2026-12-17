#!/usr/bin/env node
'use strict';

const arg = process.argv[2];

if (arg === undefined || !/^\d+$/.test(arg) || Number(arg) > 10000000) {
  process.stderr.write('Usage: node solution.js N  (N is an integer from 0 to 10000000)\n');
  process.exit(1);
}

const n = Number(arg);

// Count primes strictly below n with a sieve of Eratosthenes.
// composite[i] === 1 marks i as not prime; indices 0..n-1 are covered.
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
