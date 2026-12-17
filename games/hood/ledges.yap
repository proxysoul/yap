use sites.yap
stash sepX
stash sepZ
stash surface
stash wallDist
stash surfaceIndex
stash camSide
stash sideRoom
stash bearing
stash gapX
stash gapZ
stash camDistance
stash eyeY
stash eyeX
stash eyeZ
vibe height
set h 0
set surfaceIndex 6
set i 0
vibe test
grab sepX bx i
sub sepX nx
abs sepX
if sepX > 970 next
grab sepZ bz i
sub sepZ nz
abs sepZ
if sepZ > 970 next
sub sepX 740
sub sepZ 740
pick sepX 0 sepX > 230
pick sepZ 0 sepZ > 230
mul sepX sepX
mul sepZ sepZ
add sepX sepZ
if sepX > 52900 next
grab t top i
pick surfaceIndex i t > h
pick h t t > h
vibe next
add i 1
if i < 6 test
done
vibe camera_clear
mul camDistance zoom 475
div camDistance 1000
sub camDistance 2070 camDistance
mul camSide zoom 105
div camSide 1000
add camSide 360
if anim < 3 ray_start
set camDistance 1900
set camSide 110
vibe ray_start
set wallDist 80
set sideRoom 2000
add eyeY y 1350
vibe ray_advance
mul eyeX axisX wallDist
sdiv eyeX 1000
sub eyeX x eyeX
mul eyeZ axisZ wallDist
sdiv eyeZ 1000
add eyeZ z
if eyeX > 15700 ray_blocked
if eyeZ > 15700 ray_blocked
if eyeX < 300 ray_blocked
if eyeZ < 300 ray_blocked
if eyeY >= 2000 ray_walk
set i 0
vibe ray_box
grab t top i
if t < eyeY ray_next
grab gapX bx i
sub gapX eyeX
grab gapZ bz i
sub gapZ eyeZ
mul bearing gapX axisZ
mul t gapZ axisX
add bearing t
abs gapX
abs gapZ
pick gapX gapZ gapZ > gapX
if gapX < 852 ray_blocked
if bearing >= 0x80000000 ray_next
pick sideRoom gapX gapX < sideRoom
vibe ray_next
add i 1
if i < 6 ray_box
vibe ray_walk
add wallDist 90
if wallDist <= camDistance ray_advance
vibe camera_done
if sideRoom >= 1760 camera_ready
sub t 1760 sideRoom
mul t 11
div t 10
pick t 770 t > 770
sub camSide t
vibe camera_ready
done
vibe ray_blocked
pick wallDist 170 wallDist < 170
sub camDistance wallDist 90
slide camera_done
