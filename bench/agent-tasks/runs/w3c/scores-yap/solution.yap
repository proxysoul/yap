-- solution.yap: sums scores in FILE and prints the best name
-- usage: ./sol FILE  ->  total T / best NAME (first on tie); empty file -> total 0 / best none
stash n
stash i
stash c
stash ns
stash nl
stash v
stash total
stash hasb
stash bestv
stash bestS
stash bestL
stash at
stash got
tape fname 256
tape data 65536
tape out 64
arg fname 1 got
if got = 0 fail
slurp data fname got
if got = 0xFFFFFFFF fail
set n got
set total 0
set hasb 0
set i 0
vibe line
if i >= n finish
set ns i
vibe nm
if i >= n finish
grab c data i
if c = ',' comma
add i 1
slide nm
vibe comma
set nl i
sub nl ns
add i 1
set v 0
vibe dg
if i >= n gotnum
grab c data i
if c < '0 gotnum
if c > '9 gotnum
sub c '0
mul v v 10 c
add i 1
slide dg
vibe gotnum
add total v
if hasb = 0 take
if v > bestv take
slide skipline
vibe take
set bestv v
set bestS ns
set bestL nl
set hasb 1
vibe skipline
if i >= n line
grab c data i
add i 1
if c != 10 skipline
slide line
vibe finish
set at 0
ink out at total\s
num out at total
ink out at \n
ink out at best\s
if hasb = 0 none
copy out at data bestS bestL
ink out at \n
slide print
vibe none
ink out at none\n
vibe print
spill out at
dip 0
vibe fail
dip 1
