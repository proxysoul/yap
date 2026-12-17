-- solution.yap: sum name,score lines in FILE; print total and best name
-- build: ./yap solution.yap sol   run: ./sol FILE
stash got
stash n
stash i
stash c
stash ls
stash nl
stash sc
stash dig
stash tot
stash best
stash bs
stash bl
stash have
stash at
tape name 4096
tape data 65536
tape out 128
arg name 1 got
if got = 0 fail
slurp data name got
if got = 0xFFFFFFFF fail
set n got
set i 0
set tot 0
set best 0
set have 0
vibe eachline
if i >= n report
set ls i
set nl 0
set sc 0
vibe nm
if i >= n eol
grab c data i
if c = 44 sco
add nl 1
add i 1
slide nm
vibe sco
add i 1
vibe dg
if i >= n eol
grab c data i
if c = 10 eol
sub dig c 48
mul sc sc 10
add sc dig
add i 1
slide dg
vibe eol
add i 1
add tot sc
if have = 0 upd
if sc > best upd
slide eachline
vibe upd
set best sc
set bs ls
set bl nl
set have 1
slide eachline
vibe report
set at 0
ink out at total\s
num out at tot
ink out at \n
if have = 0 noname
ink out at best\s
copy out at data bs bl
ink out at \n
slide finish
vibe noname
ink out at best\snone\n
vibe finish
spill out at
dip 0
vibe fail
dip 1
