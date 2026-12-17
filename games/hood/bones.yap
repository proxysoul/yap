use blend.yap
vibe animated
rotation 50 0 0 0
rotation 61 0 0 0
do fingers
set frameIndex 0
if animation = 0 idle_frame
if animation = 1 run_frame
if animation = 2 jump_frame
slide apply_frame
vibe idle_frame
mod frameIndex time 144
slide apply_frame
vibe run_frame
div frameIndex stride 500
mod frameIndex 96
add frameIndex 276
and tmp modes 1
if tmp = 0 apply_frame
add frameIndex 96
slide apply_frame
vibe jump_frame
set frameIndex time
pick frameIndex 83 frameIndex > 83
add frameIndex 192
vibe apply_frame
mul coord frameIndex 224
unpack xx poses coord
add coord 4
unpack yy poses coord
add coord 4
unpack zz poses coord
add coord 8
if animation < 2 motion_root
set xx 0
set yy 910
set zz 0
vibe motion_root
add xx shiftBody
sub yy dropBody
shr bend recovery 1
add bend crouch
mul tmp bend 240
div tmp 1000
if animation >= 3 no_bend
sub yy tmp
vibe no_bend
if takeHasRig = 0 pose_root
add yy 120
vibe pose_root
do blend_root
position 10 xx yy zz
set part 10
vibe clip_loop
unpack qx poses coord
add coord 4
unpack qy poses coord
add coord 4
unpack qz poses coord
add coord 4
unpack qw poses coord
add coord 4
orient part qx qy qz qw
add part 1
if part < 23 clip_loop
if animation >= 3 traverse
if phase >= 1000 hand_pose
set part 11
mul xRot bend 430
div xRot 1000
do tilt_x
set part 17
vibe bend_leg
mul xRot bend 820
div xRot 1000
sub xRot 0 xRot
do tilt_x
add part 1
mul xRot bend 1580
div xRot 1000
do tilt_x
add part 1
mul xRot bend 760
div xRot 1000
sub xRot 0 xRot
do tilt_x
add part 1
if part < 23 bend_leg
if aim > 60 raise
if cooldown >= 7 raise
slide secondary
vibe raise
set xRot 1690
sub xRot kick
rotation 15 xRot 0 0
sub xRot 0 180
rotation 16 xRot 0 0
slide secondary
vibe traverse
rotation 10 0 0 rollBody
rotation 11 tilt 0 0
sub xRot 0 tilt
rotation 12 xRot 0 0
sub xRot 3142 armA
rotation 13 xRot 0 shoulder
sub xRot 0 elbowA
rotation 14 xRot 0 0
sub xRot 3142 armB
sub tmp 0 shoulder
rotation 15 xRot 0 tmp
sub xRot 0 elbowB
rotation 16 xRot 0 0
sub xRot 3142 legA
rotation 17 xRot 0 120
rotation 18 kneeA 0 0
sub xRot legA kneeA
set part 19
do tilt_x
sub xRot 3142 legB
sub tmp 0 120
rotation 20 xRot 0 tmp
rotation 21 kneeB 0 0
sub xRot legB kneeB
set part 22
do tilt_x
slide secondary
vibe hand_pose
do gesture_pose
vibe secondary
if takeHasRig = 1 original_pose
orient 30 0 707 707 0
orient 31 0 707 707 0
orient 32 4294966589 0 0 707
orient 33 4294966589 0 0 707
orient 34 4294966384 0 0 410
orient 35 4294966988 0 0 951
orient 36 4294967200 0 0 995
orient 37 4294967265 0 0 1000
orient 38 4294967278 0 0 1000
orient 39 18 0 0 1000
orient 40 4294967275 0 0 1000
orient 41 2 39 39 998
orient 42 0 4294967244 52 997
orient 43 2 4294967257 4294967257 998
orient 44 0 52 4294967244 997
orient 45 4294966305 4294967200 4294967200 14
orient 46 4294966302 0 0 114
orient 47 4294967238 0 0 998
orient 48 5 0 0 1000
set coord 144
set part 30
vibe spring
unpack xRot reply coord
add coord 4
unpack zRot reply coord
add coord 4
sar xRot 1
sar zRot 1
delta part xRot 0 zRot 1000
add part 1
if part < 49 spring
set xx 1000
set yy 1000
if squash = 0 finish_spring
mul tmp squash 135
div tmp 1000
sub yy tmp
shr tmp 1
add xx tmp
vibe finish_spring
scale 30 xx yy xx
scale 31 xx yy xx
done
vibe original_pose
do ponytail
unpack tmp reply 144
unpack scratch reply 152
add tmp scratch
sdiv tmp 7
sdiv scratch squash 42
sub tmp scratch
delta 11 tmp 0 0 1000
sub tmp 0 tmp
delta 12 tmp 0 0 1000
if animation != 0 original_done
if aim > 60 original_done
if phase >= 1000 original_done
mod tmp time 144
mul tmp 5
shr tmp 1
grab tmp sn tmp
sdiv xx tmp 44
delta 11 8 0 xx 1000
sub xx 0 xx
delta 12 0 xx xx 1000
vibe original_done
done
vibe tilt_x
sar xRot 1
delta part xRot 0 0 1000
done
stash ua
stash ub
stash uw
stash la
stash lb
stash lw
stash palmA
stash palmB
stash twistA
stash twistW
stash dotHand
vibe gesture_pose
rotation 10 0 0 0
set tmp 910
pick tmp 1030 takeHasRig = 1
position 10 0 tmp 0
rotation 11 0 0 0
rotation 12 0 0 0
sub ax armA 142
sub ay elbowA 1396
sub az armB 14
do direction
orient 13 qx qy 0 qw
sub ua 0 qx
sub ub 0 qy
set uw qw
sub ax elbowB armA
sub ay legA elbowA
sub az kneeA armB
do direction
orient 14 ua ub 0 uw
delta 14 qx qy 0 qw
set la qx
set lb qy
set lw qw
set ax legB
set ay kneeB
set az 0
do direction
set palmA qx
set palmB qy
mul twistA lw palmB
mul dotHand la palmA
mul tmp lb palmB
add dotHand tmp
sdiv twistA 1000
sdiv dotHand 1000
mul tmp twistA twistA
mul scratch dotHand dotHand
add tmp scratch
root tmp tmp
pick tmp 1 tmp = 0
mul twistA 1000
sdiv twistA tmp
mul twistW dotHand 1000
sdiv twistW tmp
if twistW < 0x80000000 share
sub twistW 0 twistW
sub twistA 0 twistA
vibe share
add twistW 600
mul tmp twistA twistA
mul scratch twistW twistW
add tmp scratch
root tmp tmp
mul twistA 1000
sdiv twistA tmp
mul twistW 1000
sdiv twistW tmp
delta 14 0 twistA 0 twistW
sub twistA 0 twistA
orient 50 0 twistA 0 twistW
sub la 0 la
sub lb 0 lb
delta 50 la lb 0 lw
delta 50 palmA palmB 0 0
done
vibe direction
mul tmp ax ax
mul scratch ay ay
add tmp scratch
mul scratch az az
add tmp scratch
root tmp tmp
pick tmp 1 tmp = 0
mul ax 1000
sdiv ax tmp
mul ay 1000
sdiv ay tmp
mul az 1000
sdiv az tmp
sub qx 1000 ay
mul qx 500
root qx qx
pick qx 1 qx = 0
mul qy ax 500
sdiv qy qx
mul qw az 500
sdiv qw qx
done
stash digit
stash curl
stash curlEnd
vibe fingers
set digit 51
set curl 145
if animation < 3 casual
set curl 710
slide finger_pose
vibe casual
if phase < 1000 finger_pose
mul curl squash 130
div curl 1000
add curl 41
vibe finger_pose
sub curl 0 curl
mul curlEnd curl 16
sdiv curlEnd 10
vibe joint
rotation digit curl 0 0
add digit 1
rotation digit curlEnd 0 0
add digit 1
if digit < 59 joint
if digit >= 70 fingers_done
if digit > 59 joint
set digit 62
sub curl 0 400
sub curlEnd 0 670
slide joint
vibe fingers_done
done
stash hairDrag
stash hairSway
stash hairPart
vibe ponytail
set coord 176
set hairPart 0
vibe hair_link
unpack hairDrag reply coord
add coord 4
unpack hairSway reply coord
add coord 20
mul hairSway 11
mul hairDrag 8
add hairDrag 160
pick hairDrag 0 hairDrag >= 0x80000000
mod tmp stepNo 180
mul tmp 2
mul scratch hairPart 8
add tmp 360
sub tmp scratch
mod tmp 360
grab tmp sn tmp
sdiv tmp 6
add hairSway tmp
if animation != 1 hair_apply
add hairDrag 285
vibe hair_apply
pick hairDrag 0 disabled != 0
pick hairSway 0 disabled != 0
pick hairDrag 1000 hairDrag > 1000
morph 75 hairPart hairDrag
add hairPart 1
set tmp hairSway
pick tmp 0 tmp >= 0x80000000
pick tmp 1000 tmp > 1000
morph 75 hairPart tmp
add hairPart 1
sub tmp 0 hairSway
pick tmp 0 tmp >= 0x80000000
pick tmp 1000 tmp > 1000
morph 75 hairPart tmp
add hairPart 1
if hairPart < 9 hair_link
done
