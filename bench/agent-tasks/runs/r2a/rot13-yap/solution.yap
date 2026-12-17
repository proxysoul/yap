-- rot13: ./sol IN OUT writes the ROT13 of IN to OUT, prints nothing
tape inname 512
tape outname 512
tape buf 65536
stash la
stash sz
stash i
stash c
stash ok
arg inname 1 la
if la = 0 finish
arg outname 2 la
if la = 0 finish
slurp buf inname sz
if sz = 0xFFFFFFFF finish
set i 0
vibe loop
if i >= sz finish_write
grab c buf i
if c < 65 next
if c > 122 next
if c > 96 lower
if c > 90 next
add c 13
if c < 91 store_up
sub c 26
vibe store_up
drop buf i c
slide next
vibe lower
add c 13
if c < 123 store_lo
sub c 26
vibe store_lo
drop buf i c
vibe next
add i 1
slide loop
vibe finish_write
dump buf sz outname ok
vibe finish
dip 0
