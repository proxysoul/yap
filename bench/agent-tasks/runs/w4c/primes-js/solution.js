#!/usr/bin/env node
'use strict';

// Usage: node solution.js N
// Prints the number of primes strictly below N, followed by a newline.

function countPrimesBelow(n) {
  // Largest candidate value v such that v < n.
  const max = Math.ceil(n) - 1;
  if (max < 2) return 0;

  // composite[v] = 1 when v is known to be composite.
  const composite = new Uint8Array(max + 1);
  for (let i = 2; i * i <= max; i++) {
    if (composite[i] === 0) {
      for (let j = i * i; j <= max; j += i) composite[j] = 1;
    }
  }

  let count = 0;
  for (let v = 2; v <= max; v++) {
    if (composite[v] === 0) count++;
  }
  return count;
}

function main() {
  const arg = process.argv[2];
  const n = arg === undefined ? NaN : Number(arg);
  if (arg === undefined || arg.trim() === '' || !Number.isFinite(n) || n < 0) {
    process.stderr.write('Usage: node solution.js N\n');
    process.exit(1);
  }
  console.log(String(countPrimesBelow(n)));
}

main();
