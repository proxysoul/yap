-- solution.yap: count primes below N (N from 0 to 10000000)
-- build: ./yap solution.yap sol && ./sol N
stash n
stash i
stash c
stash got
stash p
stash q
stash j
stash cnt
stash at
tape buf 64
tape comp 10000001
tape out 64
arg buf 1 got
if got = 0 usage
set i 0
vibe pl
grab c buf i
if c = 0 pdone
if c < 48 usage
if c > 57 usage
sub c 48
mul n n 10 c
add i 1
slide pl
vibe pdone
set p 2
vibe sieve
mul q p p
if q >= n tally
grab c comp p
if c != 0 nextp
set j q
vibe mark
if j >= n nextp
drop comp j 1
add j p
slide mark
vibe nextp
add p 1
slide sieve
vibe tally
set i 2
vibe loop
if i >= n fin
grab c comp i
if c != 0 skipc
add cnt 1
vibe skipc
add i 1
slide loop
vibe fin
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
vibe usage
set at 0
ink out at Usage:\sPROG\sN\n
yell out at
dip 1
