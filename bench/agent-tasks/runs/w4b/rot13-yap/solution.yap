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
if c < 'A next
if c > 'z next
if c > 'Z lowc
add c 13
if c > 'Z wrapu
drop data i c
slide next
vibe wrapu
sub c 26
drop data i c
slide next
vibe lowc
if c < 'a next
add c 13
if c > 'z wrapl
drop data i c
slide next
vibe wrapl
sub c 26
drop data i c
slide next
vibe next
add i 1
slide loop
vibe write
dump data n oname got
if got = 0 fail
dip 0
vibe fail
dip 1
