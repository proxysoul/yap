const fs = require('fs');

const [inFile, outFile] = process.argv.slice(2);
const buf = fs.readFileSync(inFile);

for (let i = 0; i < buf.length; i++) {
  const c = buf[i];
  if (c >= 65 && c <= 90) {
    buf[i] = ((c - 65 + 13) % 26) + 65;
  } else if (c >= 97 && c <= 122) {
    buf[i] = ((c - 97 + 13) % 26) + 97;
  }
}

fs.writeFileSync(outFile, buf);
process.exit(0);
