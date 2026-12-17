'use strict';

const arg = process.argv[2];
const N = Number(arg);

if (arg === undefined || arg.trim() === '' || !Number.isFinite(N) || N < 0) {
  console.error('usage: node solution.js N');
  process.exit(1);
}

// Count primes p < N, i.e. p <= limit.
const limit = Math.ceil(N) - 1;

if (limit < 2) {
  console.log(0);
} else {
  // Sieve of Eratosthenes: composite[i] = 1 when i is not prime.
  const composite = new Uint8Array(limit + 1);
  let count = 0;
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
  console.log(count);
}
