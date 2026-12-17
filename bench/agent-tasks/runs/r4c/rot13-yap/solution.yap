-- rot13: ./sol IN OUT writes the ROT13 of IN to OUT, other bytes unchanged
tape inname 256
tape outname 256
tape src 65536
stash got
stash n
stash i
stash c
stash t
stash base
arg inname 1 got
if got = 0 finish
arg outname 2 got
if got = 0 finish
slurp src inname n
if n = 0xFFFFFFFF finish
set i 0
vibe loop
if i >= n write
grab c src i
if c < 'A skip
if c <= 'Z upper
if c < 'a skip
if c > 'z skip
set base 'a
slide rot
vibe upper
set base 'A
vibe rot
set t c
sub t base
add t 13
mod t 26
add t base
drop src i t
vibe skip
add i 1
slide loop
vibe write
dump src n outname got
vibe finish
dip 0
