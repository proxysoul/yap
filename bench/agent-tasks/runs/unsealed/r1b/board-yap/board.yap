tape b 64
row w 24
stash got
stash at
stash i
stash x
stash y
stash z
stash p
stash q
stash r
stash j
stash k
stash c
arg b 1 got
set at 0
push w at 0
push w at 1
push w at 2
push w at 3
push w at 4
push w at 5
push w at 6
push w at 7
push w at 8
push w at 0
push w at 3
push w at 6
push w at 1
push w at 4
push w at 7
push w at 2
push w at 5
push w at 8
push w at 0
push w at 4
push w at 8
push w at 2
push w at 4
push w at 6
if got != 9 invalid
set j 0
vibe vcheck
grab c b j
if c = '. vnext
if c = 'X vnext
if c = 'O vnext
yap invalid
dip 0
vibe vnext
add j 1
if j < 9 vcheck
set i 0
vibe check
if i >= 24 nowin
grab x w i
add i 1
grab y w i
add i 1
grab z w i
add i 1
grab p b x
grab q b y
grab r b z
if p = '. check
if p != q check
if p != r check
if p = 'X xwins
yap O wins
dip 0
vibe xwins
yap X wins
dip 0
vibe nowin
set k 0
vibe scan
grab c b k
if c = '. none_out
add k 1
if k < 9 scan
yap draw
dip 0
vibe none_out
yap none
dip 0
vibe invalid
yap invalid
dip 0
