-- rot13: ./sol IN OUT writes the ROT13 of IN to OUT, other bytes copied unchanged
tape src 65536
tape out 65536
tape inpath 1024
tape outpath 1024
stash i
stash c
stash n
stash at
stash got
stash ok
arg inpath 1 got
if got = 0 finish
arg outpath 2 got
if got = 0 finish
slurp src inpath n
if n = 0xFFFFFFFF finish
set at 0
set i 0
if n = 0 write
vibe loop
grab c src i
if c < 65 emit
if c <= 90 upper
if c < 97 emit
if c <= 122 lower
slide emit
vibe upper
add c 13
if c <= 90 emit
sub c 26
slide emit
vibe lower
add c 13
if c <= 122 emit
sub c 26
vibe emit
push out at c
add i 1
if i < n loop
vibe write
dump out at outpath ok
vibe finish
dip 0
