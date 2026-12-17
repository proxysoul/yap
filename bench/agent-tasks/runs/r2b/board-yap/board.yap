tape b 4096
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
stash ch
arg b 1 got
if got != 9 vinvalid
set i 0
vibe vcheck
if i >= 9 vok
grab ch b i
if ch = 'X vnext
if ch = 'O vnext
if ch = '. vnext
slide vinvalid
vibe vnext
add i 1
slide vcheck
vibe vinvalid
yap invalid
dip 0
vibe vok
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
set i 0
vibe dloop
if i >= 9 ddraw
grab ch b i
if ch = '. nonefree
add i 1
slide dloop
vibe ddraw
yap draw
dip 0
vibe nonefree
yap none
dip 0
