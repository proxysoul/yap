#!/usr/bin/env node
'use strict';

// Usage: node solution.js N
// Prints the number of primes strictly less than N (N in 0..10000000).

function countPrimesBelow(n) {
  if (n <= 2) return 0;
  // Largest integer strictly less than n.
  const limit = Math.ceil(n) - 1;
  if (limit < 2) return 0;

  // Sieve of Eratosthenes over odd numbers only: index i represents 2i+1.
  const size = (limit - 1) >> 1; // count of odd numbers in [3, limit]
  const composite = new Uint8Array(size + 1);
  let count = 1; // prime 2
  for (let i = 1; i <= size; i++) {
    if (composite[i]) continue;
    const p = 2 * i + 1;
    count++;
    if (p * p > limit) continue;
    for (let j = (p * p - 1) >> 1; j <= size; j += p) composite[j] = 1;
  }
  return count;
}

function main() {
  const arg = process.argv[2];
  if (arg === undefined || !/^\d+(\.\d+)?$/.test(arg.trim())) {
    process.stderr.write('Usage: node solution.js N  (N is a decimal number from 0 to 10000000)\n');
    process.exit(1);
  }
  const n = Number(arg.trim());
  if (n > 10000000) {
    process.stderr.write('N must be between 0 and 10000000\n');
    process.exit(1);
  }
  process.stdout.write(countPrimesBelow(n) + '\n');
}

main();
