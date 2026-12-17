-- solution.yap: count primes below N (N up to 10000000) with a sieve of Eratosthenes
-- build: ./yap solution.yap sol    run: ./sol N
stash got
stash n
stash i
stash c
stash cnt
stash p
stash sq
stash j
stash at
tape arg 32
tape sieve 10000000
tape out 32
arg arg 1 got
if got = 0 fail
set n 0
set i 0
vibe digits
grab c arg i
if c = 0 parsed
sub c 48
mul n n 10 c
add i 1
slide digits
vibe parsed
set i 0
vibe zero
if i >= n zeroed
drop sieve i 0
add i 1
slide zero
vibe zeroed
set p 2
vibe outer
mul sq p p 0
if sq >= n count
grab c sieve p
if c != 0 nextp
set j sq
vibe inner
if j >= n nextp
drop sieve j 1
add j p
slide inner
vibe nextp
add p 1
slide outer
vibe count
set cnt 0
set i 2
vibe scan
if i >= n print
grab c sieve i
if c != 0 skip
add cnt 1
vibe skip
add i 1
slide scan
vibe print
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
vibe fail
dip 1
