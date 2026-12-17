-- prime counter: PROG N prints how many primes are below N
tape inbuf 64
tape sieve 10000001
tape out 32
stash n
stash i
stash j
stash c
stash cnt
stash at
stash got
stash sq
stash v
arg inbuf 1 got
if got = 0 usage
set n 0
set i 0
vibe parse
if i >= got parsed
grab c inbuf i
if c < 48 usage
if c > 57 usage
sub c 48
mul n 10
add n c
add i 1
slide parse
vibe parsed
set i 0
vibe zero
if i >= n zeroed
drop sieve i 0
add i 1
slide zero
vibe zeroed
set i 2
vibe outer
set sq i
mul sq i
if sq >= n counting
grab v sieve i
if v != 0 next_i
set j sq
vibe mark
if j >= n next_i
drop sieve j 1
add j i
slide mark
vibe next_i
add i 1
slide outer
vibe counting
set cnt 0
set i 2
vibe count
if i >= n emit
grab v sieve i
if v != 0 skip
add cnt 1
vibe skip
add i 1
slide count
vibe emit
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
vibe usage
set at 0
ink out at usage: PROG N\n
spill out at
dip 1
