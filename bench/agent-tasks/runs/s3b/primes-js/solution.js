const arg = process.argv[2];

if (arg === undefined || !/^\s*\d+(\.\d+)?\s*$/.test(arg)) {
  console.error("Usage: node solution.js N");
  process.exit(1);
}

const N = Number(arg);
const limit = Math.ceil(N) - 1; // largest integer strictly below N

if (limit < 2) {
  console.log(0);
} else {
  const composite = new Uint8Array(limit + 1);
  let count = 0;
  for (let i = 2; i <= limit; i++) {
    if (composite[i] === 0) {
      count++;
      if (i * i <= limit) {
        for (let j = i * i; j <= limit; j += i) composite[j] = 1;
      }
    }
  }
  console.log(count);
}
