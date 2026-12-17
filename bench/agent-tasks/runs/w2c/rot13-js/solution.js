const fs = require('fs');

const [, , inPath, outPath] = process.argv;
const out = Buffer.from(fs.readFileSync(inPath));

for (let i = 0; i < out.length; i++) {
  const c = out[i];
  if (c >= 65 && c <= 90) {
    out[i] = ((c - 65 + 13) % 26) + 65;
  } else if (c >= 97 && c <= 122) {
    out[i] = ((c - 97 + 13) % 26) + 97;
  }
}

fs.writeFileSync(outPath, out);
process.exitCode = 0;
