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
stash vk
stash vc
arg b 1 got
if got != 9 invalid
set vk 0
vibe vloop
if vk >= 9 vdone
grab vc b vk
if vc = 'X vnext
if vc = 'O vnext
if vc = '. vnext
slide invalid
vibe vnext
add vk 1
slide vloop
vibe vdone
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
set vk 0
vibe dloop
if vk >= 9 nodot
grab vc b vk
if vc = '. nonedot
add vk 1
slide dloop
vibe nodot
yap draw
dip 0
vibe nonedot
yap none
dip 0
vibe invalid
yap invalid
dip 0
