-- solution.yap: ROT13 of file IN written to file OUT
-- build: ./yap solution.yap sol   run: ./sol IN OUT
stash got
stash n
stash i
stash c
stash d
stash ok
tape inname 256
tape outname 256
tape inb 65536
arg inname 1 got
if got = 0 fail
arg outname 2 got
if got = 0 fail
slurp inb inname got
if got = 0xFFFFFFFF fail
set n got
set i 0
vibe loop
if i >= n write
grab c inb i
if c < 'A next
if c <= 'Z upper
if c < 'a next
if c > 'z next
set d c
sub d 'a
add d 13
if d < 26 lowerok
sub d 26
vibe lowerok
add d 'a
drop inb i d
slide next
vibe upper
set d c
sub d 'A
add d 13
if d < 26 upperok
sub d 26
vibe upperok
add d 'A
drop inb i d
vibe next
add i 1
slide loop
vibe write
dump inb n outname ok
if ok = 0 fail
dip 0
vibe fail
dip 1
