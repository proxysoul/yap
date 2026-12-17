-- solution.yap: ROT13 of file IN written to file OUT
-- build: ./yap solution.yap sol   run: ./sol IN OUT
stash got
stash n
stash i
stash c
tape iname 4096
tape oname 4096
tape data 65536
arg iname 1 got
if got = 0 fail
arg oname 2 got
if got = 0 fail
slurp data iname got
if got = 0xFFFFFFFF fail
set n got
set i 0
vibe loop
if i >= n write
grab c data i
if c < 'A nextc
if c > 'Z lower
add c 13
if c > 'Z upper
vibe store
drop data i c
slide nextc
vibe upper
sub c 26
slide store
vibe lower
if c < 'a nextc
if c > 'z nextc
add c 13
if c > 'z lowerw
drop data i c
slide nextc
vibe lowerw
sub c 26
drop data i c
vibe nextc
add i 1
slide loop
vibe write
dump data n oname got
dip 0
vibe fail
dip 1