-- solution.yap: count the primes below N (N from 0 to 10000000)
-- build ./yap solution.yap sol, run ./sol N
stash got
stash i
stash c
stash n
stash lim
stash p
stash q
stash j
stash cnt
stash f
stash k
stash at
tape name 64
tape sieve 10000000
tape out 64
arg name 1 got
if got = 0 bad
set n 0
set i 0
vibe parse
if i >= got parsed
grab c name i
if c < 48 bad
if c > 57 bad
sub c 48
mul n n 10 c
add i 1
slide parse
vibe parsed
set k 0
vibe clear
if k >= n cleared
drop sieve k 0
add k 1
slide clear
vibe cleared
set p 2
vibe outer
mul q p p 0
if q >= n outdone
grab f sieve p
if f != 0 nextp
set j q
vibe mark
if j >= n markdone
drop sieve j 1
add j p
slide mark
vibe markdone
vibe nextp
add p 1
slide outer
vibe outdone
set cnt 0
set k 2
vibe count
if k >= n printit
grab f sieve k
if f != 0 cskip
add cnt 1
vibe cskip
add k 1
slide count
vibe printit
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
vibe bad
dip 1
