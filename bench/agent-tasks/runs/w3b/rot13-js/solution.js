const fs = require('fs');

const inPath = process.argv[2];
const outPath = process.argv[3];

const data = fs.readFileSync(inPath);
const out = Buffer.from(data);

for (let i = 0; i < out.length; i++) {
  const c = out[i];
  if (c >= 97 && c <= 122) {
    out[i] = ((c - 97 + 13) % 26) + 97;
  } else if (c >= 65 && c <= 90) {
    out[i] = ((c - 65 + 13) % 26) + 65;
  }
}

fs.writeFileSync(outPath, out);
