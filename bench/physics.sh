#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT
./yap bench/physics.yap "$T/yap"
clang++ -O2 -o "$T/cpp" bench/physics.cpp
clang++ -O2 -DHARDWARE_ROOT -o "$T/hardware" bench/physics.cpp
clang++ -O2 -DHARDWARE_ROOT -DSQUARED_LIMITS -o "$T/tuned" bench/physics.cpp
clang++ -O3 -DHARDWARE_ROOT -DSQUARED_LIMITS -o "$T/tuned3" bench/physics.cpp
python3 bench/physics.py "$T"
uv run --quiet --with tiktoken python3 -c "
import tiktoken;e=tiktoken.get_encoding('o200k_base')
for f in ['bench/physics.yap','bench/physics.cpp']:
  t=open(f).read();print(f,'lines='+str(len(t.splitlines())),'tokens='+str(len(e.encode(t))))"
