-- solution.yap: ROT13 of file IN written to OUT. usage: ./sol IN OUT
tape name 256
tape back 256
tape buf 65536
stash got
stash i
stash c
stash ok
arg name 1 got
if got = 0 usage
arg back 2 got
if got = 0 usage
slurp buf name got
if got = 0xFFFFFFFF usage
set i 0
vibe loop
if i >= got fin
grab c buf i
if c < 65 keep
if c > 122 keep
if c > 90 lower
if c >= 78 minus
add c 13
slide keep
vibe minus
sub c 13
slide keep
vibe lower
if c < 97 keep
if c >= 110 minus
add c 13
slide keep
vibe keep
drop buf i c
add i 1
slide loop
vibe fin
dump buf got back ok
if ok = 0 usage
dip 0
vibe usage
dip 2
