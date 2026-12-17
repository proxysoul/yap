-- rot13: ./yap solution.yap sol && ./sol IN OUT
stash n
stash i
stash c
stash t
stash got
stash ok
tape buf 65536
tape inname 256
tape outname 256
arg inname 1 got
arg outname 2 got
slurp buf inname got
if got = 0xFFFFFFFF quit
set n got
set i 0
vibe loop
if i >= n finish
grab c buf i
set t c
sub t 97
if t < 26 lower
set t c
sub t 65
if t < 26 upper
slide next
vibe lower
set t c
sub t 97
add t 13
mod t 26
add t 97
drop buf i t
slide next
vibe upper
set t c
sub t 65
add t 13
mod t 26
add t 65
drop buf i t
slide next
vibe next
add i 1
slide loop
vibe finish
dump buf n outname ok
dip 0
vibe quit
dip 0
