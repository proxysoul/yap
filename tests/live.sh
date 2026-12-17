#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
./yap games/hood/hood.yap "$work/hood"
if otool -L "$work/hood" | grep -qi swift; then exit 1; fi
./yap tests/meter.yap "$work/meter"
"$work/meter" > "$work/hits"
./yap tests/meter.yap --hot "$work/hits" | grep '13x .*vibe sample'
if ./yap games/hood/court.yap --hot "$work/hits"; then exit 1; fi
python3 tests/court.py
