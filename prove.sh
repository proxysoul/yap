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
sealed $yap tests/rules.yap "$work/rules" $target >/dev/null 2>&1 || fail "tests/rules.yap builds sealed"
"$work/rules" > "$work/rules.out" 2>/dev/null && cmp -s "$work/rules.out" tests/rules.out || fail "tables, shared values and rules give the output in tests/rules.out"
pass "tables, shared values and rules that run at start, every tick and at the end give tests/rules.out"
printf 'table pond 4 fish food\nrule eat tick pond writes food\n  fish -= 1\n' > "$work/unlisted.yap"
if $yap "$work/unlisted.yap" "$work/unlisted" $target 2>&1 | grep -q "the rule changes fish, so its writes must list it"; then pass "a rule that changes a column its writes do not list is refused when building"; else fail "a rule that changes a column its writes do not list is refused when building"; fi
sealed $yap tests/instead.yap "$work/instead" $target >/dev/null 2>&1 || fail "tests/instead.yap builds sealed"
"$work/instead" > "$work/instead.out" 2>/dev/null && cmp -s "$work/instead.out" tests/instead.out || fail "instead replaces a rule by its head or its name and gives tests/instead.out"
pass "instead replaces a rule by what it does or by its name, in the rule's place, and gives tests/instead.out"
sealed $yap tests/formula.yap "$work/formula" $target >/dev/null 2>&1 || fail "tests/formula.yap builds sealed"
"$work/formula" > "$work/formula.out" 2>/dev/null && cmp -s "$work/formula.out" tests/formula.out || fail "formulas shared by rules give tests/formula.out"
pass "a formula written once is used by several rules, inside conditions and inside other formulas, and gives tests/formula.out"
sealed $yap tests/tables.yap "$work/tables" $target >/dev/null 2>&1 || fail "tests/tables.yap builds sealed"
"$work/tables" > "$work/tables.out" 2>/dev/null && cmp -s "$work/tables.out" tests/tables.out || fail "rules reading and writing other tables by row give tests/tables.out"
pass "rules read and write any row of another table, as cell.heat[i], and give tests/tables.out"
(echo "cores 4"; grep -v '^--' tests/rules.yap) > "$work/cores.yap"
if [ "$target" = linux-arm64 ]; then
  if $yap "$work/cores.yap" "$work/cores" $target 2>&1 | grep -q "need macOS on Apple Silicon or Linux on x86-64"; then pass "cores is refused with a clear message when building for Linux arm64, which has no workers yet"; else fail "cores is refused with a clear message when building for Linux arm64"; fi
else
  sealed $yap "$work/cores.yap" "$work/cores" $target >/dev/null 2>&1 || fail "rules with cores 4 build"
  "$work/cores" > "$work/cores.out" 2>/dev/null && cmp -s "$work/cores.out" tests/rules.out || fail "rules on 4 cores give the same tests/rules.out"
  pass "rules on 4 cores (worker processes sharing the tables) give the same tests/rules.out as one core"
fi
printf 'table cell 8 heat\ntable probe 3 at\nrule bad tick probe writes at\n  cell.heat[at] = 1\n' > "$work/rowwrite.yap"
if $yap "$work/rowwrite.yap" "$work/rowwrite" $target 2>&1 | grep -q "the rule changes cell.heat, so its writes must list it"; then pass "a rule that writes another table's row without listing it is refused when building"; else fail "a rule that writes another table's row without listing it is refused when building"; fi
if [ $os = mac ]; then
  (cd games/sparks && sealed ../../$yap sparks.yap "$work/sparks" >/dev/null 2>&1) || fail "games/sparks builds"
  pass "games/sparks, a window program written only in tables, rules and formulas, builds: $(wc -c < "$work/sparks" | tr -d ' ') bytes"
fi
if $yap tests/instead.yap --rules fishing catch | grep -q "^rules.yap:14$"; then pass "--rules finds the rules that mention every word, with file and line"; else fail "--rules finds the rules that mention every word, with file and line"; fi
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
