tape name 256
tape buf 32768
tape out 128
stash got
stash size
stash at
stash i
stash ls
stash nl
stash sc
stash c
stash total
stash best
stash bestS
stash bestL
stash hasB
arg name 1 got
if got = 0 nofile
slurp buf name size
if size = 0xFFFFFFFF nofile
set i 0
set total 0
set hasB 0
set best 0
vibe line
if i >= size report
set ls i
set nl 0
set sc 0
vibe name
if i >= size report
grab c buf i
if c = 44 comma
add nl 1
add i 1
slide name
vibe comma
add i 1
vibe digits
if i >= size scored
grab c buf i
if c < 48 scored
if c > 57 scored
mul sc 10
sub c 48
add sc c
add i 1
slide digits
vibe scored
add total sc
if hasB = 0 newbest
if sc > best newbest
slide skipnl
vibe newbest
set hasB 1
set best sc
set bestS ls
set bestL nl
vibe skipnl
if i >= size line
grab c buf i
add i 1
if c != 10 skipnl
slide line
vibe report
set at 0
ink out at total\s
num out at total
ink out at \n
ink out at best\s
if hasB = 0 nobest
copy out at buf bestS bestL
slide endl
vibe nobest
ink out at none
vibe endl
ink out at \n
spill out at
dip 0
vibe nofile
dip 1
