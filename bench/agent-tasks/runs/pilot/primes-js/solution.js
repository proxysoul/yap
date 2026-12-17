'use strict';

function countPrimesBelow(n) {
  if (n <= 2) return 0;
  const composite = new Uint8Array(n);
  let count = 0;
  for (let i = 2; i < n; i++) {
    if (composite[i] === 0) {
      count++;
      if (i * i < n) {
        for (let j = i * i; j < n; j += i) composite[j] = 1;
      }
    }
  }
  return count;
}

function main() {
  const arg = process.argv[2];
  if (arg === undefined) {
    process.stderr.write('usage: node solution.js N\n');
    process.exit(1);
  }
  const n = Number(arg.trim());
  if (!Number.isFinite(n) || n < 0 || n > 10000000) {
    process.stderr.write('N must be a decimal number from 0 to 10000000\n');
    process.exit(1);
  }
  process.stdout.write(countPrimesBelow(Math.ceil(n)) + '\n');
}

main();
