-- count primes below N (N from 0 to 10000000) with a sieve of Eratosthenes
tape sv 10000002
tape buf 64
tape out 32
stash n
stash i
stash j
stash c
stash cnt
stash at
stash got
stash p
stash k
arg buf 1 got
if got = 0 badarg
set n 0
set i 0
vibe parse
if i >= got parsed
grab c buf i
if c < 48 badarg
if c > 57 badarg
sub c 48
mul n 10
add n c
if n > 10000000 badarg
add i 1
slide parse
vibe parsed
set k 0
vibe zero
if k >= n zeroed
drop sv k 0
add k 1
slide zero
vibe zeroed
set cnt 0
set i 2
vibe outer
if i >= n counted
grab p sv i
if p != 0 nexti
add cnt 1
if i > 3200 nexti
set j i
mul j i
vibe mark
if j >= n nexti
drop sv j 1
add j i
slide mark
vibe nexti
add i 1
slide outer
vibe counted
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
vibe badarg
yap usage: sol N   (0 <= N <= 10000000)
dip 1