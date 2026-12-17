#!/usr/bin/env node
'use strict';

// Usage: node solution.js N
// Prints the number of primes p with p < N, followed by a newline.

const n = Number(process.argv[2]);

function countPrimesBelow(x) {
  if (!(x > 0)) return 0;
  // Largest integer strictly below x.
  const limit = Math.ceil(x) - 1;
  if (limit < 2) return 0;

  // Sieve of Eratosthenes: composite[i] = 1 if i is composite.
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

process.stdout.write(countPrimesBelow(n) + '\n');
