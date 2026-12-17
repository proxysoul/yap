-- rot13: ./sol IN OUT, letters rotate 13, other bytes unchanged
stash got
stash n
stash i
stash c
tape name 4096
tape data 65536
arg name 1 got
if got = 0 fail
slurp data name got
if got = 0xFFFFFFFF fail
set n got
set i 0
vibe loop
if i >= n write
grab c data i
if c < 'A' next
if c > 'z' next
if c <= 'Z' upper
if c < 'a' next
add c 13
if c <= 'z' store
sub c 26
slide store
vibe upper
add c 13
if c <= 'Z' store
sub c 26
vibe store
drop data i c
vibe next
add i 1
slide loop
vibe write
arg name 2 got
if got = 0 fail
dump data n name got
if got = 0 fail
dip 0
vibe fail
dip 1
