'use strict';
const fs = require('fs');

const input = fs.readFileSync(process.argv[2]);
const output = Buffer.alloc(input.length);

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

fs.writeFileSync(process.argv[3], output);
