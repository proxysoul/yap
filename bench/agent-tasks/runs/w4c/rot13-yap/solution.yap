-- rot13.yap: build ./yap solution.yap sol, run ./sol IN OUT
-- writes the ROT13 of IN to OUT; letters move 13, other bytes copied
stash n
stash i
stash c
stash got
stash og
tape name 4096
tape oname 4096
tape data 60000
arg name 1 got
if got = 0 fail
slurp data name got
if got = 0xFFFFFFFF fail
set n got
set i 0
arg oname 2 og
if og = 0 fail
vibe loop
if i >= n write
grab c data i
if c < 'A next
if c > 'Z lower
if c > 'M upminus
add c 13
drop data i c
slide next
vibe upminus
sub c 13
drop data i c
slide next
vibe lower
if c < 'a next
if c > 'z next
if c > 'm lowminus
add c 13
drop data i c
slide next
vibe lowminus
sub c 13
drop data i c
vibe next
add i 1
slide loop
vibe write
dump data n oname got
dip 0
vibe fail
dip 1