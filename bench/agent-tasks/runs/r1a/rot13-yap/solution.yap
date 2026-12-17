-- ROT13 of IN written to OUT: letters rotate, other bytes copied unchanged
tape buf 65536
tape inp 1024
tape outp 1024
stash got
stash n
stash i
stash c
stash k
stash ok
arg inp 1 got
arg outp 2 got
slurp buf inp n
if n = 0xFFFFFFFF finish
set i 0
if n = 0 emit
vibe loop
grab c buf i
if c < 65 skip
if c > 122 skip
set k 65
if c < 91 rot
set k 97
if c < 97 skip
vibe rot
sub c k
add c 13
if c < 26 keep
sub c 26
vibe keep
add c k
drop buf i c
vibe skip
add i 1
if i < n loop
vibe emit
dump buf n outp ok
vibe finish
dip 0
