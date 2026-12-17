const arg = process.argv[2];
const n = arg === undefined || arg.trim() === '' ? NaN : Number(arg);

if (!Number.isFinite(n) || n < 0) {
  console.error('usage: node solution.js N');
  process.exit(1);
}

// Largest integer strictly below n.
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

console.log(count);
