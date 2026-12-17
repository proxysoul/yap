-- count primes below N (N from 0 to 10000000), sieve of Eratosthenes
stash n
stash got
stash i
stash j
stash c
stash d
stash cnt
stash t
stash at
tape buf 32
tape out 32
tape sv 10000000
arg buf 1 got
if got = 0 usage
set n 0
set i 0
vibe parse
grab c buf i
if c < '0 parsed
if c > '9 parsed
sub c '0
mul n 10
add n c
add i 1
if i < got parse
vibe parsed
set cnt 0
if n < 3 report
set i 2
vibe outer
mul t i i
if t >= n sieved
grab d sv i
if d != 0 next_outer
mul j i i
vibe inner
if j >= n next_outer
drop sv j 1
add j i
slide inner
vibe next_outer
add i 1
slide outer
vibe sieved
set i 2
vibe count
if i >= n report
grab d sv i
if d != 0 skip_count
add cnt 1
vibe skip_count
add i 1
slide count
vibe report
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
vibe usage
yap usage: sol N
dip 1
