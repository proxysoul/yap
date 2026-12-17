stash got
stash n
stash i
stash c
stash ns
stash nl
stash score
stash total
stash best
stash bestok
stash bestns
stash bestnl
stash at
tape name 4096
tape data 65536
tape out 64
arg name 1 got
if got = 0 fail
slurp data name got
if got = 0xFFFFFFFF fail
set n got
set i 0
set total 0
set bestok 0
vibe lineloop
if i >= n finish
set ns i
set nl 0
set score 0
vibe nameloop
if i >= n record
grab c data i
if c = 44 scoreloop
add nl 1
add i 1
slide nameloop
vibe scoreloop
add i 1
vibe digitloop
if i >= n record
grab c data i
if c < 48 record
if c > 57 record
sub c 48
mul score 10
add score c
add i 1
slide digitloop
vibe record
add total score
if bestok = 0 setbest
if score <= best skipbest
vibe setbest
set best score
set bestns ns
set bestnl nl
set bestok 1
vibe skipbest
vibe skipnl
if i >= n finish
grab c data i
add i 1
if c = 10 lineloop
slide skipnl
vibe finish
ink out at total\s
num out at total
ink out at \n
if bestok = 0 nobest
ink out at best\s
copy out at data bestns bestnl
ink out at \n
slide emit
vibe nobest
ink out at best\snone\n
vibe emit
spill out at
dip 0
vibe fail
dip 1
