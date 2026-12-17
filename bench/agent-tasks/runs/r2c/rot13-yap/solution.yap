-- solution.yap: ROT13 of file IN written to file OUT. usage: sol IN OUT
stash got
stash i
stash c
stash base
stash ok
tape inname 4096
tape outname 4096
tape buf 65536
arg inname 1 got
if got = 0 quit
arg outname 2 got
if got = 0 quit
slurp buf inname got
if got = 0xFFFFFFFF quit
set i 0
vibe loop
if i >= got finish
grab c buf i
if c < 65 skip
if c > 122 skip
if c > 90 lower
set base 65
slide rot
vibe lower
if c < 97 skip
set base 97
vibe rot
sub c base
add c 13
mod c 26
add c base
drop buf i c
vibe skip
add i 1
slide loop
vibe finish
dump buf got outname ok
vibe quit
dip 0
