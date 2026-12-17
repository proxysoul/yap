tape px 1228800
stash x
stash y
stash i
stash c
stash ev
stash a
stash b
stash t
window 640 480 yap window test
set i 0
vibe fill
set c i
shr c 2
drop px i c
add i 1
if i < 1228800 fill
paint px
set t 0
vibe loop
feel ev a b
if ev = 0 idle
if ev = 9 bye
set i 0
ink px i \0
yap event
vibe idle
nap 16
add t 1
if t < 150 loop
vibe bye
dip 0
