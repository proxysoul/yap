-- prime count below N: ./sol N prints how many primes p < N, then a newline
-- sieve of Eratosthenes, one byte per number, composite flag = 1
tape argv 32
tape comp 10000001
tape out 64
tape msg 64
stash got
stash ch
stash n
stash x
stash r
stash i
stash j
stash f
stash cnt
stash at
arg argv 1 got
if got = 0 usage
set n 0
set i 0
vibe parse
grab ch argv i
if ch = 0 parsed
sub ch '0
if ch >= 10 usage
mul n 10
add n ch
add i 1
slide parse
vibe parsed
set x n
sub x 1
root r x
set cnt 0
set i 2
vibe sieve
if i >= n count_out
grab f comp i
if f != 0 next
add cnt 1
if i > r next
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
vibe count_out
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
vibe usage
set at 0
ink msg at usage: sol N\n
spill msg at
dip 1