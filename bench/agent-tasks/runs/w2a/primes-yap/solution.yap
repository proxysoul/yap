-- solution.yap: count primes below N (Sieve of Eratosthenes), N from 0 to 10000000
-- build: ./yap solution.yap sol    run: ./sol N
stash got
stash n
stash i
stash c
stash cnt
stash at
stash p
stash j
stash sq
tape name 64
tape flags 10000001
tape out 64
arg name 1 got
if got = 0 fail
set n 0
set i 0
vibe parse
if i >= got parsed
grab c name i
sub c 48
mul n n 10 c
add i 1
slide parse
vibe parsed
set i 0
vibe clear
if i >= n cleared
drop flags i 0
add i 1
slide clear
vibe cleared
set p 2
vibe outer
if p >= n count_start
mul sq p p 0
if sq >= n count_start
grab c flags p
if c != 0 skip_p
set j sq
vibe mark
if j >= n skip_p
drop flags j 1
add j p
slide mark
vibe skip_p
add p 1
slide outer
vibe count_start
set cnt 0
set p 2
vibe cnt_loop
if p >= n print
grab c flags p
if c != 0 cnt_next
add cnt 1
vibe cnt_next
add p 1
slide cnt_loop
vibe print
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
vibe fail
dip 1
