#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
case "$(uname -s)-$(uname -m)" in
  Darwin-arm64) host=./yap; target=mac ;;
  Linux-x86_64) host=./yap-linux; target=linux ;;
  Linux-aarch64) host=./yap-linux-arm64; target=linux-arm64 ;;
  *) echo "no yap for $(uname -s) $(uname -m)"; exit 1 ;;
esac
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
build() { "$1" yap.yap "$2" "$3" >/dev/null 2>&1 || { echo "$1 could not build $2"; "$1" yap.yap "$2" "$3" 2>&1 | tail -3; exit 1; }; }
build "$host" "$work/stage1" $target
build "$work/stage1" "$work/stage2" $target
build "$work/stage2" "$work/stage3" $target
cmp -s "$work/stage2" "$work/stage3" || { echo "stage 2 and stage 3 differ: the new writer does not rebuild itself identically"; exit 1; }
for pair in mac:yap linux:yap-linux linux-arm64:yap-linux-arm64 windows:yap.exe; do
  build "$work/stage3" "$work/next" "${pair%%:*}"
  mv "$work/next" "${pair#*:}"
done
shasum -a 256 yap yap-linux yap-linux-arm64 yap.exe 2>/dev/null || sha256sum yap yap-linux yap-linux-arm64 yap.exe
