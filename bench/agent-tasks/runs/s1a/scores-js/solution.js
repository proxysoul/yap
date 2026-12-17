const fs = require('fs');

const text = fs.readFileSync(process.argv[2], 'utf8');
const rows = [];
for (const line of text.split(/\r?\n/)) {
  if (line.trim() === '') continue;
  const i = line.indexOf(',');
  rows.push({ name: line.slice(0, i).trim(), score: line.slice(i + 1).trim() });
}

if (rows.length === 0) {
  console.log('total 0');
  console.log('best none');
} else {
  // Exact decimal sum: scale every score to the same number of fraction digits as BigInt.
  const digitsOf = (s) => (s.includes('.') ? s.split('.')[1].length : 0);
  const scale = Math.max(...rows.map((r) => digitsOf(r.score)));
  const toScaled = (s) => {
    const [ip, fp = ''] = s.split('.');
    return BigInt(ip + fp.padEnd(scale, '0'));
  };

  let sum = 0n;
  let best = rows[0];
  let bestVal = toScaled(best.score);
  for (const r of rows) {
    const v = toScaled(r.score);
    sum += v;
    if (v > bestVal) {
      bestVal = v;
      best = r;
    }
  }

  let totalStr;
  if (scale === 0) {
    totalStr = sum.toString();
  } else {
    const base = 10n ** BigInt(scale);
    const ip = sum / base;
    const fp = (sum % base).toString().padStart(scale, '0').replace(/0+$/, '');
    totalStr = fp === '' ? ip.toString() : `${ip}.${fp}`;
  }

  console.log(`total ${totalStr}`);
  console.log(`best ${best.name}`);
}
