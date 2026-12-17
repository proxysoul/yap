tape inname 256
tape outname 256
tape buf 65536
stash got
stash n
stash i
stash c
stash ok
arg inname 1 got
if got = 0 usage
arg outname 2 got
if got = 0 usage
slurp buf inname n
if n = 0xFFFFFFFF usage
set i 0
vibe loop
if i >= n finish
grab c buf i
if c < 65 store
if c > 90 lower
sub c 65
add c 13
mod c 26
add c 65
slide store
vibe lower
if c < 97 store
if c > 122 store
sub c 97
add c 13
mod c 26
add c 97
vibe store
drop buf i c
add i 1
slide loop
vibe finish
dump buf n outname ok
if ok = 0 usage
dip 0
vibe usage
dip 1
