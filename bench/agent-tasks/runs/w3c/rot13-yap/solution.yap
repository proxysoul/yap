-- rot13.yap: build ./yap solution.yap sol, run ./sol IN OUT
-- writes ROT13 of IN to OUT; letters move 13 places, other bytes copied
stash got
stash n
stash i
stash c
stash ok
tape name 4096
tape oname 4096
tape data 65536
arg name 1 got
if got = 0 fail
arg oname 2 got
if got = 0 fail
slurp data name got
if got = 0xFFFFFFFF fail
set n got
set i 0
vibe loop
if i >= n write
grab c data i
if c < 'A next
if c > 'Z lower
if c > 'M upsub
add c 13
drop data i c
slide next
vibe upsub
sub c 13
drop data i c
slide next
vibe lower
if c < 'a next
if c > 'z next
if c > 'm lowsub
add c 13
drop data i c
slide next
vibe lowsub
sub c 13
drop data i c
slide next
vibe next
add i 1
slide loop
vibe write
dump data n oname ok
if ok = 0 fail
dip 0
vibe fail
dip 1
