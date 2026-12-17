-- ROT13 of file IN written to file OUT: usage PROG IN OUT
stash n
stash i
stash c
stash got
tape data 60000
tape outb 60000
tape inname 256
tape outname 256
arg inname 1 got
arg outname 2 got
slurp data inname got
if got = 0xFFFFFFFF zero
set n got
slide go
vibe zero
set n 0
vibe go
vibe loop
if i >= n fin
grab c data i
if c < 65 st
if c > 122 st
if c < 91 up
if c < 97 st
add c 13
if c < 123 st
sub c 26
slide st
vibe up
add c 13
if c < 91 st
sub c 26
vibe st
drop outb i c
add i 1
slide loop
vibe fin
dump outb n outname got
dip 0
