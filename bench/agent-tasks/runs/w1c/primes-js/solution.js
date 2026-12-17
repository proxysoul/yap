#!/usr/bin/env node
'use strict';

function countPrimesBelow(n) {
  // Count primes p with p < n. For integer n this is pi(n - 1).
  const limit = Math.ceil(n) - 1;
  if (limit < 2) return 0;

  // Sieve of Eratosthenes over odd numbers only: index i represents 2i + 1.
  const size = (limit >> 1) + 1;
  const composite = new Uint8Array(size);
  let count = limit >= 2 ? 1 : 0; // the prime 2

  for (let i = 1; ; i++) {
    const p = 2 * i + 1;
    if (p > limit) break;
    if (composite[i]) continue;
    count++;
    if (p * p > limit) continue;
    for (let j = (p * p) >> 1; j < size; j += p) {
      composite[j] = 1;
    }
  }
  return count;
}

function main() {
  const arg = process.argv[2];
  const n = arg === undefined ? NaN : Number(arg.trim());
  if (!Number.isFinite(n) || n < 0 || n > 10000000) {
    process.stderr.write('Usage: node solution.js N  (N is a number from 0 to 10000000)\n');
    process.exit(1);
  }
  process.stdout.write(countPrimesBelow(n) + '\n');
}

main();
