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
arg b 1 got
if got = 0 invalid
if got != 9 invalid
set i 0
vibe vchk
if i >= 9 vok
grab p b i
if p = 'X vnext
if p = 'O vnext
if p = '. vnext
slide invalid
vibe vnext
add i 1
slide vchk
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
vibe scan
if i >= 9 full
grab p b i
if p = '. blank
add i 1
slide scan
vibe full
yap draw
dip 0
vibe blank
yap none
dip 0
vibe invalid
yap invalid
dip 0
