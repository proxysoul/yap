-- stones: a game on DirectX 12. A small stone rolls through the scanned boulders and collects glowing stones.
-- The stone is played by its autopilot: it steers to the nearest glow stone and slides around boulders.
-- Every frame is drawn by the GPU through gpu/d3d.yap, read back, halved to 960x540 and written as stones000.bmp...
-- ./stones window shows the same frames live in a window instead, for 1200 frames or until the window is closed
use d3d.yap
tape half 2073654
tape hname 24
tape log 65536
tape wview 2073600
tape wmode 16
stash windowed
stash wframes
stash wgot
stash wvat
stash wev
stash wea
stash web
stash px
stash pz
stash vx
stash vz
stash hx
stash hz
stash ex
stash ez
stash score
stash spin
stash gi
stash bi
stash tg
stash dx
stash dz
stash d2
stash dl
stash rad
stash best
stash k
stash u
stash v
stash bx
stash bz
stash vn
stash speed
stash seed
stash fr
stash lat
stash hp
stash sy
stash sx
stash p0
stash p1
stash p2
stash p3
stash fails
row gx 3
row gz 3
set wframes 180
arg wmode 1 wgot
if wgot = 0 offscreen
window 960 540 yap stones on DirectX 12
set windowed 1
set wframes 1200
vibe offscreen
do dx12_setup
drop om 12 1
drop ob 12 2
drop osx 12 700
drop osy 12 500
drop osz 12 700
drop oa 12 1000
drop orr 12 700
drop oy 12 0
set k 13
vibe cast
if k >= 16 cast_done
drop om k 0
drop ob k 1
drop osx k 560
drop osy k 420
drop osz k 520
drop oa k 2800
drop orr k 250
add k 1
slide cast
vibe cast_done
set objects 16
set px 0
set pz 2500
set hx 0
set hz 1000
set ex 0
set ez 0
sub ez 3000
set seed 11
set gi 0
vibe g_init
if gi >= 3 g_done
do place_gem
add gi 1
slide g_init
vibe g_done
set fr 0
set lat 0
vibe game
do step_game
do step_game
do sync_objects
do camera
set full 1
do frame
do save_frame
add fr 1
if fr < wframes game
set k 0
ink hname k stones.log\0
dump log lat hname ok
set at 0
ink out at stones:\s
num out at wframes
ink out at \sframes, score\s
num out at score
ink out at \n
spill out at
dip 0
-- one physics step: steer to the nearest glow stone, move, slide around boulders, pick up stones
vibe step_game
set best 0xFFFFFFFF
set tg 0
set gi 0
vibe sg_g
if gi >= 3 sg_have
grab dx gx gi
sub dx px
grab dz gz gi
sub dz pz
mul d2 dx dx
mul k dz dz
add d2 k
if d2 >= best sg_gn
set best d2
set tg gi
vibe sg_gn
add gi 1
slide sg_g
vibe sg_have
grab dx gx tg
sub dx px
grab dz gz tg
sub dz pz
root dl best
if dl = 0 sg_move
mul u dx 75
sdiv u dl
mul v dz 75
sdiv v dl
sub k u vx
sar k 3
add vx k
sub k v vz
sar k 3
add vz k
vibe sg_move
add px vx
add pz vz
set bi 0
vibe sg_b
if bi >= 12 sg_bd
grab bx ox bi
grab bz oz bi
grab rad osx bi
grab k osz bi
add rad k
mul rad 21
div rad 100
add rad 330
sub dx px bx
sub dz pz bz
set k dx
abs k
if k >= rad sg_bn
set k dz
abs k
if k >= rad sg_bn
mul d2 dx dx
mul k dz dz
add d2 k
mul k rad rad
if d2 >= k sg_bn
root dl d2
if dl = 0 sg_bn
mul u dx rad
sdiv u dl
add px bx u
mul v dz rad
sdiv v dl
add pz bz v
mul vn vx dx
mul k vz dz
add vn k
sdiv vn dl
if vn < 0x80000000 sg_tan
mul k dx vn
sdiv k dl
sub vx k
mul k dz vn
sdiv k dl
sub vz k
vibe sg_tan
grab u gx tg
sub u px
grab v gz tg
sub v pz
mul k dz u
set sy 0
sub sy k
mul k dx v
add sy k
set u 0
sub u dz
set v dx
if sy < 0x80000000 sg_side
set u dz
set v 0
sub v dx
vibe sg_side
mul u 18
sdiv u dl
add vx u
mul v 18
sdiv v dl
add vz v
vibe sg_bn
add bi 1
slide sg_b
vibe sg_bd
set k px
add k 14000
if k < 28000 sg_zx
set px 14000
if k < 0x80000000 sg_zx
set px 0
sub px 14000
vibe sg_zx
set k pz
sub k 1000
if k < 25000 sg_zz
set pz 26000
if k < 0x80000000 sg_zz
set pz 1000
vibe sg_zz
set gi 0
vibe sg_c
if gi >= 3 sg_spin
grab dx gx gi
sub dx px
grab dz gz gi
sub dz pz
mul d2 dx dx
mul k dz dz
add d2 k
if d2 >= 722500 sg_cn
add score 1
do place_gem
vibe sg_cn
add gi 1
slide sg_c
vibe sg_spin
set speed vx
abs speed
set k vz
abs k
add speed k
mul k speed 9
add spin k
if speed < 12 sg_end
mul d2 vx vx
mul k vz vz
add d2 k
root dl d2
if dl = 0 sg_end
mul u vx 1000
sdiv u dl
mul v vz 1000
sdiv v dl
sub k u hx
sar k 4
add hx k
sub k v hz
sar k 4
add hz k
vibe sg_end
done
-- a glow stone lands somewhere open: away from every boulder and from the stone
vibe place_gem
set fails 0
vibe pg_try
add fails 1
mul seed 1103515245
add seed 12345
set u seed
shr u 16
mod u 18000
sub u 9000
mul seed 1103515245
add seed 12345
set v seed
shr v 16
mod v 18000
add v 3500
sub dx u px
sub dz v pz
mul d2 dx dx
mul k dz dz
add d2 k
if d2 < 16000000 pg_try
set bi 0
vibe pg_b
if bi >= 12 pg_ok
grab bx ox bi
grab bz oz bi
grab rad osx bi
grab k osz bi
add rad k
mul rad 21
div rad 100
add rad 900
sub dx u bx
abs dx
sub dz v bz
abs dz
if dx >= rad pg_bn
if dz >= rad pg_bn
if fails < 200 pg_try
vibe pg_bn
add bi 1
slide pg_b
vibe pg_ok
drop gx gi u
drop gz gi v
done
vibe sync_objects
drop ox 12 px
drop oz 12 pz
drop ow 12 spin
set gi 0
vibe so_g
if gi >= 3 so_end
add k gi 13
grab u gx gi
drop ox k u
grab u gz gi
drop oz k u
mul u fr 60
mul v gi 2000
add u v
drop ow k u
set v fr
add v gi
add v gi
add v gi
and v 31
if v < 16 so_up
set u 31
sub u v
set v u
vibe so_up
mul v 22
add v 120
drop oy k v
add gi 1
slide so_g
vibe so_end
done
-- the camera trails the stone along its heading
vibe camera
mul u hx 5600
sdiv u 1000
sub u px u
set k u
sub k ex
sar k 3
add ex k
mul v hz 5600
sdiv v 1000
sub v pz v
set k v
sub k ez
sar k 3
add ez k
set camx ex
set camz ez
set camy 2600
mul u hx 3
sdiv u 2
add tgx px u
mul v hz 3
sdiv v 2
add tgz pz v
set tgy 200
done
-- read back the frame, halve it to 960x540 with a 2x2 box filter, mark the score, write the BMP and a log line
vibe save_frame
poke readback 8 r 0 0 rbptr
set wa 0
ink what wa map readback
do check
set hv width
mul hv height
mul hv 4
ring fmove r img.54 *rbptr hv
poke readback 9 r 0 0
set at 0
push half at 66
push half at 77
pack half at 2073654
pack half at 0
pack half at 54
pack half at 40
pack half at 960
set k 0
sub k 540
pack half at k
pack half at 0x00200001
pack half at 0
pack half at 2073600
pack half at 2835
pack half at 2835
pack half at 0
pack half at 0
set sy 0
vibe sf_row
if sy >= 540 sf_hud
mul hp sy 3840
add hp 54
mul p0 sy 15360
add p0 54
set sx 0
vibe sf_px
if sx >= 960 sf_rown
unpack u img p0
add k p0 4
unpack v img k
add k p0 7680
unpack bx img k
add k 4
unpack bz img k
shr u 2
and u 0x3F3F3F3F
shr v 2
and v 0x3F3F3F3F
add u v
shr bx 2
and bx 0x3F3F3F3F
add u bx
shr bz 2
and bz 0x3F3F3F3F
add u bz
or u 0xFF000000
pack half hp u
add p0 8
add sx 1
slide sf_px
vibe sf_rown
add sy 1
slide sf_row
vibe sf_hud
set gi 0
vibe sf_s
if gi >= score sf_log
if gi >= 20 sf_log
set sy 24
vibe sf_sy
if sy >= 46 sf_sn
mul hp sy 3840
add hp 54
mul k gi 34
add k 24
mul k 4
add hp k
set sx 0
vibe sf_sx
if sx >= 22 sf_syn
pack half hp 0xFF28C8FF
add sx 1
slide sf_sx
vibe sf_syn
add sy 1
slide sf_sy
vibe sf_sn
add gi 1
slide sf_s
vibe sf_log
if windowed = 0 sf_file
set wvat 0
copy wview wvat half 54 2073600
paint wview
nap 15
vibe sf_pump
feel wev wea web
if wev = 9 sf_closed
if wev != 0 sf_pump
slide sf_logged
vibe sf_closed
set wframes fr
slide sf_logged
vibe sf_file
set at 0
ink hname at stones
if fr >= 100 sf_n2
push hname at 48
if fr >= 10 sf_n2
push hname at 48
vibe sf_n2
num hname at fr
ink hname at .bmp\0
dump half 2073654 hname ok
vibe sf_logged
if lat > 65000 sf_end
ink log lat frame\s
num log lat fr
ink log lat \sscore\s
num log lat score
ink log lat \sstone\s
num log lat px
ink log lat \s
num log lat pz
ink log lat \n
vibe sf_end
done
