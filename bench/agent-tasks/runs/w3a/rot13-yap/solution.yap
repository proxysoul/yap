-- solution.yap: ROT13 of file IN into file OUT. Usage: ./sol IN OUT
-- letters a-z and A-Z move 13 places, all other bytes copied unchanged
stash got
stash n
stash i
stash c
tape name 4096
tape data 65536
arg name 1 got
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
add c 13
if c <= 'Z keepU
sub c 26
vibe keepU
drop data i c
slide next
vibe lower
if c < 'a next
if c > 'z next
add c 13
if c <= 'z keepL
sub c 26
vibe keepL
drop data i c
vibe next
add i 1
slide loop
vibe write
arg name 2 got
if got = 0 fail
dump data n name got
dip 0
vibe fail
dip 1