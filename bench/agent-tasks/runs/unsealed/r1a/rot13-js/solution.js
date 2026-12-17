const fs = require('fs');

const [inPath, outPath] = process.argv.slice(2);
const buf = fs.readFileSync(inPath);

for (let i = 0; i < buf.length; i++) {
  const c = buf[i];
  if (c >= 0x61 && c <= 0x7a) {
    buf[i] = ((c - 0x61 + 13) % 26) + 0x61;
  } else if (c >= 0x41 && c <= 0x5a) {
    buf[i] = ((c - 0x41 + 13) % 26) + 0x41;
  }
}

fs.writeFileSync(outPath, buf);
process.exitCode = 0;
