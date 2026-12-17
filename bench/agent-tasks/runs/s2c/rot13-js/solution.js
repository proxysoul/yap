const fs = require('fs');

const input = fs.readFileSync(process.argv[2]);
const output = Buffer.from(input);

for (let i = 0; i < output.length; i++) {
  const c = output[i];
  if (c >= 97 && c <= 122) {
    output[i] = ((c - 97 + 13) % 26) + 97;
  } else if (c >= 65 && c <= 90) {
    output[i] = ((c - 65 + 13) % 26) + 65;
  }
}

fs.writeFileSync(process.argv[3], output);
