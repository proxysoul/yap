-- count the primes below N (N from arg 1, 0..10000000) with a sieve
stash got
stash n
stash i
stash j
stash c
stash cnt
stash sq
stash at
tape buf 32
tape sv 10000000
tape out 64
arg buf 1 got
if got = 0 fail
set n 0
set i 0
vibe parse
if i >= got pdone
grab c buf i
sub c '0
mul n n 10 c
add i 1
slide parse
vibe pdone
set i 2
vibe outer
mul sq i i 0
if sq >= n count
grab c sv i
if c != 0 onext
mul j i i 0
vibe mark
if j >= n onext
drop sv j 1
add j i
slide mark
vibe onext
add i 1
slide outer
vibe count
set cnt 0
set i 2
vibe cloop
if i >= n emit
grab c sv i
if c != 0 cskip
add cnt 1
vibe cskip
add i 1
slide cloop
vibe emit
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
vibe fail
dip 1
