const LINES = [
  [0, 1, 2], [3, 4, 5], [6, 7, 8],
  [0, 3, 6], [1, 4, 7], [2, 5, 8],
  [0, 4, 8], [2, 4, 6],
];

function main() {
  const b = process.argv[2];
  if (typeof b !== "string" || !/^[XO.]{9}$/.test(b)) {
    console.log("invalid");
    return;
  }
  for (const [x, y, z] of LINES) {
    const p = b[x];
    if (p === ".") continue;
    if (p !== b[y] || p !== b[z]) continue;
    console.log(p === "X" ? "X wins" : "O wins");
    return;
  }
  console.log(b.includes(".") ? "none" : "draw");
}

main();
