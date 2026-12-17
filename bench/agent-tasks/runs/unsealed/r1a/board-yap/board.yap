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
stash j
stash dots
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
set dots 0
vibe charloop
grab c b j
if c = 'X charok
if c = 'O charok
if c = '. dotseen
if got = got invalid
vibe dotseen
set dots 1
vibe charok
add j 1
if j < 9 charloop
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
if dots = 0 drawout
yap none
dip 0
vibe drawout
yap draw
dip 0
vibe invalid
yap invalid
dip 0
