-- rot13: PROG IN OUT. Letters a-z and A-Z move 13 places; other bytes copied. Always exits 0 silently.
stash got
stash n
stash i
stash c
tape inname 4096
tape outname 4096
tape data 65536
arg inname 1 got
if got = 0 fin
slurp data inname got
if got = 0xFFFFFFFF fin
set n got
set i 0
vibe loop
if i >= n write
grab c data i
if c < 'A next
if c > 'z next
if c > 'Z lower
add c 13
if c < 91 up
sub c 26
vibe up
drop data i c
slide next
vibe lower
if c < 'a next
add c 13
if c < 123 low
sub c 26
vibe low
drop data i c
vibe next
add i 1
slide loop
vibe write
arg outname 2 got
if got = 0 fin
dump data n outname got
vibe fin
dip 0
