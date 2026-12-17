tape pcm 32768
stash i
stash phase
stash ph
stash s
amp
set i 0
vibe fill
add phase 42852281
set ph phase
shr ph 16
set s ph
shr s 3
drop pcm i s
add i 1
shr s 8
drop pcm i s
add i 1
if i < 26460 fill
yap beep
bump pcm 26460
nap 700
dip 0
