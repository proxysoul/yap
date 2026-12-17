row timing 14
row palmX 14
row palmHeight 14
row palmDepth 14
row tipX 14
row tipY 14
stash now
stash loKey
stash hiKey
stash alpha
stash wristX
stash wristY
stash wristZ
stash directionX
stash directionY
stash elbowX
stash elbowY
stash elbowZ
stash lineX
stash lineY
stash lineZ
stash along
stash elbowSpan
stash poleX
stash poleY
stash poleZ
stash poleSize
stash factor
vibe gesture_keys
drop timing 0 0
drop palmX 0 1149
drop palmHeight 0 1999
drop palmDepth 0 1233
drop tipX 0 869
drop tipY 0 1072
drop timing 1 25
drop palmX 1 1092
drop palmHeight 1 2055
drop palmDepth 1 1230
drop tipX 1 866
drop tipY 1 1055
drop timing 2 35
drop palmX 2 1049
drop palmHeight 2 2215
drop palmDepth 2 1222
drop tipX 2 865
drop tipY 2 1039
drop timing 3 55
drop palmX 3 1028
drop palmHeight 3 2255
drop palmDepth 3 1217
drop tipX 3 856
drop tipY 3 1014
drop timing 4 75
drop palmX 4 1026
drop palmHeight 4 2256
drop palmDepth 4 1212
drop tipX 4 856
drop tipY 4 1013
drop timing 5 90
drop palmX 5 1033
drop palmHeight 5 2254
drop palmDepth 5 1224
drop tipX 5 856
drop tipY 5 1016
drop timing 6 105
drop palmX 6 1047
drop palmHeight 6 2351
drop palmDepth 6 1224
drop tipX 6 861
drop tipY 6 1028
drop timing 7 125
drop palmX 7 1004
drop palmHeight 7 2372
drop palmDepth 7 1215
drop tipX 7 857
drop tipY 7 1028
drop timing 8 130
drop palmX 8 1009
drop palmHeight 8 2368
drop palmDepth 8 1219
drop tipX 8 864
drop tipY 8 1034
drop timing 9 140
drop palmX 9 1078
drop palmHeight 9 2294
drop palmDepth 9 1226
drop tipX 9 955
drop tipY 9 1135
drop timing 10 150
drop palmX 10 1094
drop palmHeight 10 2261
drop palmDepth 10 1216
drop tipX 10 949
drop tipY 10 1140
drop timing 11 180
drop palmX 11 1096
drop palmHeight 11 2256
drop palmDepth 11 1212
drop tipX 11 940
drop tipY 11 1142
drop timing 12 210
drop palmX 12 1092
drop palmHeight 12 2253
drop palmDepth 12 1217
drop tipX 12 936
drop tipY 12 1140
drop timing 13 245
drop palmX 13 1211
drop palmHeight 13 2050
drop palmDepth 13 1256
drop tipX 13 967
drop tipY 13 861
done
vibe contact
sub now phase 1001
set hiKey 1
vibe interval
grab t timing hiKey
if now <= t interpolate
add hiKey 1
if hiKey < 14 interval
set hiKey 13
vibe interpolate
sub loKey hiKey 1
grab b timing loKey
sub alpha now b
mul alpha 1000
sub t b
div alpha t
pick alpha 1000 alpha > 1000
mul t alpha 2
sub t 3000 t
mul alpha alpha
mul alpha t
div alpha 1000000
grab t palmX loKey
grab b palmX hiKey
sub b t
mul b alpha
sdiv b 1000
add t b
sub wristX t 1000
grab t palmHeight loKey
grab b palmHeight hiKey
sub b t
mul b alpha
sdiv b 1000
add t b
sub wristY t 1000
grab t palmDepth loKey
grab b palmDepth hiKey
sub b t
mul b alpha
sdiv b 1000
add t b
sub wristZ t 1000
grab t tipX loKey
grab b tipX hiKey
sub b t
mul b alpha
sdiv b 1000
add t b
sub directionX t 1000
grab t tipY loKey
grab b tipY hiKey
sub b t
mul b alpha
sdiv b 1000
add t b
sub directionY t 1000
sub lineX wristX 142
sub lineY wristY 1396
sub lineZ wristZ 14
mul distance2 lineX lineX
mul t lineY lineY
add distance2 t
mul t lineZ lineZ
add distance2 t
root span distance2
pick span 1 span = 0
add along distance2 47532
shr along 1
div along span
pick along 284 along > 284
mul t along along
sub elbowSpan 80656 t
root elbowSpan elbowSpan
sub t lineX lineY
mul t 1000
set factor t
mul poleX lineX factor
sdiv poleX distance2
sub poleX 1000 poleX
mul poleY lineY factor
sdiv poleY distance2
sub poleY 0 poleY
sub poleY 1000
mul poleZ lineZ factor
sdiv poleZ distance2
sub poleZ 0 poleZ
mul poleSize poleX poleX
mul t poleY poleY
add poleSize t
mul t poleZ poleZ
add poleSize t
root poleSize poleSize
pick poleSize 1 poleSize = 0
mul t lineX along
sdiv t span
mul b poleX elbowSpan
sdiv b poleSize
add elbowX t b
add elbowX 142
mul t lineY along
sdiv t span
mul b poleY elbowSpan
sdiv b poleSize
add elbowY t b
add elbowY 1396
mul t lineZ along
sdiv t span
mul b poleZ elbowSpan
sdiv b poleSize
add elbowZ t b
add elbowZ 14
set leftArm elbowX
set leftElbow elbowY
set rightArm elbowZ
set rightElbow wristX
set leftLeg wristY
set leftKnee wristZ
set rightLeg directionX
set rightKnee directionY
set compression 0
if now < 29 pose_rest
if now >= 144 press_two
if now > 132 pose_rest
sub t now 29
mul t 58
pick compression 1000 t >= 1000
pick compression t t < 1000
if now < 120 pose_rest
sub t 132 now
mul compression t 80
slide pose_rest
vibe press_two
if now > 222 pose_rest
sub t now 144
mul compression t 42
pick compression 715 compression > 715
if now < 204 pose_rest
sub t 222 now
mul compression t 38
vibe pose_rest
done
