use sites.yap
use relief.yap
row bx 6
row bz 6
row top 6
stash n
stash x
stash z
stash y
stash sx
stash sy
stash sz
stash yaw
stash id
stash at
stash t
stash r
stash j
stash a
tape layout 500000
set n 0
vibe terrain
mod pathX n 129
mul pathX 125
div pathZ n 129
mul pathZ 125
do ground
pack layout at relief
add n 1
if n < 16641 terrain
set n 0
vibe tree
roll x 44000
sub x 22000
roll z 44000
sub z 22000
set t x
abs t
if t > 8300 large
set t z
abs t
if t < 8450 tree
if z < 0x80000000 large
set t x
abs t
if t < 3100 tree
vibe large
roll sy 14600
add sy 7100
roll sx 4700
add sx 8800
set sz sx
set y 0
roll yaw 360
and id n 1
add id 4
do plant
set id 6
div sx sy 36
set sz sx
do plant
add n 1
if n < 232 tree
set n 0
vibe banksides
roll x 19000
sub x 9500
set z 8970
and t n 1
if t = 0 wall_dir
set z x
set x 8950
vibe wall_dir
and t n 2
if t = 0 wall_pos
if x = 8950 west
sub z 0 z
slide wall_pos
vibe west
sub x 0 x
vibe wall_pos
roll sx 3800
add sx 1800
roll sz 3100
add sz 2100
roll sy 4800
add sy 2600
if z < 0x80000000 rocks
set t x
abs t
if t > 6900 rocks
set sy 2100
vibe rocks
set y 0
set id 3
roll yaw 360
do plant
add n 1
if n < 82 banksides
set n 0
vibe grass
roll pathX 16000
roll pathZ 16000
do ground
sub x pathX 8000
sub z pathZ 8000
set y relief
sub y 23
roll yaw 360
roll r 870
add r 420
if edgeX < r trailbed
roll sx 1900
add sx 1240
set sy sx
set sz sx
set id 1
roll t 12
if t > 0 put
set id 0
div sx 3
set sz sx
set sy sx
slide put
vibe trailbed
roll r 16
if r != 1 grass
roll sx 155
add sx 43
shr sy sx 1
set sz sx
set id 2
vibe put
do plant
add n 1
if n < 2530 grass
do place
set n 0
vibe shelf
grab x bx n
grab z bz n
set pathX x
set pathZ z
do ground
sub x 8000
sub z 8000
grab sy top n
add sy 160
shr y sy 1
add y relief
sub y 160
set yaw 0
add id n 18
set sx 1740
set sz 1720
mul yaw n 63
do plant
set id 2
add yaw 112
set sx 1540
set sz 1500
mul sy 9
div sy 10
do plant
set j 0
vibe rubble
roll r 1350
sub r 675
add x r
roll t 2
mul t 1400
sub t 700
add z t
set y relief
roll sy 550
add sy 350
set sx 940
set sz 750
add id n j
mod id 6
add id 18
pick id 14 j = 0
div a sy 4
add y a
roll yaw 360
do plant
sub z t
sub x r
add j 1
if j < 5 rubble
add n 1
if n < 6 shelf
set n 0
vibe fallen
roll x 22500
sub x 11250
roll z 17800
sub z 9800
set t x
abs t
if t < 1990 fallen
set pathX x
add pathX 8000
set pathZ z
add pathZ 8000
set y 0
if pathX > 16000 rise_out
if pathZ > 16000 rise_out
do ground
set y relief
vibe rise_out
roll yaw 360
roll sx 460
add sx 180
set sz sx
shr sy sx 1
set id 2
do plant
add n 1
if n < 109 fallen
set n 0
vibe verge
roll x 28000
sub x 14000
roll z 24000
sub z 14000
set t x
abs t
if t > 7500 wild
set t z
abs t
if t < 8110 verge
vibe wild
set y 0
sub y 340
set id 0
roll sx 2300
add sx 2100
roll yaw 360
set sz sx
set sy sx
do plant
add n 1
if n < 174 verge
set n 0
vibe moss_banks
set id 16
mul x n 4700
sub x 7100
set z 0
sub z 8200
set y 0
set sx 5800
set sy 1900
set sz 3100
roll yaw 360
do plant
add n 1
if n < 4 moss_banks
set n 0
vibe ridges
set id 17
mul z n 4900
sub z 9800
set x 10900
set y 450
set sx 7250
set sy 5100
set sz 6850
roll yaw 360
do plant
sub x 0 x
roll yaw 360
do plant
add n 1
if n < 5 ridges
set n 0
vibe trunks
set id 15
set sx 1840
set sy 930
set sz 1400
set x 6950
mul z n 3600
sub z 5700
roll yaw 360
add pathX x 8000
add pathZ z 8000
do ground
add y relief 260
do plant
sub x 0 x
add pathX x 8000
do ground
add y relief 260
do plant
add n 1
if n < 4 trunks
spill layout at
dip
vibe plant
pack layout at id
pack layout at x
pack layout at y
pack layout at z
pack layout at sx
pack layout at sy
pack layout at sz
pack layout at yaw
done
