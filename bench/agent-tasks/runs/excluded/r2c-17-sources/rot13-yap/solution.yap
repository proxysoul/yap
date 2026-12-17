-- rot13: PROG IN OUT. letters rotate 13 places, other bytes copied unchanged
tape inp 1024
tape outp 1024
tape buf 65536
stash got
stash n
stash i
stash c
stash ok
arg inp 1 got
if got = 0 fail
arg outp 2 got
if got = 0 fail
slurp buf inp n
if n = 0xFFFFFFFF fail
set i 0
vibe loop
if i >= n write
grab c buf i
if c < 65 next
if c > 122 next
if c <= 90 upper
if c < 97 next
add c 13
if c <= 122 store
sub c 26
slide store
vibe upper
add c 13
if c <= 90 store
sub c 26
vibe store
drop buf i c
vibe next
add i 1
slide loop
vibe write
dump buf n outp ok
if ok = 0 fail
dip 0
vibe fail
dip 1
