-- count primes below N (N from argv 1) with a byte sieve of Eratosthenes
stash got
stash n
stash i
stash p
stash q
stash j
stash c
stash cnt
stash one
stash at
tape buf 32
tape out 64
tape sv 10000000
arg buf 1 got
if got = 0 fail
set n 0
set i 0
vibe pl
if i >= got pe
grab c buf i
sub c '0
mul n n 10 c
add i 1
slide pl
vibe pe
set one 1
set i 0
vibe cl
if i >= n ce
drop sv i 0
add i 1
slide cl
vibe ce
set p 2
vibe ol
mul q p p 0
if q >= n oe
grab c sv p
if c != 0 onx
set j q
vibe il
if j >= n onx
drop sv j one
add j p
slide il
vibe onx
add p 1
slide ol
vibe oe
set cnt 0
set i 2
vibe cl2
if i >= n ce2
grab c sv i
if c != 0 sk
add cnt 1
vibe sk
add i 1
slide cl2
vibe ce2
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
vibe fail
dip 1
