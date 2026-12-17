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
stash c
arg b 1 got
if got = 0 invalid
set i 0
vibe vloop
if i >= 9 vdone
grab c b i
if c = 'X vnext
if c = 'O vnext
if c = '. vnext
slide invalid
vibe vnext
add i 1
slide vloop
vibe vdone
grab c b 9
if c != 0 invalid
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
if i >= 9 isdraw
grab c b i
if c = '. nonedone
add i 1
slide dloop
vibe isdraw
yap draw
dip 0
vibe nonedone
yap none
dip 0
vibe invalid
yap invalid
dip 0
