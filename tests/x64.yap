stash n
stash a
stash b
stash at
row r 8
tape t 64
set n 0
vibe loop
add n 1
drop r n n
if n < 7 loop
set a 0
set b 0
vibe sum
grab at r b
add a at
add b 1
if b < 8 sum
do twice
set at 0
ink t at sum=
num t at a
ink t at \n
spill t at
set b 100
div b 7
mul b 3
xor b 5
set at 0
ink t at calc=
num t at b
ink t at \n
spill t at
yap ayo
dip 3
vibe twice
mul a 2
done
