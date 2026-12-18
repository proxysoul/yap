#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
case "$(uname -s)-$(uname -m)" in
  Linux-x86_64) host=./yap-linux ;;
  Linux-aarch64) host=./yap-linux-arm64 ;;
  *) host=./yap ;;
esac
yap=${YAP:-$host}
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
for f in yap.yap hello.yap games/*.yap games/hood/*.yap games/sparks/sparks.yap apps/*.yap tests/*.yap gpu/*.yap fw/*.yap bench/physics.yap experiments/defs/*.yap; do
  [ -f "$f" ] || continue
  for t in mac linux linux-arm64 windows; do
    if "$yap" "$f" "$work/out" $t >/dev/null 2>&1; then
      h=$(shasum -a 256 "$work/out" 2>/dev/null || sha256sum "$work/out")
      h=$(printf %s "$h" | cut -c1-16)
    else
      h=refused
    fi
    rm -f "$work/out"
    echo "$f $t $h"
  done
done
