const arg = process.argv[2];
const n = Number(arg);
if (arg === undefined || arg.trim() === '' || !Number.isFinite(n) || n < 0) {
  console.error('usage: node solution.js N');
  process.exit(1);
}

// Largest integer strictly below n.
const max = Math.ceil(n) - 1;

let count = 0;
if (max >= 2) {
  const composite = new Uint8Array(max + 1);
  for (let i = 2; i <= max; i++) {
    if (composite[i] === 0) {
      count++;
      if (i * i <= max) {
        for (let j = i * i; j <= max; j += i) composite[j] = 1;
      }
    }
  }
}

console.log(count);
