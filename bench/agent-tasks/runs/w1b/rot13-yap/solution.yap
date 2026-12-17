-- rot13 IN OUT: letters rotate 13, other bytes copied unchanged
stash i
stash n
stash c
stash got
stash ok
tape inname 256
tape outname 256
tape buf 60001
arg inname 1 got
if got = 0 fail
arg outname 2 got
if got = 0 fail
slurp buf inname got
if got = 0xFFFFFFFF fail
set n got
set i 0
vibe loop
if i >= n finish
grab c buf i
if c < 65 next
if c > 90 low
add c 13
if c > 90 wrap
slide store
vibe wrap
sub c 26
slide store
vibe low
if c < 97 next
if c > 122 next
add c 13
if c > 122 wrap2
slide store
vibe wrap2
sub c 26
vibe store
drop buf i c
vibe next
add i 1
slide loop
vibe finish
dump buf n outname ok
dip 0
vibe fail
dip 1
