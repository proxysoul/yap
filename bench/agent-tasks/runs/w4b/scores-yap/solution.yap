-- solution.yap: sums name,score lines and names the best scorer
tape name 4096
tape data 65536
tape out 64
stash got
stash n
stash i
stash c
stash ns
stash nl
stash v
stash total
stash best
stash bstart
stash blen
stash bset
stash at
arg name 1 got
if got = 0 fail
slurp data name got
if got = 0xFFFFFFFF fail
set n got
set i 0
set total 0
set bset 0
vibe line
if i >= n finish
set ns i
set nl 0
vibe scan
if i >= n finish
grab c data i
if c = 44 comma
add i 1
add nl 1
slide scan
vibe comma
add i 1
set v 0
vibe digit
if i >= n record
grab c data i
if c < 48 record
if c > 57 record
sub c 48
mul v v 10 c
add i 1
slide digit
vibe record
add total v
if bset = 0 keep
if v > best keep
vibe skipline
if i >= n line
grab c data i
add i 1
if c = 10 line
slide skipline
vibe keep
set best v
set bstart ns
set blen nl
set bset 1
slide skipline
vibe finish
set at 0
ink out at total\s
num out at total
ink out at \n
if bset = 0 none
ink out at best\s
copy out at data bstart blen
ink out at \n
spill out at
dip 0
vibe none
ink out at best\snone\n
spill out at
dip 0
vibe fail
dip 1
