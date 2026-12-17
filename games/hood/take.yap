tape takeData 16715400
stash takeAt
stash takeTime
stash takeIndex
stash takeStart
stash takeSlow
stash takePaused
stash takeCarry
stash takePart
stash takeAngle
stash takeRange
stash takeRise
stash takeTarget
stash takeMoment
stash takeStep
stash takeMicros
stash takeHasRig
vibe load_take
if skinType != 's no_take
node 75 layer6
node 202 performance
set takePart 0
vibe list_bones
add tmp takePart 100
node tmp 202 takePart
add takePart 1
if takePart < 102 list_bones
set pos 0
ink path pos .play/take.bin\0
slurp takeData path bytes
if bytes != 16715388 bad_asset
set takeHasRig 1
vibe no_take
done
vibe start_take
set takeTime 0
set takeIndex 0
set takeAngle 0
set takeSlow 0
set takeCarry 0
set takePaused 0
set takeRange 2670
set takeRise 980
set takeStart now
set motion 1
set mouse 0
cursor 0
hidden 1 1
hidden 202 0
hidden 5 1
hidden 6 1
hidden 7 1
hidden 8 1
hidden 9 1
position 202 0 468 0
position 2 900 2520 1330
set pos 0
ink text pos   M  Return    Space  Pause    L  Speed    A/D  Orbit    W/S  Zoom    ,/.  Step\0
label 2 text
set pos 0
ink text pos    Original take\0
label 3 text
done
vibe stop_take
set motion 0
hidden 202 1
hidden 1 0
set pos 0
ink text pos   M   Original take\0
label 3 text
done
vibe take_control
if aa != 'p check_take
if motion = 0 game_keys
do stop_take
slide gesture
vibe check_take
if aa != 'm take_keys
if takeHasRig = 0 more
if motion = 1 end_motion
do start_take
slide more
vibe end_motion
do stop_take
slide more
vibe take_keys
if motion = 0 game_keys
if aa = 32 pause_take
if aa = 'l speed_take
if aa = 44 rewind_frame
if aa = 46 next_frame
if aa = 'r reset_take
if aa = 'v quality_key
if aa = 'g gpu_key
slide more
vibe pause_take
xor takePaused 1
slide more
vibe speed_take
xor takeSlow 1
slide more
vibe reset_take
set takeTime 0
set takeIndex 0
slide more
vibe rewind_frame
if takeIndex = 0 more
sub takeIndex 1
slide frame_step
vibe next_frame
if takeIndex >= 2558 more
add takeIndex 1
vibe frame_step
set takePaused 1
mul tmp takeIndex 4
unpack takeTime takeData tmp
slide more
vibe take_frame
sub takeStep now takeStart
set takeStart now
if replay = 'm take_sample
if replay = 'v take_verify
and tmp keyState 4
if tmp = 0 orbit_right
add takeAngle 358
vibe orbit_right
and tmp keyState 8
if tmp = 0 orbit_zoom
add takeAngle 2
vibe orbit_zoom
mod takeAngle 360
and tmp keyState 1
if tmp = 0 orbit_back
sub takeRange 25
pick takeRange 1230 takeRange < 1230
vibe orbit_back
and tmp keyState 2
if tmp = 0 take_speed
add takeRange 25
pick takeRange 4360 takeRange > 4360
vibe take_speed
if takePaused = 1 pose_take
if takeSlow = 0 add_time
add takeStep takeCarry
mod takeCarry takeStep 4
div takeStep 4
vibe add_time
add takeTime takeStep
if takeTime <= 39280 take_seek
mod takeTime 39280
set takeIndex 0
slide take_seek
vibe take_sample
mul takeTime stepNo 80
slide take_seek
vibe take_verify
set takeIndex stepNo
mul tmp takeIndex 4
unpack takeTime takeData tmp
slide pose_take
vibe take_seek
if takeIndex >= 2558 pose_take
add tmp takeIndex 1
mul tmp 4
unpack takeMoment takeData tmp
if takeMoment > takeTime pose_take
add takeIndex 1
slide take_seek
vibe pose_take
mul takeAt takeIndex 6528
add takeAt 10236
set takePart 100
vibe apply_bone
matrix takePart takeData takeAt
add takeAt 64
add takePart 1
if takePart < 202 apply_bone
world 102 xx yy zz
mul tmp xx 3
sdiv tmp 4
set camX tmp
mul tmp zz 3
sdiv camZ tmp 4
grab tmp sn takeAngle
mul tmp takeRange
sdiv tmp 1000
add camX tmp
add tmp takeAngle 90
mod tmp 360
grab tmp sn tmp
mul tmp takeRange
sdiv tmp 1000
add camZ tmp
sub tmp 2670 takeRange
sdiv tmp 4
add camY tmp 1600
position 0 camX camY camZ
mul angleY takeAngle 17453
div angleY 1000
sub tmp 0 81
rotation 0 tmp angleY 0
lens 0 44900
mod tmp stepNo 6
if tmp != 0 end_take_frame
set pos 0
ink text pos   ORIGINAL    /    \s
div tmp takeTime 1000
num text pos tmp
ink text pos .
div tmp takeTime 100
mod tmp 10
num text pos tmp
ink text pos s   /   39.28s   /   \s
if takePaused = 1 pause_text
if takeSlow = 1 slow_text
ink text pos 1x
slide end_time_text
vibe slow_text
ink text pos 0.25x
slide end_time_text
vibe pause_text
ink text pos PAUSED
vibe end_time_text
push text pos 0
label 0 text
vibe end_take_frame
done
