#!/usr/bin/env node
// Prints how many primes are strictly below N (usage: node solution.js N, 0 <= N <= 10000000).

const arg = process.argv[2];
const N = arg === undefined || arg.trim() === '' ? NaN : Number(arg);

if (!Number.isFinite(N) || N < 0 || N > 10000000) {
  console.error('Usage: node solution.js N   (N is a decimal number from 0 to 10000000)');
  process.exit(1);
}

// Largest integer strictly below N.
const limit = Math.ceil(N) - 1;
let count = 0;

if (limit >= 2) {
  // Sieve of Eratosthenes over 0..limit.
  const composite = new Uint8Array(limit + 1);
  for (let i = 2; i <= limit; i++) {
    if (composite[i] === 0) {
      count++;
      for (let j = i * i; j <= limit; j += i) {
        composite[j] = 1;
      }
    }
  }
}

process.stdout.write(count + '\n');
