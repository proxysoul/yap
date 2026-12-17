-- rot13: copy IN to OUT, rotating letters a-z and A-Z by 13
stash got
stash n
stash i
stash c
stash base
stash off
stash ok
tape inname 256
tape outname 256
tape data 60000
arg inname 1 got
if got = 0 fail
arg outname 2 got
if got = 0 fail
slurp data inname got
if got = 0xFFFFFFFF fail
set n got
set i 0
vibe loop
if i >= n write
grab c data i
if c < 'A next
if c > 'Z upper_or_lower
set base 'A
slide rot
vibe upper_or_lower
if c < 'a next
if c > 'z next
set base 'a
vibe rot
sub off c base
add off 13
if off < 26 store
sub off 26
vibe store
add c base off
drop data i c
vibe next
add i 1
slide loop
vibe write
dump data n outname ok
if ok = 0 fail
dip 0
vibe fail
dip 1