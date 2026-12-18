#!/bin/sh
set -eu
cd "$(dirname "$0")/../.."
host=${1:?usage: experiments/battle/run.sh you@windows-pc}
pkg=$(mktemp -d)
trap 'rm -rf "$pkg" "$pkg.tgz" "$pkg.sh"' EXIT
./yap yap.yap "$pkg/yap-linux" linux >/dev/null
cp games/battle/units.yap experiments/battle/*.cpp experiments/battle/common.hpp experiments/battle/bench.py "$pkg/"
for c in 1 8 16; do sed "s/^cores .*/cores $c/" games/battle/battle.yap > "$pkg/battle$c.yap"; done
curl -fsSL https://raw.githubusercontent.com/skypjack/entt/master/single_include/entt/entt.hpp -o "$pkg/entt.hpp"
curl -fsSL https://raw.githubusercontent.com/SanderMertens/flecs/master/distr/flecs.c -o "$pkg/flecs.c"
curl -fsSL https://raw.githubusercontent.com/SanderMertens/flecs/master/distr/flecs.h -o "$pkg/flecs.h"
sed -i.bak 's#<entt/entt.hpp>#"entt.hpp"#' "$pkg/entt.cpp" "$pkg/entt_group.cpp"
rm -f "$pkg"/*.bak
COPYFILE_DISABLE=1 tar czf "$pkg.tgz" -C "$pkg" .
printf '#!/bin/sh\nset -eu\nsrc=$(dirname "$0")\nrm -rf ~/yb && mkdir -p ~/yb && cd ~/yb && tar xzf "$src/yapbench.tgz" 2>/dev/null && chmod +x yap-linux && python3 bench.py >&2 && cat results.json\n' > "$pkg.sh"
home=$(ssh ${YAP_SSH_OPTS:-} "$host" 'Write-Output $env:USERPROFILE' | tr -d '\r' | tr '\\' '/')
scp -q ${YAP_SSH_OPTS:-} "$pkg.tgz" "$host:$home/yapbench.tgz"
scp -q ${YAP_SSH_OPTS:-} "$pkg.sh" "$host:$home/yapbench.sh"
ssh ${YAP_SSH_OPTS:-} "$host" 'wsl -e sh /mnt/c/Users/$env:USERNAME/yapbench.sh' > "$pkg.json"
mv "$pkg.json" experiments/battle/results.json
python3 -c "import json; d=json.load(open('experiments/battle/results.json')); print(d['outputs']); [print(r) for r in d['rows']]"
