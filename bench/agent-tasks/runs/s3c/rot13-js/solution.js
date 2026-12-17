const fs = require('fs');

const [, , inPath, outPath] = process.argv;
const input = fs.readFileSync(inPath);
const output = Buffer.allocUnsafe(input.length);

for (let i = 0; i < input.length; i++) {
  const b = input[i];
  if (b >= 65 && b <= 90) {
    output[i] = ((b - 65 + 13) % 26) + 65;
  } else if (b >= 97 && b <= 122) {
    output[i] = ((b - 97 + 13) % 26) + 97;
  } else {
    output[i] = b;
  }
}

fs.writeFileSync(outPath, output);
