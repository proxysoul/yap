tape name 256
tape buf 1048576
tape out 64
stash got
stash at
stash c
stash i
stash ph
stash ns
stash nl
stash sc
stash tot
stash has
stash bsc
stash bns
stash bnl
arg name 1 got
if got = 0 nofile
slurp buf name got
if got = 0xFFFFFFFF nofile
set i 0
set ph 0
set ns 0
set nl 0
set sc 0
set tot 0
set has 0
set bsc 0
set bns 0
set bnl 0
vibe loop
if i >= got atend
grab c buf i
if ph = 1 score
if c = 44 comma
if c = 10 eol
add nl 1
slide next
vibe comma
set ph 1
slide next
vibe score
if c = 10 finish
if c < 48 next
if c > 57 next
mul sc 10
add sc c
sub sc 48
slide next
vibe eol
set nl 0
set sc 0
set ns i
add ns 1
slide next
vibe finish
add tot sc
if has = 0 newbest
if sc > bsc newbest
slide afterrec
vibe newbest
set has 1
set bsc sc
set bns ns
set bnl nl
vibe afterrec
set ph 0
set nl 0
set sc 0
set ns i
add ns 1
slide next
vibe next
add i 1
slide loop
vibe atend
if ph != 1 emit
slide finish
vibe emit
set at 0
ink out at total\s
num out at tot
ink out at \n
spill out at
if has = 0 nonebest
set at 0
ink out at best\s
spill out at
set at 0
copy out at buf bns bnl
set at bnl
ink out at \n
spill out at
dip 0
vibe nonebest
set at 0
ink out at best\snone\n
spill out at
dip 0
vibe nofile
set at 0
ink out at yap no file\n
spill out at
dip 2
