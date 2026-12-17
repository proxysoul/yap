use bones.yap
stash px
stash py
stash pz
stash facing
stash animation
stash time
stash cue
stash mask
stash inspection
stash modes
stash cooldown
stash distance
stash yaw
stash aim
stash crouch
stash stride
stash recovery
stash heading
stash phase
stash disabled
stash sway
stash reach
stash footStep
stash armA
stash elbowA
stash armB
stash elbowB
stash legA
stash kneeA
stash legB
stash kneeB
stash tilt
stash rollBody
stash shiftBody
stash dropBody
stash angle
stash angleY
stash pitch
stash camRange
stash height
stash plane
stash camX
stash camY
stash camZ
stash sinY
stash cosY
stash offset
stash elevation
stash fov
stash lean
stash bend
stash shoulder
stash kick
stash squash
stash gear
stash reticle
stash rawYaw
stash ax
stash ay
stash az
stash qx
stash qy
stash qz
stash qw
stash alpha
stash marker
stash bit
stash shade
stash lift
stash value
stash id
stash frameIndex
stash coord
stash ticks
stash part
stash deltaId
stash xRot
stash hRot
stash zRot
stash axis
stash neg
row sn 360
vibe angles
drop sn 0 0
drop sn 1 17
drop sn 2 35
drop sn 3 52
drop sn 4 70
drop sn 5 87
drop sn 6 105
drop sn 7 122
drop sn 8 139
drop sn 9 156
drop sn 10 174
drop sn 11 191
drop sn 12 208
drop sn 13 225
drop sn 14 242
drop sn 15 259
drop sn 16 276
drop sn 17 292
drop sn 18 309
drop sn 19 326
drop sn 20 342
drop sn 21 358
drop sn 22 375
drop sn 23 391
drop sn 24 407
drop sn 25 423
drop sn 26 438
drop sn 27 454
drop sn 28 469
drop sn 29 485
drop sn 30 500
drop sn 31 515
drop sn 32 530
drop sn 33 545
drop sn 34 559
drop sn 35 574
drop sn 36 588
drop sn 37 602
drop sn 38 616
drop sn 39 629
drop sn 40 643
drop sn 41 656
drop sn 42 669
drop sn 43 682
drop sn 44 695
drop sn 45 707
drop sn 46 719
drop sn 47 731
drop sn 48 743
drop sn 49 755
drop sn 50 766
drop sn 51 777
drop sn 52 788
drop sn 53 799
drop sn 54 809
drop sn 55 819
drop sn 56 829
drop sn 57 839
drop sn 58 848
drop sn 59 857
drop sn 60 866
drop sn 61 875
drop sn 62 883
drop sn 63 891
drop sn 64 899
drop sn 65 906
drop sn 66 914
drop sn 67 921
drop sn 68 927
drop sn 69 934
drop sn 70 940
drop sn 71 946
drop sn 72 951
drop sn 73 956
drop sn 74 961
drop sn 75 966
drop sn 76 970
drop sn 77 974
drop sn 78 978
drop sn 79 982
drop sn 80 985
drop sn 81 988
drop sn 82 990
drop sn 83 993
drop sn 84 995
drop sn 85 996
drop sn 86 998
drop sn 87 999
drop sn 88 999
drop sn 89 1000
drop sn 90 1000
set idx 91
vibe quadrant
sub tmp 180 idx
grab tmp sn tmp
drop sn idx tmp
add idx 1
if idx < 180 quadrant
vibe lower_half
sub tmp idx 180
grab tmp sn tmp
sub tmp 0 tmp
drop sn idx tmp
add idx 1
if idx < 360 lower_half
done
vibe draw
unpack px reply 0
unpack py reply 4
unpack pz reply 8
unpack facing reply 12
unpack animation reply 16
unpack time reply 20
unpack cue reply 24
unpack mask reply 28
unpack inspection reply 32
unpack modes reply 36
unpack cooldown reply 40
unpack distance reply 44
unpack yaw reply 48
unpack aim reply 52
unpack crouch reply 56
unpack stride reply 60
unpack recovery reply 64
unpack heading reply 68
unpack phase reply 76
unpack disabled reply 80
unpack sway reply 84
unpack reach reply 88
unpack footStep reply 92
unpack armA reply 96
unpack elbowA reply 100
unpack armB reply 104
unpack elbowB reply 108
unpack legA reply 112
unpack kneeA reply 116
unpack legB reply 120
unpack kneeB reply 124
unpack tilt reply 128
unpack rollBody reply 132
unpack shiftBody reply 136
unpack dropBody reply 140
unpack camRange reply 864
unpack pitch reply 876
unpack offset reply 880
unpack shoulder reply 884
unpack kick reply 888
unpack squash reply 892
position 1 px py pz
set rawYaw heading
pick rawYaw 0 inspection != 0
mul angleY rawYaw 17453
div angleY 1000
rotation 1 0 angleY 0
add xx px 1150
add yy py 2300
add zz pz 1200
position 2 xx yy zz
do pose_transition
do view_camera
do artifacts
do hand_fx
if cooldown != 10 no_bolt
play 5 0
vibe no_bolt
if cue = 0 no_sound
if cue >= 5 no_sound
play cue 0
vibe no_sound
if footStep != 1 no_step
play 6 0
vibe no_step
done
vibe view_camera
grab sinY sn yaw
add tmp yaw 90
mod tmp 360
grab cosY sn tmp
if inspection != 0 closeup
mul fov aim 14
sub fov 58000 fov
lens 0 fov
set shade 0
pick shade 1 camRange < 460
hidden 1 shade
if camRange >= 900 cam_wide
mul offset camRange
sdiv offset 900
vibe cam_wide
set elevation 155
pick elevation 56 animation >= 3
mul tmp aim 132
div tmp 1000
sub elevation tmp
sub tmp pitch 3200
mul tmp 17453
sdiv tmp 100000
add elevation tmp
mul angle elevation 573
sdiv angle 10000
add angle 360
mod angle 360
grab tmp sn angle
mul lift tmp camRange
sdiv lift 1000
add angle 90
mod angle 360
grab tmp sn angle
mul plane tmp camRange
sdiv plane 1000
mul camX offset cosY
mul tmp plane sinY
sub camX tmp
sdiv camX 1000
add camX px
mul camZ offset sinY
mul tmp plane cosY
add camZ tmp
sdiv camZ 1000
add camZ pz
add camY py 1090
mul tmp aim 254
div tmp 1000
add camY tmp
add camY lift
mul tmp crouch 290
div tmp 1000
sub camY tmp
position 0 camX camY camZ
mul angleY yaw 17453
div angleY 1000
sub angleY 0 angleY
sub elevation 0 elevation
rotation 0 elevation angleY 0
done
vibe closeup
hidden 1 0
if phase >= 1000 contact_camera
lens 0 43200
add camX px 465
add camY py 1320
add camZ pz 2420
position 0 camX camY camZ
sub tmp 0 173
rotation 0 tmp 190 0
done
vibe contact_camera
lens 0 31000
add camY py 1410
add camZ pz 926
position 0 px camY camZ
sub tmp 0 17
rotation 0 tmp 0 0
done
vibe artifacts
set marker 6
set bit 1
set coord 296
vibe ring_step
unpack xx reply coord
add coord 4
unpack yy reply coord
add coord 4
unpack zz reply coord
add coord 4
mod tmp stepNo 120
mul tmp 3
grab tmp sn tmp
sdiv tmp 10
add yy tmp
position marker xx yy zz
mul angle stepNo 21
mod angle 6283
rotation marker 1480 angle 180
and shade mask bit
pick shade 1 shade != 0
hidden marker shade
shl bit 1
add marker 1
if marker < 10 ring_step
done
vibe hand_fx
set shade 0
pick shade 1 animation >= 3
pick shade 1 phase >= 1000
hidden 3 shade
set gear 1710
mul tmp aim 1220
div tmp 1000
add gear tmp
rotation 3 gear 0 0
pick shade 1 cooldown < 8
hidden 4 shade
hidden 5 shade
if shade != 0 no_ray
world 4 xx yy zz
shr tmp distance 1
mul camX tmp sinY
sdiv camX 1000
add xx camX
mul camZ tmp cosY
sdiv camZ 1000
sub zz camZ
position 5 xx yy zz
scale 5 1000 distance 1000
mul angle yaw 17453
div angle 1000
sub angle 0 angle
rotation 5 1571 angle 0
vibe no_ray
done
