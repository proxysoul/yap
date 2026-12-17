use ledges.yap
use motion.yap
use contact.yap
use relief.yap
tape key 2
tape pointer 9
stash mx
stash my
stash pitch
stash yawFraction
stash encodedKeys
tape packet 2048
tape snapshot 428
stash yaw
stash phase
stash heading
stash duck
stash zoom
stash stepClock
stash recover
stash springOff
stash previousMode
stash oldHeight
stash lastDelta
stash sway
stash reach
stash floorStep
stash leftArm
stash leftElbow
stash rightArm
stash rightElbow
stash leftLeg
stash leftKnee
stash rightLeg
stash rightKnee
stash tilt
stash hipRoll
stash hipShift
stash hipDrop
stash axisX
stash axisZ
stash angle
stash side
stash forward
stash across
stash origX
stash origZ
stash ix
stash ix2
stash drag
stash stiff
stash vv
stash dd
stash strideAngle
stash b
stash impulse
stash drive
stash peak
stash runRate
stash swayForce
stash progress
stash previousFace
stash deltaYaw
stash currentY
stash gait
stash got
stash k
stash x
stash z
stash y
stash vy
stash dx
stash dz
stash face
stash t
stash h
stash mantle
stash startY
stash endY
stash nx
stash nz
stash anim
stash tick
stash cue
stash mask
stash count
stash at
stash view
stash mode
stash speed
stash pressTest
stash compression
stash loadIn
stash bolt
stash travel
stash hit
stash prev
stash press
stash bit
stash i
row bx 6
row bz 6
row top 6
do tables
do gesture_keys
do place
vibe reset
do restart
vibe frame
peep key 2 got
if got = 0 quit
grab k key 0
grab mode key 1
if mode < 128 input_ready
sub mode 128
peep snapshot 428 got
if got != 428 quit
unpack x snapshot 0
unpack y snapshot 4
unpack z snapshot 8
unpack face snapshot 12
unpack vy snapshot 16
unpack anim snapshot 20
unpack tick snapshot 24
unpack mask snapshot 28
unpack count snapshot 32
unpack view snapshot 36
unpack bolt snapshot 40
unpack travel snapshot 44
unpack prev snapshot 48
shr yawFraction prev 22
shr pitch prev 8
and pitch 16383
and prev 255
unpack yaw snapshot 52
unpack mantle snapshot 56
unpack nx snapshot 60
unpack nz snapshot 64
unpack startY snapshot 68
unpack endY snapshot 72
unpack phase snapshot 80
unpack heading snapshot 84
unpack duck snapshot 88
unpack zoom snapshot 92
unpack stepClock snapshot 96
unpack recover snapshot 100
unpack previousFace snapshot 104
unpack springOff snapshot 108
unpack previousMode snapshot 112
unpack oldHeight snapshot 116
unpack lastDelta snapshot 120
set ix 0
set at 124
vibe restore_springs
unpack t snapshot at
drop springPos ix t
add at 4
unpack t snapshot at
drop springSpeed ix t
add at 4
add ix 1
if ix < 38 restore_springs
vibe input_ready
set mx 0
set my 0
if k != 254 keys_only
peep pointer 9 got
if got != 9 quit
grab k pointer 0
unpack mx pointer 1
unpack my pointer 5
vibe keys_only
set pressTest 0
if k != 255 regular_input
set k 0
set pressTest 1
vibe regular_input
set hit 0
set origX x
set origZ z
set speed 40
and t mode 1
if t = 0 slow
set speed 95
vibe slow
and t mode 10
if t = 0 controls
set speed 24
vibe controls
xor press prev 255
and press k
set prev k
and t press 64
if t = 0 play_on
do restart
set mx 0
set my 0
set k 0
set mode 0
vibe play_on
set cue 0
and t mode 64
and b previousMode 64
set previousMode mode
if b != 0 toggle_done
if t = 0 toggle_done
xor springOff 1
vibe toggle_done
if mantle != 0 pullup
if pressTest = 0 test_pending
if vy != 0 test_pending
set phase 1000
set view 1
set tick 0
set bolt 0
set anim 0
set face 180
set heading 180
set yaw 0
do view_vector
vibe test_pending
if phase < 1000 normal_inputs
if k != 0 exit_test
add phase 1
add tick 1
if phase <= 1246 render
vibe exit_test
set phase 0
vibe normal_inputs
and t press 128
if t = 0 pan
xor view 1
vibe pan
if view != 0 oriented
add pitch my
if pitch < 0x80000000 pitch_nonnegative
set pitch 0
vibe pitch_nonnegative
pick pitch 7400 pitch > 7400
add mx yawFraction
add mx 360000
mod yawFraction mx 100
div mx 100
add yaw mx
and t mode 16
if t = 0 pan_right
add yaw 357
vibe pan_right
and t mode 32
if t = 0 oriented
add yaw 3
vibe oriented
mod yaw 360
do view_vector
vibe walk
set cue 0
set dx 0
set dz 0
set anim 0
add tick 1
and t k 1
if t = 0 back
sub dz speed
set face 180
vibe back
and t k 2
if t = 0 left
add dz speed
set face 0
vibe left
and t k 4
if t = 0 right
sub dx speed
set face 270
vibe right
and t k 8
if t = 0 jump
add dx speed
set face 90
vibe jump
and t mode 6
if t = 0 travel_face
set face 180
if dx = 0 relative
if dz != 0 normalize
slide relative
vibe travel_face
or t dx dz
if t = 0 jump_test
if dx = 0 relative
if dz = 0 relative
set face 45
if dx = speed diagonal
set face 315
vibe diagonal
if dz = speed normalize
sub face 180 face
add face 360
mod face 360
vibe normalize
mul dx 707
sdiv dx 1000
mul dz 707
sdiv dz 1000
vibe relative
add face 360
sub face yaw
mod face 360
mul t dx axisZ
mul b dz axisX
sub t b
mul b dx axisX
mul dz axisZ
add dz b
sdiv dx t 1000
sdiv dz 1000
vibe jump_test
and t press 16
if t = 0 step
if vy != 0 step
set vy 105
set tick 18
set cue 1
vibe step
or t dx dz
if t != 0 run
slide gravity
vibe run
set anim 1
add nx x dx
add nz z dz
if nx < 550 gravity
if nx > 15450 gravity
if nz < 550 gravity
if nz > 15450 gravity
do height
if h <= y accept
and t k 32
if t = 0 slide_wall
add t y 1100
if h > t slide_wall
set vy 0
set phase 0
set startY y
set endY h
set mantle 36
slide pullup
vibe slide_wall
set nz z
do height
if h <= y accept
set nx x
add nz z dz
do height
if h <= y accept
set anim 0
slide gravity
vibe pullup
set bolt 0
set anim 3
sub mantle 1
sub tick 35 mantle
if mantle >= 16 pull_vertical
add t mantle 1
sub b nx x
sdiv b t
add x b
sub b nz z
sdiv b t
add z b
vibe pull_vertical
mul t tick tick
mul b tick 2
sub b 105 b
mul t b
sub b endY startY
mul t b
div t 42875
add y startY t
if mantle != 0 render
set y endY
set cue 4
vibe accept
set x nx
set z nz
vibe gravity
set nx x
set nz z
do height
if vy != 0 air
if y = h loot
vibe air
set anim 2
add y vy
sub vy 5
if vy != 0 falling
sub vy 1
vibe falling
if y >= 0x80000000 landed
if y > h loot
vibe landed
set y h
set vy 0
set cue 4
vibe loot
set i 0
set bit 1
vibe scan
and t mask bit
if t != 0 skip
grab t top i
if t > y skip
grab t bx i
sub t x
abs t
if t > 520 skip
grab t bz i
sub t z
abs t
if t > 520 skip
or mask bit
add count 1
set cue 2
if count != 4 skip
set cue 3
vibe skip
shl bit 1
add i 1
if i < 4 scan
vibe shooting
if bolt = 0 fire_ready
sub bolt 1
slide render
vibe fire_ready
and t mode 4
if t = 0 render
set bolt 10
sub face 540 yaw
mod face 360
set cue 5
set i 0
set bit 1
set travel 16000
set hit 0
vibe aim
grab dx bx i
sub dx x
grab dz bz i
sub dz z dz
mul t dx axisZ
mul b dz axisX
sub across t b
abs across
if across > 430000 miss
mul t dx axisX
mul b dz axisZ
add t b
sdiv t 1000
if t > travel miss
and h bit mask
if h != 0 miss
set travel t
set hit bit
vibe miss
shl bit 1
add i 1
if i < 4 aim
if hit = 0 render
or mask hit
add count 1
set cue 2
if count != 4 render
set cue 3
vibe render
do follow
do pose_ledge
do dynamics
do camera_clear
do present
slide frame
vibe quit
dip 0
vibe present
set at 0
sub t x 8000
pack packet at t
set pathX x
set pathZ z
do ground
add t relief y
pack packet at t
sub t z 8000
pack packet at t
pack packet at face
pack packet at anim
pack packet at tick
pack packet at cue
pack packet at mask
pack packet at view
pack packet at mode
pack packet at bolt
pack packet at travel
pack packet at yaw
pack packet at zoom
pack packet at duck
pack packet at stepClock
pack packet at recover
pack packet at heading
pack packet at 0
pack packet at phase
pack packet at springOff
pack packet at sway
pack packet at reach
pack packet at floorStep
pack packet at leftArm
pack packet at leftElbow
pack packet at rightArm
pack packet at rightElbow
pack packet at leftLeg
pack packet at leftKnee
pack packet at rightLeg
pack packet at rightKnee
pack packet at tilt
pack packet at hipRoll
pack packet at hipShift
pack packet at hipDrop
set ix 0
vibe offsets
grab t springPos ix
pack packet at t
add ix 1
if ix < 38 offsets
do markers
pack packet at x
pack packet at y
pack packet at z
pack packet at face
pack packet at vy
pack packet at anim
pack packet at tick
pack packet at mask
pack packet at count
pack packet at view
pack packet at bolt
pack packet at travel
shl encodedKeys pitch 8
or encodedKeys prev
shl t yawFraction 22
or encodedKeys t
pack packet at encodedKeys
pack packet at yaw
pack packet at mantle
pack packet at nx
pack packet at nz
pack packet at startY
pack packet at endY
pack packet at 0
pack packet at phase
pack packet at heading
pack packet at duck
pack packet at zoom
pack packet at stepClock
pack packet at recover
pack packet at previousFace
pack packet at springOff
pack packet at previousMode
pack packet at oldHeight
pack packet at lastDelta
set ix 0
vibe save_springs
grab t springPos ix
pack packet at t
grab t springSpeed ix
pack packet at t
add ix 1
if ix < 38 save_springs
if phase >= 1000 test_hint
if count = 4 complete
ink packet at FIND THE FOUR SEALS  /
num packet at count
ink packet at /4
slide emit
vibe test_hint
ink packet at MOTION TEST   /   B springs   P repeat   C return
slide emit
vibe complete
ink packet at ALL SEALS RECOVERED   /   R to replay
vibe emit
push packet at 0
set at 864
pack packet at camDistance
pack packet at hit
pack packet at count
pack packet at pitch
pack packet at camSide
pack packet at armSpace
pack packet at kick
pack packet at compression
set at 896
meter packet at
spill packet 2048
done
vibe markers
set i 0
vibe gems
grab t bx i
sub t 8000
pack packet at t
grab pathX bx i
grab pathZ bz i
do ground
grab t top i
add t relief
add t 600
pack packet at t
grab t bz i
sub t 8000
pack packet at t
add i 1
if i < 4 gems
done
vibe restart
set x 8000
set z 10700
set y 0
set vy 0
set face 180
set heading 180
set pitch 3200
set yawFraction 0
set previousFace 180
set mask 0
set count 0
set tick 0
set zoom 0
set duck 0
set recover 0
set stepClock 0
set previousMode 0
set bolt 0
set yaw 0
set mantle 0
set view 0
set phase 0
set oldHeight 0
set lastDelta 0
set origX x
set origZ z
set prev 0
set press 0
set ix 0
vibe zero_springs
drop springPos ix 0
drop springSpeed ix 0
add ix 1
if ix < 38 zero_springs
done
