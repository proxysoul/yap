-- count primes below N (N from 0 to 10000000) with a sieve of Eratosthenes
tape argt 32
tape sv 10000000
tape out 64
stash n
stash lim
stash i
stash j
stash c
stash cnt
stash at
stash got
arg argt 1 got
if got = 0 usage
if got > 8 bad
set n 0
set i 0
vibe parse
grab c argt i
if c < 48 bad
if c > 57 bad
mul n 10
sub c 48
add n c
add i 1
if i < got parse
if n > 10000000 bad
root lim n
set i 2
vibe outer
if i > lim count_init
grab c sv i
if c != 0 next_i
mul j i i
vibe mark
if j >= n next_i
drop sv j 1
add j i
slide mark
vibe next_i
add i 1
slide outer
vibe count_init
set cnt 0
set i 2
vibe count
if i >= n report
grab c sv i
if c != 0 skip_c
add cnt 1
vibe skip_c
add i 1
slide count
vibe report
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
vibe usage
yap usage: ./sol N
dip 1
vibe bad
yap N must be a decimal number from 0 to 10000000
dip 1
