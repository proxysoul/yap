const arg = process.argv[2];
const n = Number(arg);

if (arg === undefined || !Number.isInteger(n) || n < 0) {
  console.error("usage: node solution.js N");
  process.exit(1);
}

const composite = new Uint8Array(Math.max(n, 2));
let count = 0;
for (let i = 2; i < n; i++) {
  if (composite[i] === 0) {
    count++;
    if (i * i < n) {
      for (let j = i * i; j < n; j += i) composite[j] = 1;
    }
  }
}
console.log(count);
