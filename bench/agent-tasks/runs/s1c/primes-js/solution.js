'use strict';

const n = Number(process.argv[2]);
if (!Number.isInteger(n) || n < 0 || n > 10000000) {
  console.error('Usage: node solution.js N  (N is an integer from 0 to 10000000)');
  process.exit(1);
}

function countPrimesBelow(limit) {
  if (limit <= 2) return 0;
  const composite = new Uint8Array(limit);
  let count = 0;
  for (let i = 2; i < limit; i++) {
    if (composite[i] === 0) {
      count++;
      if (i * i < limit) {
        for (let j = i * i; j < limit; j += i) composite[j] = 1;
      }
    }
  }
  return count;
}

process.stdout.write(countPrimesBelow(n) + '\n');
