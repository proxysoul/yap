-- ROT13 filter: ./sol IN OUT
-- letters rotate 13 places, every other byte is copied unchanged
tape inname 256
tape outname 256
tape buf 65536
tape out 65536
stash got
stash n
stash i
stash o
stash c
stash ok
arg inname 1 got
if got = 0 quit
arg outname 2 got
if got = 0 quit
slurp buf inname got
if got = 0xFFFFFFFF quit
set n got
set i 0
set o 0
vibe loop
if i >= n finish
grab c buf i
if c < 65 store
if c > 122 store
if c > 90 lower
sub c 65
add c 13
mod c 26
add c 65
slide store
vibe lower
if c < 97 store
sub c 97
add c 13
mod c 26
add c 97
vibe store
push out o c
add i 1
slide loop
vibe finish
dump out o outname ok
vibe quit
dip 0