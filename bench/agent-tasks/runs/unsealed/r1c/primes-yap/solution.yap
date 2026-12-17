-- prime count below N: sieve of Eratosthenes over one byte per number
tape name 256
tape flags 10000008
tape o 64
stash got
stash n
stash k
stash c
stash i
stash j
stash t
stash cnt
stash at
arg name 1 got
if got = 0 usage
set n 0
set k 0
vibe parse
grab c name k
if c < 48 usage
if c > 57 usage
mul n 10
sub c 48
add n c
add k 1
if k < got parse
if n > 10000000 usage
set cnt 0
if n < 3 emit
set i 2
vibe mark
set t i
mul t i
if t >= n count
grab c flags i
if c != 0 mark_next
set j t
vibe cross
drop flags j 1
add j i
if j < n cross
vibe mark_next
add i 1
slide mark
vibe count
set i 2
vibe cnt_loop
grab c flags i
if c != 0 cnt_skip
add cnt 1
vibe cnt_skip
add i 1
if i < n cnt_loop
vibe emit
set at 0
num o at cnt
ink o at \n
spill o at
dip 0
vibe usage
set at 0
ink o at usage: sol N\n
spill o at
dip 1
