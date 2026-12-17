-- ROT13 file filter: ./sol IN OUT
stash n
stash i
stash c
stash at
stash ok
stash gt
tape inname 4096
tape outname 4096
tape data 65536
tape out 65536
arg inname 1 gt
arg outname 2 gt
slurp data inname n
if n > 60000 bail
set i 0
set at 0
vibe loop
if i >= n fin
grab c data i
if c < 65 store
if c > 122 store
if c > 96 lower
if c > 90 store
if c > 77 uback
add c 13
slide store
vibe uback
sub c 13
slide store
vibe lower
if c > 109 lback
add c 13
slide store
vibe lback
sub c 13
vibe store
push out at c
add i 1
slide loop
vibe fin
dump out at outname ok
dip 0
vibe bail
dip 0
