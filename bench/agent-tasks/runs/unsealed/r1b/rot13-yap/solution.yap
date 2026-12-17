tape src 4096
tape dst 4096
tape buf 65536
stash got
stash n
stash i
stash c
stash ok
arg src 1 got
if got = 0 quit
arg dst 2 got
if got = 0 quit
slurp buf src n
if n = 0xFFFFFFFF quit
set i 0
vibe loop
if i >= n write
grab c buf i
if c < 65 nextch
if c > 122 nextch
if c < 91 upper
if c < 97 nextch
add c 13
if c > 122 lw
slide store
vibe lw
sub c 26
slide store
vibe upper
add c 13
if c > 90 uw
slide store
vibe uw
sub c 26
vibe store
drop buf i c
vibe nextch
add i 1
slide loop
vibe write
dump buf n dst ok
vibe quit
dip 0
