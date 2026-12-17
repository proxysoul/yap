-- ROT13 filter: PROG IN OUT. Letters rotate 13 places, other bytes are copied unchanged.
tape inname 256
tape outname 256
tape buf 65536
stash n
stash i
stash c
stash got
arg inname 1 got
if got = 0 finish
arg outname 2 got
if got = 0 finish
slurp buf inname got
if got = 0xFFFFFFFF finish
set n got
set i 0
vibe loop
if i >= n dumpit
grab c buf i
if c < 65 advance
if c > 122 advance
if c < 91 upper
if c < 97 advance
slide lower
vibe upper
add c 13
if c < 91 store1
sub c 26
vibe store1
drop buf i c
slide advance
vibe lower
add c 13
if c < 123 store2
sub c 26
vibe store2
drop buf i c
vibe advance
add i 1
slide loop
vibe dumpit
dump buf n outname got
vibe finish
dip 0
