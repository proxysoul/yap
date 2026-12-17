row sine 91
row springPos 38
row springSpeed 38
vibe tables
drop sine 0 0
drop sine 1 17
drop sine 2 35
drop sine 3 52
drop sine 4 70
drop sine 5 87
drop sine 6 105
drop sine 7 122
drop sine 8 139
drop sine 9 156
drop sine 10 174
drop sine 11 191
drop sine 12 208
drop sine 13 225
drop sine 14 242
drop sine 15 259
drop sine 16 276
drop sine 17 292
drop sine 18 309
drop sine 19 326
drop sine 20 342
drop sine 21 358
drop sine 22 375
drop sine 23 391
drop sine 24 407
drop sine 25 423
drop sine 26 438
drop sine 27 454
drop sine 28 469
drop sine 29 485
drop sine 30 500
drop sine 31 515
drop sine 32 530
drop sine 33 545
drop sine 34 559
drop sine 35 574
drop sine 36 588
drop sine 37 602
drop sine 38 616
drop sine 39 629
drop sine 40 643
drop sine 41 656
drop sine 42 669
drop sine 43 682
drop sine 44 695
drop sine 45 707
drop sine 46 719
drop sine 47 731
drop sine 48 743
drop sine 49 755
drop sine 50 766
drop sine 51 777
drop sine 52 788
drop sine 53 799
drop sine 54 809
drop sine 55 819
drop sine 56 829
drop sine 57 839
drop sine 58 848
drop sine 59 857
drop sine 60 866
drop sine 61 875
drop sine 62 883
drop sine 63 891
drop sine 64 899
drop sine 65 906
drop sine 66 914
drop sine 67 921
drop sine 68 927
drop sine 69 934
drop sine 70 940
drop sine 71 946
drop sine 72 951
drop sine 73 956
drop sine 74 961
drop sine 75 966
drop sine 76 970
drop sine 77 974
drop sine 78 978
drop sine 79 982
drop sine 80 985
drop sine 81 988
drop sine 82 990
drop sine 83 993
drop sine 84 995
drop sine 85 996
drop sine 86 998
drop sine 87 999
drop sine 88 999
drop sine 89 1000
drop sine 90 1000
done
vibe view_vector
mod angle yaw 180
set t angle
if t <= 90 x_ready
sub t 180 t
vibe x_ready
grab axisX sine t
if yaw < 180 pos_x
sub axisX 0 axisX
vibe pos_x
sub t angle 90
abs t
grab axisZ sine t
if yaw < 90 pos_z
if yaw >= 270 pos_z
sub axisZ 0 axisZ
vibe pos_z
done
vibe follow
set t 0
and b mode 2
pick t 1000 b != 0
sub t zoom
sdiv t 5
add zoom t
set t 0
and b mode 8
pick t 1000 b != 0
sub t duck
sdiv t 5
add duck t
sub deltaYaw face heading
add deltaYaw 540
mod deltaYaw 360
sub deltaYaw 180
sdiv t deltaYaw 4
set b deltaYaw
abs b
pick t deltaYaw b < 4
add heading t
add heading 360
mod heading 360
set runRate 840
if speed = 40 rate_set
set runRate 1410
pick runRate 500 speed < 40
vibe rate_set
if anim != 1 idle_pose
add stepClock runRate
mod stepClock 48000
slide footfalls
vibe idle_pose
if anim = 0 rate_idle
slide footfalls
vibe rate_idle
set stepClock 0
vibe footfalls
mod t stepClock 24000
set floorStep 0
if anim != 1 end_step
pick floorStep 1 t < runRate
vibe end_step
if cue != 4 recover_old
set recover 1000
slide recover_done
vibe recover_old
mul recover 210
shr recover 8
vibe recover_done
done
stash distance2
stash span
stash lo
stash hi
vibe pose_ledge
set leftArm 0
set leftElbow 0
set rightArm 0
set rightElbow 0
set leftLeg 0
set leftKnee 0
set rightLeg 0
set rightKnee 0
set tilt 0
set hipRoll 0
set hipShift 0
set hipDrop 0
set sway 0
set reach 0
if anim = 3 vault_pose
slide pose_end
vibe vault_pose
mul progress tick 1000
div progress 35
sub t 1000 progress
mul reach t progress
div reach 250
mul tilt reach 730
div tilt 1000
mul hipDrop reach 245
div hipDrop 1000
mul leftArm t 1550
div leftArm 1000
add leftArm 250
set rightArm leftArm
mul leftElbow reach 900
div leftElbow 1000
set rightElbow leftElbow
mul leftLeg reach 1720
div leftLeg 1000
mul leftKnee reach 1680
div leftKnee 1000
mul rightLeg reach 460
div rightLeg 1000
mul rightKnee reach 1050
div rightKnee 1000
vibe pose_end
set compression 0
set loadIn 0
if phase < 1000 demo_end
do contact
vibe demo_end
set armSpace 72
if anim >= 3 ledge_clearance
mul t duck 110
div t 1000
add armSpace t
mul t recover 87
div t 1000
add armSpace t
if anim != 2 clearance_done
add armSpace 46
slide clearance_done
vibe ledge_clearance
set armSpace 35
vibe clearance_done
if springOff = 0 clearance_show
set compression 0
vibe clearance_show
set kick 0
if bolt < 7 rest_hand
sub kick bolt 6
mul kick 34
vibe rest_hand
done
stash armSpace
stash kick
vibe dynamics
set currentY y
sub currentY hipDrop
sdiv t duck 4
sub currentY t
if anim != 1 after_gait
mod t stepClock 24000
sub t 12000
abs t
mul t 90
div t 12000
sub t 90 t
grab gait sine t
div gait 13
sub currentY gait
vibe after_gait
sub t currentY oldHeight
sub impulse lastDelta t
set lastDelta t
set oldHeight currentY
add impulse 108
if impulse < 217 impulse_ok
set impulse 216
if lastDelta >= 0x80000000 impulse_ok
set impulse 0
vibe impulse_ok
sub impulse 108
sub swayForce x origX
sub b origZ z
mul t swayForce axisZ
mul b axisX
sub swayForce t b
sdiv swayForce 620
add swayForce hipShift
sub t face previousFace
add t 540
mod t 360
sub t 180
sub swayForce t
set previousFace face
set ix 0
vibe link
set drive impulse
set stiff 44
set drag 209
set peak 205
and t ix 1
if t = 0 vertical
set drive swayForce
sdiv drive 20
vibe vertical
if ix >= 8 tail_link
if ix < 4 upper_body
set stiff 62
set drag 201
set peak 177
vibe upper_body
mul drive 4
sdiv drive 5
if ix >= 4 glute_drive
if phase < 1000 integrate
if ix = 1 integrate
if ix = 3 integrate
if phase < 1138 contact_left
if ix != 0 integrate
slide contact_force
vibe contact_left
if ix != 2 integrate
vibe contact_force
sdiv t compression 34
sub drive t
if phase = 1034 pressed
if phase = 1095 pressed
if phase = 1133 released
if phase = 1134 released
if phase = 1147 pressed
if phase = 1207 released
slide integrate
vibe pressed
sub drive 57
slide integrate
vibe released
add drive 84
slide integrate
vibe glute_drive
sub drive 0 drive
slide integrate
vibe tail_link
set stiff 18
set drag 222
set peak 63
sdiv drive 8
if ix >= 22 integrate
if ix < 10 first_link
sub ix2 ix 2
grab t springPos ix2
sdiv t 24
add drive t
slide integrate
vibe first_link
and t ix 1
if t != 0 integrate
sub t origZ z
abs t
sdiv t 8
add drive t
vibe integrate
grab dd springPos ix
grab vv springSpeed ix
mul t dd stiff
sdiv t 256
sub vv t
add vv drive
mul vv drag
sdiv vv 256
if vv != 0 integrate_position
if drive != 0 integrate_position
sdiv t dd 8
sub dd t
vibe integrate_position
add dd vv
set t dd
abs t
if t <= peak free_link
set vv 0
if dd < 0x80000000 positive_limit
sub dd 0 peak
slide free_link
vibe positive_limit
set dd peak
vibe free_link
if springOff = 0 store_link
set vv 0
set dd 0
vibe store_link
if ix < 8 check_rest
if ix >= 22 check_rest
and t ix 1
if t = 1 check_rest
if dd < 0x80000000 check_rest
if dd >= 0xFFFFFFEF check_rest
set dd 0xFFFFFFEF
set vv 0
vibe check_rest
if vv != 0 still_moving
set t dd
abs t
pick dd 0 t <= 12
vibe still_moving
drop springSpeed ix vv
drop springPos ix dd
add ix 1
if ix < 38 link
done
