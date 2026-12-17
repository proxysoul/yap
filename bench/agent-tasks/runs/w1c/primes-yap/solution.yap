stash n
stash i
stash j
stash c
stash cnt
stash got
stash at
tape buf 32
tape s 10000001
tape out 32
arg buf 1 got
set n 0
set i 0
vibe parse
if i >= got pdone
grab c buf i
if c < 48 pdone
if c > 57 pdone
sub c 48
mul n 10
add n c
add i 1
slide parse
vibe pdone
set i 0
vibe init
if i >= n sieve
drop s i 0
add i 1
slide init
vibe sieve
set i 2
vibe outer
set j i
mul j i
if j >= n tally
grab c s i
if c != 0 nxt
set j i
mul j i
vibe mark
if j >= n nxt
drop s j 1
add j i
slide mark
vibe nxt
add i 1
slide outer
vibe tally
set i 2
set cnt 0
vibe cloop
if i >= n show
grab c s i
if c != 0 cskip
add cnt 1
vibe cskip
add i 1
slide cloop
vibe show
set at 0
num out at cnt
ink out at \n
spill out at
dip 0