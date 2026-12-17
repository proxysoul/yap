-- count primes below N (sieve of Eratosthenes, byte flags, 0 = candidate prime)
tape buf 64
tape sieve 10000008
tape out 32
stash got
stash n
stash i
stash j
stash c
stash cnt
stash sq
stash at
arg buf 1 got
if got = 0 usage
set n 0
set i 0
vibe digit
if i >= got parsed
grab c buf i
if c < 48 parsed
if c > 57 parsed
sub c 48
mul n 10
add n c
add i 1
slide digit
vibe parsed
set i 0
vibe clear
if i >= n clear_done
drop sieve i 0
add i 1
slide clear
vibe clear_done
set cnt 0
set i 2
vibe outer
if i >= n report
grab c sieve i
if c != 0 next
add cnt 1
if i >= 4000 next
set sq i
mul sq i
if sq >= n next
set j sq
vibe mark
if j >= n next
drop sieve j 1
add j i
slide mark
vibe next
add i 1
slide outer
vibe report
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
