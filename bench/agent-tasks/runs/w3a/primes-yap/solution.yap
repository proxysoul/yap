-- solution.yap: prints how many primes are below N (N = 0..10000000)
-- builds with ./yap solution.yap sol, run ./sol N
stash got
stash n
stash i
stash c
stash d
stash k
stash cnt
stash j
stash at
tape name 64
tape sieve 10000001
tape out 32
arg name 1 got
if got = 0 usage
set n 0
set i 0
vibe digits
if i >= got parsed
grab c name i
if c < '0' parsed
if c > '9' parsed
sub c 48
mul n n 10 c
add i 1
slide digits
vibe parsed
set i 0
vibe clr
if i >= n clrdone
drop sieve i 0
add i 1
slide clr
vibe clrdone
set i 2
vibe outer
mul k i i
if k >= n count
grab c sieve i
if c != 0 nextouter
set j k
vibe inner
if j >= n nextouter
drop sieve j 1
add j i
slide inner
vibe nextouter
add i 1
slide outer
vibe count
set cnt 0
set i 2
vibe cl
if i >= n emit
grab c sieve i
if c != 0 skipc
add cnt 1
vibe skipc
add i 1
slide cl
vibe emit
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
vibe usage
dip 1
