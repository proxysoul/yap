stash got
stash N
stash k
stash c
stash sq
stash i
stash j
stash f
stash cnt
stash at
tape name 256
tape out 64
tape sv 10000001
arg name 1 got
if got = 0 usage
set N 0
set k 0
vibe pr_digit
if k >= got pr_check
grab c name k
if c < 48 usage
if c > 57 usage
mul N 10
add N c
sub N 48
add k 1
slide pr_digit
vibe pr_check
if N > 10000000 usage
set i 2
vibe pr_outer
mul sq i i
if sq > N pr_count
grab f sv i
if f = 1 pr_next
set j sq
vibe pr_mark
if j >= N pr_next
drop sv j 1
add j i
slide pr_mark
vibe pr_next
add i 1
slide pr_outer
vibe pr_count
set cnt 0
set i 2
vibe pr_tally
if i >= N pr_out
grab f sv i
if f = 0 pr_hit
slide pr_skip
vibe pr_hit
add cnt 1
vibe pr_skip
add i 1
slide pr_tally
vibe pr_out
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
vibe usage
set at 0
ink out at usage: PROG N\n
spill out at
dip 2
