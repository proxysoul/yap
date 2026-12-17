-- prime counter: ./sol N prints how many primes are below N (0..10000000)
tape arg 32
tape sieve 10000000
tape out 64
stash got
stash k
stash c
stash n
stash r
stash i
stash j
stash cnt
stash at
arg arg 1 got
if got = 0 usage
set n 0
set k 0
vibe digits
if k >= got parsed
grab c arg k
if c < '0 usage
if c > '9 usage
sub c '0
mul n 10
add n c
if n > 10000000 usage
add k 1
slide digits
vibe parsed
root r n
set i 2
vibe outer
if i > r count
grab c sieve i
if c != 0 nexti
set j i
mul j i
vibe mark
if j >= n nexti
drop sieve j 1
add j i
slide mark
vibe nexti
add i 1
slide outer
vibe count
set cnt 0
set i 2
vibe scan
if i >= n report
grab c sieve i
if c != 0 skipc
add cnt 1
vibe skipc
add i 1
slide scan
vibe report
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
vibe usage
set at 0
ink out at usage: sol N  (N is 0 to 10000000)\n
yell out at
dip 1
