const fs = require("fs");

function main() {
  const name = process.argv[2];
  let buf;
  try {
    buf = fs.readFileSync(name);
  } catch {
    console.log("usage: stats FILE");
    process.exit(1);
  }
  const s = { count: 0, lo: 0xffffffff, hi: 0, sum: 0 };
  const add = (n) => {
    s.count++;
    s.sum = (s.sum + n) >>> 0;
    if (n < s.lo) s.lo = n;
    if (n > s.hi) s.hi = n;
  };
  let n = 0;
  let have = false;
  for (const ch of buf) {
    if (ch === 10) {
      if (have) { add(n); n = 0; have = false; }
      continue;
    }
    if (ch < 48 || ch > 57) continue;
    n = (n * 10 + (ch - 48)) >>> 0;
    have = true;
  }
  if (have) add(n);
  if (s.count === 0) s.lo = 0;
  process.stdout.write(`count ${s.count}\nmin ${s.lo}\nmax ${s.hi}\nsum ${s.sum}\n`);
}

main();
