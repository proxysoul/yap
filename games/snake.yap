tape screen 8192
tape keys 16
row body 512
row grid 384
stash x
stash y
stash dir
stash next
stash head
stash tail
stash len
stash cell
stash hc
stash t
stash i
stash j
stash k
stash at
stash got
stash score
stash food
seed
raw
yap \e[2J\e[?25l
set i 0
vibe init
set cell 202
add cell i
drop body i cell
drop grid cell 1
add i 1
if i < 3 init
set head 2
set tail 0
set len 3
set x 12
set y 8
set dir 1
set next 1
set score 0
vibe place
roll food 384
grab t grid food
if t != 0 place
drop grid food 2
vibe draw
grab hc body head
set at 0
ink screen at \e[H\e[1msnake\e[0m  score\s
num screen at score
ink screen at   wasd or arrows, q quits\e[K\n
ink screen at +------------------------------------------------+\n
set cell 0
set j 0
vibe line
ink screen at |
set i 0
vibe col
grab t grid cell
if cell = hc headcell
if t = 1 bodycell
if t = 2 foodcell
ink screen at \s\s
slide nextcell
vibe headcell
ink screen at \e[1;92m[]\e[0m
slide nextcell
vibe bodycell
ink screen at \e[32m[]\e[0m
slide nextcell
vibe foodcell
ink screen at \e[91m<>\e[0m
vibe nextcell
add cell 1
add i 1
if i < 24 col
ink screen at |\n
add j 1
if j < 16 line
ink screen at +------------------------------------------------+\n
spill screen at
nap 120
peep keys 16 got
set i 0
vibe key
if i >= got move
grab k keys i
add i 1
if k = 'q quit
if k = 3 quit
if k = 'w up
if k = 'A up
if k = 'd right
if k = 'C right
if k = 's down
if k = 'B down
if k = 'a left
if k = 'D left
slide key
vibe up
if dir = 2 key
set next 0
slide key
vibe right
if dir = 3 key
set next 1
slide key
vibe down
if dir = 0 key
set next 2
slide key
vibe left
if dir = 1 key
set next 3
slide key
vibe move
set dir next
if dir = 0 goup
if dir = 1 goright
if dir = 2 godown
sub x 1
slide moved
vibe goup
sub y 1
slide moved
vibe goright
add x 1
slide moved
vibe godown
add y 1
vibe moved
if x >= 24 over
if y >= 16 over
set cell y
mul cell 24
add cell x
grab t grid cell
if t = 2 eat
grab k body tail
drop grid k 0
add tail 1
mod tail 512
grab t grid cell
if t = 1 over
add head 1
mod head 512
drop body head cell
drop grid cell 1
slide draw
vibe eat
add score 1
add len 1
add head 1
mod head 512
drop body head cell
drop grid cell 1
if len = 384 over
slide place
vibe over
set at 0
ink screen at \e[20;1H\e[?25hgame over, score\s
num screen at score
ink screen at \n
spill screen at
dip 0
vibe quit
yap \e[20;1H\e[?25hlater
dip 0
