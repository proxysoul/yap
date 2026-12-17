-- count the primes below N: ./yap solution.yap sol && ./sol N
stash n
stash i
stash j
stash t
stash c
stash d
stash cnt
stash got
stash at
tape buf 32
tape out 32
tape sieve 10000000
arg buf 1 got
if got = 0 usage
set i 0
set n 0
do parse
set i 2
do sieveRun
set cnt 0
set i 2
do countRun
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
vibe usage
set at 0
ink out at usage: sol N\n
yell out at
dip 1
vibe parse
if i >= got parseDone
grab d buf i
sub d 48
if d >= 10 usage
mul n 10
add n d
add i 1
slide parse
vibe parseDone
done
vibe sieveRun
mul t i i
if t >= n sieveDone
grab c sieve i
if c != 0 sieveNext
mul j i i
vibe mark
if j >= n sieveNext
drop sieve j 1
add j i
slide mark
vibe sieveNext
add i 1
slide sieveRun
vibe sieveDone
done
vibe countRun
if i >= n countDone
grab c sieve i
if c != 0 countNext
add cnt 1
vibe countNext
add i 1
slide countRun
vibe countDone
done
