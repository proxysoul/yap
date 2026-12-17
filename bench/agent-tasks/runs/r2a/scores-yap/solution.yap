-- solution: read name,score lines from FILE; print total and best name
stash got
stash i
stash ls
stash nl
stash inscore
stash sc
stash c
stash d
stash total
stash cnt
stash best
stash bl
stash at
tape name 256
tape buf 65536
tape bn 32
tape out 128
arg name 1 got
if got = 0 nofile
slurp buf name got
if got = 0xFFFFFFFF nofile
vibe loop
if i > got finish
if i = got eofc
grab c buf i
slide chk
vibe eofc
set c 10
vibe chk
if c = 10 eol
if c = 44 comma
if inscore = 0 tail
sub d c 48
if d >= 10 tail
mul sc 10
add sc d
vibe tail
add i 1
slide loop
vibe comma
if inscore = 1 tail
set inscore 1
sub nl i ls
slide tail
vibe eol
if inscore = 0 reset
add total sc
if cnt = 0 newbest
if sc > best newbest
slide counted
vibe newbest
set best sc
set at 0
copy bn at buf ls nl
set bl nl
vibe counted
add cnt 1
vibe reset
set inscore 0
set sc 0
set ls i
add ls 1
slide tail
vibe finish
set at 0
ink out at total\s
num out at total
ink out at \n
if cnt = 0 nonebest
ink out at best\s
copy out at bn 0 bl
ink out at \n
spill out at
dip 0
vibe nonebest
ink out at best\snone\n
spill out at
dip 0
vibe nofile
yap usage: sol FILE
dip 1
