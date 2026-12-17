-- PROG N: prints how many primes are below N (0 <= N <= 10000000), then a newline
tape argv 32
tape sv 10000000
tape out 32
stash n
stash got
stash i
stash j
stash c
stash d
stash cnt
stash at
arg argv 1 got
if got = 0 usage
set n 0
set i 0
vibe parse
if i >= got parsed
grab c argv i
if c < '0 usage
if c > '9 usage
mul n 10
sub c '0
add n c
if n > 10000000 usage
add i 1
slide parse
vibe parsed
set i 2
vibe outer
mul d i i
if d >= n tally
grab c sv i
if c != 0 next_outer
set j d
vibe mark
if j >= n next_outer
drop sv j 1
add j i
slide mark
vibe next_outer
add i 1
slide outer
vibe tally
set cnt 0
set i 2
vibe count_loop
if i >= n print_count
grab c sv i
if c != 0 count_skip
add cnt 1
vibe count_skip
add i 1
slide count_loop
vibe print_count
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
vibe usage
set at 0
ink out at usage: PROG N\n
yell out at
dip 1