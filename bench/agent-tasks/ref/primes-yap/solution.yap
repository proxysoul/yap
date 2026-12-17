tape s 10000001
tape a 32
tape out 32
stash n
stash got
stash i
stash c
stash j
stash k
stash at
arg a 1 got
set i 0
vibe parse
if i >= got parsed
grab c a i
sub c '0
mul n 10
add n c
add i 1
slide parse
vibe parsed
set c 0
set i 2
vibe outer
if i >= n fin
grab k s i
if k != 0 next
add c 1
if i >= 4096 next
mul j i i
vibe mark
if j >= n next
drop s j 1
add j i
slide mark
vibe next
add i 1
slide outer
vibe fin
set at 0
num out at c
ink out at \n
spill out at
dip 0
