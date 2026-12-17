const fs = require('fs');

const input = fs.readFileSync(process.argv[2]);
const out = Buffer.from(input);

for (let i = 0; i < out.length; i++) {
  const b = out[i];
  if (b >= 65 && b <= 90) {
    out[i] = ((b - 65 + 13) % 26) + 65;
  } else if (b >= 97 && b <= 122) {
    out[i] = ((b - 97 + 13) % 26) + 97;
  }
}

fs.writeFileSync(process.argv[3], out);
