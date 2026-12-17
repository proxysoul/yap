-- solution.yap: count primes below N (N = 0..10000000), sieve of Eratosthenes
stash n
stash got
stash i
stash j
stash sq
stash cnt
stash c
stash at
tape buf 16
tape sieve 10000000
tape out 32
arg buf 1 got
set n 0
set i 0
vibe rd
if i >= got parsed
grab c buf i
if c < 48 parsed
if c >= 58 parsed
sub c 48
mul n n 10 c
add i 1
slide rd
vibe parsed
set i 2
vibe outer
mul sq i i
if sq >= n endouter
grab c sieve i
if c != 0 skipi
set j sq
vibe inner
if j >= n skipi
drop sieve j 1
add j i
slide inner
vibe skipi
add i 1
slide outer
vibe endouter
set cnt 0
set i 2
vibe count
if i >= n finish
grab c sieve i
if c != 0 next
add cnt 1
vibe next
add i 1
slide count
vibe finish
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
