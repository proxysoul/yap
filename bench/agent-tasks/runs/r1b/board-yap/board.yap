tape b 256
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
if got = 0 bad
set i 0
vibe vlp
if i >= 10 bad
grab x b i
if x = 0 vend
if x = 'X vnext
if x = 'O vnext
if x = '. vnext
vibe bad
yap invalid
dip 0
vibe vnext
add i 1
if i < 10 vlp
vibe vend
if i != 9 bad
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
vibe dscan
grab p b i
if p = '. nodot
add i 1
if i < 9 dscan
yap draw
dip 0
vibe nodot
yap none
dip 0
