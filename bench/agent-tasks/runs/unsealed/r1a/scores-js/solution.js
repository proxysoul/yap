#!/usr/bin/env node
'use strict';

const fs = require('fs');

function parseScore(text) {
  const dot = text.indexOf('.');
  const intPart = dot === -1 ? text : text.slice(0, dot);
  const fracPart = dot === -1 ? '' : text.slice(dot + 1);
  return { intPart, fracPart };
}

function main() {
  const file = process.argv[2];
  if (!file) {
    process.stderr.write('usage: node solution.js FILE\n');
    process.exit(1);
  }

  const content = fs.readFileSync(file, 'utf8');
  const records = [];
  let maxFrac = 0;

  for (const raw of content.split('\n')) {
    const line = raw.replace(/\r$/, '');
    if (line.trim() === '') continue;
    const comma = line.indexOf(',');
    if (comma === -1) continue;
    const name = line.slice(0, comma).trim();
    const score = line.slice(comma + 1).trim();
    const { intPart, fracPart } = parseScore(score);
    records.push({ name, intPart, fracPart });
    if (fracPart.length > maxFrac) maxFrac = fracPart.length;
  }

  // Scale every score to a common integer base (10^maxFrac) so the sum and
  // comparisons are exact, with no floating-point error.
  const scale = 10n ** BigInt(maxFrac);
  let total = 0n;
  let bestName = null;
  let bestValue = -1n;

  for (const r of records) {
    const frac = r.fracPart.padEnd(maxFrac, '0');
    const value = BigInt(r.intPart || '0') * scale + BigInt(frac || '0');
    total += value;
    if (value > bestValue) {
      bestValue = value;
      bestName = r.name;
    }
  }

  let totalText;
  if (maxFrac === 0) {
    totalText = total.toString();
  } else {
    const whole = total / scale;
    const frac = (total % scale).toString().padStart(maxFrac, '0').replace(/0+$/, '');
    totalText = frac === '' ? whole.toString() : `${whole}.${frac}`;
  }

  const out = [];
  out.push(`total ${records.length === 0 ? '0' : totalText}`);
  out.push(`best ${bestName === null ? 'none' : bestName}`);
  process.stdout.write(out.join('\n') + '\n');
  process.exitCode = 0;
}

main();
