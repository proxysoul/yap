-- count primes below N with a sieve of Eratosthenes; usage: sol N
tape argb 64
tape out 64
tape sieve 10000000
stash got
stash n
stash i
stash d
stash p
stash j
stash cnt
stash at
arg argb 1 got
if got = 0 usage
set n 0
set i 0
vibe parse
if i >= got parsed
grab d argb i
sub d 48
mul n 10
add n d
add i 1
slide parse
vibe parsed
set i 2
vibe outer
set p i
mul p i
if p >= n count
grab d sieve i
if d != 0 nextouter
set j p
vibe mark
if j >= n nextouter
drop sieve j 1
add j i
slide mark
vibe nextouter
add i 1
slide outer
vibe count
set cnt 0
set i 2
vibe cloop
if i >= n emit
grab d sieve i
if d != 0 skipc
add cnt 1
vibe skipc
add i 1
slide cloop
vibe emit
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
vibe usage
set at 0
ink out at usage: sol N\n
spill out at
dip 1
