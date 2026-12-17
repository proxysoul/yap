-- count primes below N (sieve of Eratosthenes), N in 0..10000000
tape av 64
tape out 32
tape sv 10000001
stash got
stash n
stash nd
stash i
stash j
stash c
stash cnt
stash at
arg av 1 got
if got = 0 usage
set n 0
set nd 0
set i 0
vibe digits
if i >= got parsed
grab c av i
if c < '0 usage
if c > '9 usage
sub c '0
mul n 10
add n c
add i 1
add nd 1
slide digits
vibe parsed
if nd = 0 usage
if n > 10000000 usage
set i 2
vibe outer
mul j i i
if j >= n count
grab c sv i
if c != 0 next_i
vibe mark
if j >= n next_i
drop sv j 1
add j i
slide mark
vibe next_i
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
vibe usage
set at 0
ink out at usage:\sPROG\sN\n
spill out at
dip 1
done
