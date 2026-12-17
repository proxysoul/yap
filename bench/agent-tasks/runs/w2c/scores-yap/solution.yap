-- solution.yap: sums the scores of a name,score file and finds the best name
stash n
stash i
stash c
stash nl
stash sc
stash total
stash has
stash bs
stash bl
stash at
stash got
tape data 65536
tape name 32
tape fname 4096
tape bestn 32
tape out 128
arg fname 1 got
if got = 0 fail
slurp data fname got
if got = 0xFFFFFFFF fail
set n got
set i 0
vibe line
if i >= n finish
grab c data i
if c = 10 blank
if c = 13 blank
set nl 0
set sc 0
vibe nm
if i >= n finish
grab c data i
if c = 44 nmd
drop name nl c
add nl 1
add i 1
slide nm
vibe nmd
add i 1
vibe dig
if i >= n endnum
grab c data i
if c < 48 endnum
if c > 57 endnum
sub c 48
mul sc sc 10 c
add i 1
slide dig
vibe endnum
add total sc
if has = 0 upd
if sc > bs upd
slide skip
vibe upd
set has 1
set bs sc
set at 0
copy bestn at name 0 nl
set bl nl
vibe skip
if i >= n nextline
grab c data i
add i 1
if c != 10 skip
vibe nextline
slide line
vibe blank
add i 1
slide line
vibe finish
set at 0
ink out at total\s
num out at total
ink out at \n
if has = 0 none
ink out at best\s
copy out at bestn 0 bl
ink out at \n
slide print
vibe none
ink out at best\snone\n
vibe print
spill out at
dip 0
vibe fail
dip 1
