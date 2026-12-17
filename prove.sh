#!/bin/sh
set -eu
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
pass() { echo "pass  $1"; }
fail() { echo "FAIL  $1"; exit 1; }
case "$(uname -s)-$(uname -m)" in
  Darwin-arm64) yap=./yap; target=mac; os=mac ;;
  Linux-x86_64) yap=./yap-linux; target=linux; os=linux ;;
  Linux-aarch64) yap=./yap-linux-arm64; target=linux-arm64; os=linux ;;
  *) fail "no yap for $(uname -s) $(uname -m)" ;;
esac
if [ $os = mac ]; then
  sealed() { env -i PATH= /usr/bin/sandbox-exec -p '(version 1)(allow default)(deny process-fork)(deny network*)' "$@"; }
  seal_text="an empty PATH, no network and no child processes allowed"
else
  sealed() { env -i "$@"; }
  seal_text="an empty environment"
fi

sealed $yap yap.yap "$work/yap" $target >/dev/null 2>&1 || fail "yap builds itself with $seal_text"
pass "yap builds itself with $seal_text"
cmp -s $yap "$work/yap" || fail "the rebuilt yap is byte-identical to the shipped one"
pass "the rebuilt yap is byte-identical to the shipped one: $(sha256sum $yap 2>/dev/null | cut -c1-16 || shasum -a 256 $yap | cut -c1-16)"
"$work/yap" yap.yap "$work/yap2" $target >/dev/null 2>&1 && cmp -s "$work/yap" "$work/yap2" || fail "the rebuilt yap rebuilds itself identically"
pass "the rebuilt yap rebuilds itself identically"
for pair in mac:yap linux:yap-linux linux-arm64:yap-linux-arm64 windows:yap.exe; do
  t=${pair%%:*}
  shipped=${pair#*:}
  sealed $yap yap.yap "$work/cross.$t" $t >/dev/null 2>&1 || fail "yap writes the $t yap"
  cmp -s "$work/cross.$t" "$shipped" || fail "the $t yap written here matches the shipped $shipped"
done
pass "this yap writes the macOS, Linux x86-64, Linux arm64 and Windows writers byte for byte as shipped"

if [ $os = mac ]; then programs="hello games/snake games/piano tests/words tests/files tests/beep tests/squad"; else programs="hello tests/words tests/files tests/squad"; fi
for program in $programs; do
  out="$work/$(basename $program)"
  sealed $yap $program.yap "$out" $target >/dev/null 2>&1 || fail "$program.yap builds sealed"
  sealed $yap $program.yap "$out.again" $target >/dev/null 2>&1
  cmp -s "$out" "$out.again" || fail "$program builds to the same bytes every time"
  if [ $os = mac ]; then
    codesign -v "$out" 2>/dev/null || fail "$program carries a valid signature"
    bad=$(otool -tv "$out" | grep -cE '\.long|invalid|undefined' || true)
    [ "$bad" = 0 ] || fail "Apple's disassembler decodes every instruction in $program"
    pass "$program: sealed build, same bytes twice, valid signature, $(otool -tv "$out" | tail -n +3 | wc -l | tr -d ' ') instructions all decoded by Apple's otool"
  else
    pass "$program: sealed build, same bytes twice, $(wc -c < "$out" | tr -d ' ') bytes"
  fi
done

[ "$("$work/hello")" = "$(printf 'wassup world\nno cap, these words became raw ARM64 bytes')" ] || fail "hello prints its two lines"
set +e
"$work/hello" >/dev/null; code=$?
"$work/words" >/dev/null 2>"$work/err"; trap_code=$?
"$work/files" tests/files.yap > "$work/files.out" 2>/dev/null; files_code=$?
set -e
[ $code = 7 ] || fail "hello exits with 7"
pass "hello prints its two lines and exits with 7"
[ $trap_code = 70 ] && grep -q 'yap: out of bounds' "$work/err" || fail "an out-of-bounds write is caught"
pass "an out-of-bounds write is caught: exit 70, yap: out of bounds"
[ $files_code = 70 ] && [ "$(head -1 "$work/files.out")" = "read 852 bytes, starts tape" ] || fail "files reads a file and its last write past a row is caught"
pass "files reads its 852-byte source, then its write past a row is caught: exit 70"
set +e
"$work/squad" > "$work/squad.out" 2>/dev/null; squad_code=$?
set -e
[ $squad_code = 0 ] && grep -q 'squad 8 tests 0 bad' "$work/squad.out" || fail "squads match the same work done one number at a time"
pass "squads, four numbers per vector instruction, match the same work done one number at a time: 8 tests, 0 bad"
sealed $yap tests/sugar.yap "$work/sugar" $target >/dev/null 2>&1 || fail "tests/sugar.yap builds sealed"
"$work/sugar" > "$work/sugar.out" 2>/dev/null && cmp -s "$work/sugar.out" tests/sugar.out || fail "expressions, blocks and print give the output in tests/sugar.out"
pass "x = a + b * 2, if/while/for/loop blocks, break, continue, print and names made on first use give tests/sugar.out: $(wc -l < tests/sugar.out | tr -d ' ') lines"
printf 'row r 4\nstash a\ndrop r 4 1\n' > "$work/past.yap"
set +e
$yap "$work/past.yap" "$work/past" $target >"$work/past.err" 2>&1; past=$?
set -e
[ $past != 0 ] && grep -q 'past the end' "$work/past.err" || fail "a constant index past the end is refused when building"
pass "a constant index past the end is refused when building, before the program ever runs"
$yap tests/endmark.yap "$work/endmark" $target >/dev/null 2>&1
set +e
(cd "$work" && ./endmark >/dev/null 2>&1); endmark_code=$?
set -e
[ $endmark_code = 70 ] || fail "a file name without its end marker is refused"
pass "a file name without its end marker is refused: exit 70"
if [ $os = mac ]; then
  codesign -dv "$work/hello" 2>&1 | grep -q runtime || fail "programs carry the hardened-runtime flag"
  pass "programs carry the hardened-runtime flag, so injected libraries are refused"
fi
echo "all checks passed on $(uname -s) $(uname -m)"
