const arg = process.argv[2];
if (arg === undefined) {
  console.error('Usage: node solution.js N');
  process.exit(1);
}
const n = Number(arg.trim());
if (!Number.isFinite(n) || n < 0) {
  console.error('N must be a non-negative number');
  process.exit(1);
}

// Count primes p < n. For any real n this is the largest integer below n: ceil(n) - 1.
const limit = Math.ceil(n) - 1;
let count = 0;
if (limit >= 2) {
  const composite = new Uint8Array(limit + 1);
  for (let i = 2; i * i <= limit; i++) {
    if (!composite[i]) {
      for (let j = i * i; j <= limit; j += i) composite[j] = 1;
    }
  }
  for (let i = 2; i <= limit; i++) {
    if (!composite[i]) count++;
  }
}
console.log(String(count));
