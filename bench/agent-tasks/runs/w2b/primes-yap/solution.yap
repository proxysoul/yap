-- prime counter: ./sol N prints how many primes are below N
stash got
stash n
stash i
stash j
stash c
stash cnt
stash t
stash at
tape buf 64
tape sv 10000001
tape out 32
arg buf 1 got
if got = 0 fail
set n 0
set i 0
vibe parse
if i >= got parsed
grab c buf i
sub c 48
mul n n 10 c
add i 1
slide parse
vibe parsed
if n < 2 zero
set i 2
vibe outer
mul t i i
if t >= n count
grab c sv i
if c != 0 nexti
mul j i i
vibe mark
if j >= n nexti
drop sv j 1
add j i
slide mark
vibe nexti
add i 1
slide outer
vibe count
set cnt 0
set i 2
vibe cl
if i >= n emit
grab c sv i
if c != 0 skip
add cnt 1
vibe skip
add i 1
slide cl
vibe emit
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
vibe zero
set cnt 0
slide emit
vibe fail
dip 1