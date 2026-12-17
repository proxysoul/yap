#!/usr/bin/env node
'use strict';

const fs = require('fs');

function main() {
  const file = process.argv[2];
  const text = fs.readFileSync(file, 'utf8');
  const rows = [];
  for (const raw of text.split(/\r?\n/)) {
    const line = raw.trim();
    if (line === '') continue;
    const comma = line.indexOf(',');
    const name = line.slice(0, comma).trim();
    const score = line.slice(comma + 1).trim();
    rows.push({ name, score });
  }

  if (rows.length === 0) {
    process.stdout.write('total 0\nbest none\n');
    return;
  }

  // Exact decimal sum: scale every score to the same number of fractional digits.
  let decimals = 0;
  for (const r of rows) {
    const dot = r.score.indexOf('.');
    if (dot !== -1) decimals = Math.max(decimals, r.score.length - dot - 1);
  }
  const pow = 10n ** BigInt(decimals);
  let totalScaled = 0n;
  let bestName = null;
  let bestValue = -Infinity;

  for (const r of rows) {
    const dot = r.score.indexOf('.');
    const intPart = dot === -1 ? r.score : r.score.slice(0, dot);
    const fracPart = dot === -1 ? '' : r.score.slice(dot + 1);
    const frac = fracPart.padEnd(decimals, '0');
    totalScaled += BigInt((intPart || '0') + frac || '0');

    const value = Number(r.score);
    if (value > bestValue) {
      bestValue = value;
      bestName = r.name;
    }
  }

  const intTotal = totalScaled / pow;
  let fracTotal = (totalScaled % pow).toString().padStart(decimals, '0').replace(/0+$/, '');
  const totalStr = fracTotal === '' ? intTotal.toString() : `${intTotal}.${fracTotal}`;

  process.stdout.write(`total ${totalStr}\nbest ${bestName}\n`);
}

main();
