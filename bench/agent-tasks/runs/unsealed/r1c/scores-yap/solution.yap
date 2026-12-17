tape buf 32768
tape name 256
tape out 64
stash got
stash size
stash at
stash i
stash ls
stash nl
stash c
stash sc
stash total
stash bs
stash bstart
stash bl
stash have
arg name 1 got
if got = 0 nofile
slurp buf name size
if size = 0xFFFFFFFF nofile
set i 0
set total 0
set have 0
set bs 0
set bstart 0
set bl 0
vibe top
if i >= size fin
set ls i
set nl 0
set sc 0
vibe nm
if i >= size fin
grab c buf i
if c = 44 comma
add nl 1
add i 1
slide nm
vibe comma
add i 1
vibe dig
if i >= size skipnl
grab c buf i
if c < 48 skipnl
if c > 57 skipnl
sub c 48
mul sc 10
add sc c
add i 1
slide dig
vibe skipnl
if i >= size lined
grab c buf i
add i 1
if c != 10 skipnl
vibe lined
add total sc
if have = 0 upd
if sc > bs upd
slide top
vibe upd
set bs sc
set bstart ls
set bl nl
set have 1
slide top
vibe fin
set at 0
ink out at total\s
num out at total
ink out at \n
spill out at
set at 0
ink out at best\s
if have = 0 nonebest
copy out at buf bstart bl
ink out at \n
slide flush
vibe nonebest
ink out at none\n
vibe flush
spill out at
dip 0
vibe nofile
dip 2
