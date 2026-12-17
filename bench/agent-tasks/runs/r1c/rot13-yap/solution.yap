-- rot13: reads IN, writes ROT13(IN) to OUT; letters rotate, other bytes copied
tape buf 65536
tape inp 4096
tape outp 4096
stash got
stash n
stash i
stash c
stash ok
arg inp 1 got
if got = 0 rot_finish
arg outp 2 got
if got = 0 rot_finish
slurp buf inp n
if n = 0xFFFFFFFF rot_finish
set i 0
vibe rot_loop
if i >= n rot_write
grab c buf i
if c < 65 rot_next
if c > 122 rot_next
if c > 96 rot_lower
if c > 90 rot_next
add c 13
if c < 91 rot_store
sub c 26
slide rot_store
vibe rot_lower
add c 13
if c < 123 rot_store
sub c 26
vibe rot_store
drop buf i c
vibe rot_next
add i 1
slide rot_loop
vibe rot_write
dump buf n outp ok
vibe rot_finish
dip 0
