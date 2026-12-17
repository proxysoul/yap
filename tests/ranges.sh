#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
t=$(mktemp -d)
trap 'rm -rf "$t"' EXIT
check() {
  printf 'row r 4\nstash i\nstash x\n%b\n' "$1" > "$t/input.yap"
  ./yap "$t/input.yap" "$t/run"
  result=0
  "$t/run" 2>"$t/err" || result=$?
  test "$result" = "$2"
}
check 'set i 0\nvibe loop\ngrab x r i\ndrop r i x\nadd i 1\nif i < 4 loop' 0
if otool -tvV "$t/run" | grep -q 'b.hs'; then exit 1; fi
check 'set i 0\nvibe loop\ngrab x r i\nadd i 1\nif i < 5 loop' 70
check 'set i 4\nvibe loop\ngrab x r i\nadd i 1\nif i < 4 loop' 70
check 'set i 0\nvibe loop\ngrab x r i\nset i 4\nslide loop' 70
check 'set i 0\nvibe loop\ngrab x r i\nadd i 4\ndrop r i 1\nif i < 4 loop' 70
check 'set i 4\ndo loop\ndip\nset i 0\nvibe loop\ngrab x r i\ndone' 70
check 'set i 0\nvibe loop\ngrab x r i\nset i 4\nif x < 4 loop' 70
check 'set i 0\nvibe loop\ngrab x r i\nset i 4\nif i <= 4 loop' 70
check 'root i 4294967295\nif i = 65535 ok\ndip 1\nvibe ok\nroot i 4294836224\nif i = 65534 valid\ndip 1\nvibe valid' 0
echo 'loop proofs and root boundaries OK'
