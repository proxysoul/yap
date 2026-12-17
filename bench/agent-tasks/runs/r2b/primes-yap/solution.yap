-- primes.yap: prints how many primes are below N (N from 0 to 10000000)
tape sieve 10000001
tape name 32
tape out 64
stash got
stash n
stash c
stash i
stash j
stash sq
stash cnt
stash at
arg name 1 got
if got = 0 usage
set n 0
set i 0
vibe parse
if i >= got parsed
grab c name i
if c < '0 bad
if c > '9 bad
mul n 10
sub c '0
add n c
add i 1
slide parse
vibe parsed
if n > 10000000 bad
set i 2
vibe sv_outer
set sq i
mul sq i
if sq >= n sv_count
grab c sieve i
if c != 0 sv_next
set j sq
vibe sv_inner
if j >= n sv_next
drop sieve j 1
add j i
slide sv_inner
vibe sv_next
add i 1
slide sv_outer
vibe sv_count
set cnt 0
set i 2
vibe cnt_loop
if i >= n cnt_done
grab c sieve i
if c != 0 cnt_skip
add cnt 1
vibe cnt_skip
add i 1
slide cnt_loop
vibe cnt_done
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
vibe usage
yap usage: sol N
dip 1
vibe bad
yap error: N must be a decimal number from 0 to 10000000
dip 1