-- solution.yap: count primes below N (PROG N, 0 <= N <= 10000000)
-- build: ./yap solution.yap sol   run: ./sol N
tape s 64
tape comp 10000000
tape out 64
stash n
stash got
stash i
stash c
stash count
stash lim
stash j
stash at
arg s 1 got
if got = 0 usage
set n 0
set i 0
vibe digits
if i >= got parsed
grab c s i
if c < '0 usage
if c > '9 usage
sub c '0
mul n 10
add n c
if n > 10000000 usage
add i 1
slide digits
vibe parsed
set count 0
set lim 0
root lim n
set i 2
vibe sieve
if i >= n print
grab c comp i
if c != 0 next
add count 1
if i > lim next
set j i
mul j i
vibe mark
if j >= n next
drop comp j 1
add j i
slide mark
vibe next
add i 1
slide sieve
vibe print
set at 0
num out at count
ink out at \n
spill out at
dip 0
vibe usage
set at 0
ink out at usage:\ssol\sN\n
yell out at
dip 1
done