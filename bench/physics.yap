-- Secondary-motion physics benchmark: a braid chain and two soft-tissue springs riding a running, turning, jumping body
-- Units are 1/16 pixel, signed values live in 32-bit wrapping numbers, 60 steps per second
stash i
stash t
stash sv
stash q
stash r
stash dx
stash dy
stash cx
stash cy
stash ax
stash ay
stash vx
stash vy
stash j
stash first
stash len
stash ty
stash tx
stash f
stash c
stash avy
stash maxerr
stash pen
stash maxv
stash settle
stash over
stash sum
stash rep
stash crew
stash id
stash reps
stash trace
stash got
stash at
stash land
stash asleep
stash lim
stash k9216
stash mt
squad sp
squad so
squad sk
squad kv
squad k3
row px 8
row py 8
row ox 8
row oy 8
row sx 2
row sy 2
row svx 2
row svy 2
row offx 2
row offy 2
tape a 16
tape out 512
set reps 1
set crew 1
set trace 0
arg a 1 got
if got = 0 go
grab c a 0
if c = 't tracing
set reps 2000
if c != 'p go
set crew 5
slide go
vibe tracing
set trace 1
vibe go
team crew id
set rep id
vibe again
do init
set f 0
vibe frame
if f >= 240 an_air
if f >= 120 an_left
add ax 48
slide an_air
vibe an_left
sub ax 48
vibe an_air
if f != 180 an_g
sub avy 160
vibe an_g
add ay avy
if ay >= 0x80000000 an_fall
if avy = 0 an_done
set ay 0
set avy 0
set land f
slide an_done
vibe an_fall
add avy 8
vibe an_done
if asleep = 1 braid_rest
grab sp px 0
grab so ox 0
drop ox 0 sp
sub so sp so
mul so kv
sar so 8
add sp so
drop px 0 sp
grab sp px 4
grab so ox 4
drop ox 4 sp
sub so sp so
mul so kv
sar so 8
add sp so
drop px 4 sp
grab sp py 0
grab so oy 0
drop oy 0 sp
sub so sp so
mul so kv
sar so 8
add sp so
add sp k3
drop py 0 sp
grab sp py 4
grab so oy 4
drop oy 4 sp
sub so sp so
mul so kv
sar so 8
add sp so
add sp k3
drop py 4 sp
sub q ax 176
drop px 0 q
sub q ay 640
drop py 0 q
drop ox 0 0xFFFFFF50
drop oy 0 0xFFFFFD80
set j 0
set first 1
sub ty ay 320
vibe br_it
if first >= 8 braid_rest
sub t first 1
grab cx px t
grab cy py t
set i first
vibe br_c
grab vx px i
grab vy py i
sub dx vx ax
sub dy vy ty
mul q dx dx
mul q dy dy q
if q >= 25600 br_far
if q = 0 br_far
root r q
mul vx dx 160
mul vy dy 160
sdiv vx r
sdiv vy r
add vx ax
add vy ty
sub dx vx cx
sub dy vy cy
mul q dx dx
mul q dy dy q
sub t q k9216
if t < 193 br_keep
if q = 0 br_keep
root r q
mul dx 96
mul dy 96
sdiv dx r
sdiv dy r
add cx dx
add cy dy
slide br_put
vibe br_keep
set cx vx
set cy vy
slide br_put
vibe br_far
sub dx vx cx
sub dy vy cy
mul q dx dx
mul q dy dy q
sub t q k9216
if t < 193 br_still
if q = 0 br_still
root r q
mul dx 96
mul dy 96
sdiv dx r
sdiv dy r
add cx dx
add cy dy
slide br_put
vibe br_still
set cx vx
set cy vy
if first != i br_next
add first 1
slide br_next
vibe br_put
drop px i cx
drop py i cy
vibe br_next
add i 1
if i < 8 br_c
add j 1
if j < 4 br_it
vibe braid_rest
add tx ax 48
sub ty ay 480
grab q sx 0
sub sv tx q
mul sv 40
sar vx sv 8
grab r svx 0
mul sv r 30
sar sv 8
sub vx sv
add vx r
drop svx 0 vx
add q vx
drop sx 0 q
grab q sy 0
sub sv ty q
mul sv 40
sar vy sv 8
grab r svy 0
mul sv r 30
sar sv 8
sub vy sv
add vy r
drop svy 0 vy
add q vy
drop sy 0 q
sub tx ax 48
sub ty ay 200
grab q sx 1
sub sv tx q
mul sv 40
sar vx sv 8
grab r svx 1
mul sv r 30
sar sv 8
sub vx sv
add vx r
drop svx 1 vx
add q vx
drop sx 1 q
grab q sy 1
sub sv ty q
mul sv 40
sar vy sv 8
grab r svy 1
mul sv r 30
sar sv 8
sub vy sv
add vy r
drop svy 1 vy
add q vy
drop sy 1 q
set lim 0xFFFFFFFF
if f < 240 me_go
set lim 16
set asleep 1
vibe me_go
set mt 0
grab vx px 0
mul sum sum 31 vx
grab vy py 0
mul sum sum 31 vy
grab vx px 1
mul sum sum 31 vx
grab vy py 1
mul sum sum 31 vy
grab vx px 2
mul sum sum 31 vx
grab vy py 2
mul sum sum 31 vy
grab vx px 3
mul sum sum 31 vx
grab vy py 3
mul sum sum 31 vy
grab vx px 4
mul sum sum 31 vx
grab vy py 4
mul sum sum 31 vy
grab vx px 5
mul sum sum 31 vx
grab vy py 5
mul sum sum 31 vy
grab vx px 6
mul sum sum 31 vx
grab vy py 6
mul sum sum 31 vy
grab vx px 7
mul sum sum 31 vx
grab vy py 7
mul sum sum 31 vy
grab sp px 0
grab so ox 0
sub sp so
abs sp
grab so py 0
grab sk oy 0
sub so sk
abs so
add sp so
pick mt sp sp > mt
grab sp px 4
grab so ox 4
sub sp so
abs sp
grab so py 4
grab sk oy 4
sub so sk
abs so
add sp so
pick mt sp sp > mt
pick asleep 0 mt != 0
pick maxv mt mt > maxv
sub ty ay 320
grab cx px 0
grab cy py 0
grab vx px 1
grab vy py 1
sub dx vx cx
sub dy vy cy
mul q dx dx
mul q dy dy q
root r q
sub sv r 96
abs sv
pick maxerr sv sv > maxerr
sub dx vx ax
sub dy vy ty
mul q dx dx
mul q dy dy q
if q >= 24964 me_p1
add pen 1
vibe me_p1
grab cx px 2
grab cy py 2
sub dx cx vx
sub dy cy vy
mul q dx dx
mul q dy dy q
root r q
sub sv r 96
abs sv
pick maxerr sv sv > maxerr
sub dx cx ax
sub dy cy ty
mul q dx dx
mul q dy dy q
if q >= 24964 me_p2
add pen 1
vibe me_p2
grab vx px 3
grab vy py 3
sub dx vx cx
sub dy vy cy
mul q dx dx
mul q dy dy q
root r q
sub sv r 96
abs sv
pick maxerr sv sv > maxerr
sub dx vx ax
sub dy vy ty
mul q dx dx
mul q dy dy q
if q >= 24964 me_p3
add pen 1
vibe me_p3
grab cx px 4
grab cy py 4
sub dx cx vx
sub dy cy vy
mul q dx dx
mul q dy dy q
root r q
sub sv r 96
abs sv
pick maxerr sv sv > maxerr
sub dx cx ax
sub dy cy ty
mul q dx dx
mul q dy dy q
if q >= 24964 me_p4
add pen 1
vibe me_p4
grab vx px 5
grab vy py 5
sub dx vx cx
sub dy vy cy
mul q dx dx
mul q dy dy q
root r q
sub sv r 96
abs sv
pick maxerr sv sv > maxerr
sub dx vx ax
sub dy vy ty
mul q dx dx
mul q dy dy q
if q >= 24964 me_p5
add pen 1
vibe me_p5
grab cx px 6
grab cy py 6
sub dx cx vx
sub dy cy vy
mul q dx dx
mul q dy dy q
root r q
sub sv r 96
abs sv
pick maxerr sv sv > maxerr
sub dx cx ax
sub dy cy ty
mul q dx dx
mul q dy dy q
if q >= 24964 me_p6
add pen 1
vibe me_p6
grab vx px 7
grab vy py 7
sub dx vx cx
sub dy vy cy
mul q dx dx
mul q dy dy q
root r q
sub sv r 96
abs sv
pick maxerr sv sv > maxerr
sub dx vx ax
sub dy vy ty
mul q dx dx
mul q dy dy q
if q >= 24964 me_p7
add pen 1
vibe me_p7
grab q sx 0
mul sum sum 31 q
grab q sy 0
mul sum sum 31 q
grab t svx 0
abs t
grab sv svy 0
abs sv
add t sv
pick mt t t > mt
if land = 0 me_l0
add tx ax 48
sub ty ay 480
grab sv sx 0
sub t sv tx
abs t
grab sv sy 0
sub sv ty
abs sv
add t sv
pick over t t > over
vibe me_l0
grab q sx 1
mul sum sum 31 q
grab q sy 1
mul sum sum 31 q
grab t svx 1
abs t
grab sv svy 1
abs sv
add t sv
pick mt t t > mt
if land = 0 me_l1
sub tx ax 48
sub ty ay 200
grab sv sx 1
sub t sv tx
abs t
grab sv sy 1
sub sv ty
abs sv
add t sv
pick over t t > over
vibe me_l1
pick settle f mt > lim
if trace = 0 me_end
set at 0
num out at f
set sv ax
do tnum
set sv ay
do tnum
set i 0
vibe me_t
grab sv px i
do tnum
grab sv py i
do tnum
add i 1
if i < 8 me_t
set i 0
vibe me_t2
grab sv sx i
do tnum
grab sv sy i
do tnum
add i 1
if i < 2 me_t2
ink out at \n
spill out at
vibe me_end
add f 1
if f < 600 frame
add rep crew
if rep < reps again
meet
if trace = 1 quiet
set at 0
ink out at segment_error=
num out at maxerr
ink out at \spenetrations=
num out at pen
ink out at \speak_speed=
num out at maxv
ink out at \ssettle_frames=
sub settle 240
num out at settle
ink out at \ssoft_overshoot=
num out at over
ink out at \slanded=
num out at land
ink out at \schecksum=
num out at sum
ink out at \n
spill out at
vibe quiet
dip 0
vibe init
set asleep 0
set ax 0
set ay 0
set avy 0
set land 0
set maxerr 0
set pen 0
set maxv 0
set settle 240
set over 0
set sum 0
set k9216 9216
set kv 248
set k3 3
set i 0
vibe init_b
set t i
mul t 96
set q 0
sub q 640
add q t
drop py i q
drop oy i q
set q 0
sub q 176
drop px i q
drop ox i q
add i 1
if i < 8 init_b
drop offx 0 48
set q 0
sub q 480
drop offy 0 q
set q 0
sub q 48
drop offx 1 q
set q 0
sub q 200
drop offy 1 q
set i 0
vibe init_s
grab q offx i
drop sx i q
grab q offy i
drop sy i q
drop svx i 0
drop svy i 0
add i 1
if i < 2 init_s
done
vibe tnum
ink out at ,
add sv 1000000
num out at sv
done
