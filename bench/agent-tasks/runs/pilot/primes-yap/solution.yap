tape name 64
tape out 64
row comp 10000001
stash got
stash n
stash i
stash j
stash k
stash c
stash cnt
stash at
arg name 1 got
set n 0
set i 0
vibe parse
if i >= got parsed
unpack c name i
and c 255
sub c 48
mul n 10
add n c
add i 1
slide parse
vibe parsed
set i 2
vibe outer
set k i
mul k i
if k >= n counting
grab c comp i
if c != 0 next
set j k
vibe inner
drop comp j 1
add j i
if j < n inner
vibe next
add i 1
slide outer
vibe counting
set cnt 0
set i 2
vibe count
if i >= n report
grab c comp i
if c != 0 skipc
add cnt 1
vibe skipc
add i 1
slide count
vibe report
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
