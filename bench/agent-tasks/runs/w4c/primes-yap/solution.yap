-- solution.yap: count primes below N (PROG N), N = 0..10000000
-- Sieve of Eratosthenes over one byte per number; sv[x] = 1 when x is composite
stash got
stash n
stash k
stash c
stash i
stash j
stash sq
stash cnt
stash at
tape name 64
tape sv 10000000
tape out 32
arg name 1 got
if got = 0 fail
set n 0
set k 0
vibe parse
if k >= got parsed
grab c name k
sub c 48
mul n n 10 0
add n c
add k 1
slide parse
vibe parsed
set i 2
vibe outer
mul sq i i 0
if sq >= n tally
grab c sv i
if c != 0 onext
set j sq
vibe inner
if j >= n onext
drop sv j 1
add j i
slide inner
vibe onext
add i 1
slide outer
vibe tally
set cnt 0
set i 2
vibe count
if i >= n report
grab c sv i
if c != 0 skip
add cnt 1
vibe skip
add i 1
slide count
vibe report
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
vibe fail
dip 1
