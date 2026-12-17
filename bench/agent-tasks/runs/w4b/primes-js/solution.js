// Usage: node solution.js N
// Prints the number of primes strictly below N.

const arg = process.argv[2];
const value = arg === undefined ? NaN : Number(arg);

if (!Number.isFinite(value) || value < 0 || value > 10000000) {
  console.error("usage: node solution.js N   (N is a number from 0 to 10000000)");
  process.exit(1);
}

const limit = Math.floor(value);
const composite = new Uint8Array(Math.max(limit, 2));
let count = 0;

for (let i = 2; i < limit; i++) {
  if (composite[i] === 0) {
    count++;
    if (i * i < limit) {
      for (let j = i * i; j < limit; j += i) {
        composite[j] = 1;
      }
    }
  }
}

process.stdout.write(count + "\n");
