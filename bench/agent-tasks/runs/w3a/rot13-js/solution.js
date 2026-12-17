const fs = require('fs');

const [, , inFile, outFile] = process.argv;
const input = fs.readFileSync(inFile);
const out = Buffer.alloc(input.length);

for (let i = 0; i < input.length; i++) {
  const c = input[i];
  if (c >= 0x61 && c <= 0x7a) {
    out[i] = ((c - 0x61 + 13) % 26) + 0x61;
  } else if (c >= 0x41 && c <= 0x5a) {
    out[i] = ((c - 0x41 + 13) % 26) + 0x41;
  } else {
    out[i] = c;
  }
}

fs.writeFileSync(outFile, out);
