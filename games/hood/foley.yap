stash clip
stash seedVal
stash a
stash t
stash x
stash n
stash length
stash low
stash at
stash phase
stash overtone
stash pitch
stash noise
stash wave
stash weight
stash color
stash decay
tape pcm 352800
vibe sound
set n 0
set length 22050
set low 0
set pitch 31000000
set weight 19000
set color 30
set decay 65498
if clip = 0 launch
if clip = 1 collect
if clip = 2 solve
if clip = 3 impact
if clip = 4 pulse
if clip = 5 footfall
set pitch 87000000
set weight 12000
set decay 65432
set color 65
slide sample
vibe launch
set pitch 28000000
set decay 65441
set color 103
slide sample
vibe collect
set pitch 153000000
set decay 65514
set color 8
slide sample
vibe solve
set pitch 76600000
set decay 65520
set color 4
slide sample
vibe impact
set pitch 18500000
set decay 65477
set color 162
slide sample
vibe pulse
set pitch 114000000
set decay 65472
set weight 27000
set color 172
slide sample
vibe footfall
set pitch 10700000
set weight 6700
set decay 65450
set color 190
vibe sample
roll noise 65536
sub noise 32768
mul low 7
add low noise
sar low 3
add phase pitch
shr wave phase 15
sub wave 65536
abs wave
sub wave 32768
mul wave 80
mul x low color
add wave x
sar wave 8
mul wave weight
sar wave 15
push pcm at wave
shr wave 8
push pcm at wave
mul weight decay
shr weight 16
add n 1
if clip = 4 sweep
if clip = 0 rise
if clip != 2 advance
if n = 3100 note2
if n = 6300 note3
if n = 9300 note4
slide advance
vibe note2
set pitch 96500000
slide swell
vibe note3
set pitch 114700000
slide swell
vibe note4
set pitch 153000000
vibe swell
set weight 16500
slide advance
vibe sweep
if pitch < 12000000 advance
shr t pitch 10
sub pitch t
slide advance
vibe rise
add pitch 6500
vibe advance
if n < length sample
add clip 1
if clip < 7 sound
spill pcm at
dip
