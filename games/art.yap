-- yap art: paint a procedural landscape, save it as art.bmp, then draw any BMP sprite on top
window 640 400 yap art
tape px 1024000
tape bmp 1024056
tape img 4194304
tape name 1024
stash at
stash i
stash j
stash t
stash u
stash x
stash y
stash c
stash r
stash g
stash b
stash h
stash a
stash s
stash v
stash k
stash n
stash w
stash hh
stash dx
stash dy
stash cx
stash cy
stash rad
stash seed
stash layer
stash period
stash amp
stash base
stash off
stash bpp
stash top
stash row
stash p
stash q
stash got
stash ok
stash ev
stash ex
stash ey
stash rx
stash ry
stash rw
stash rh
stash rc
stash rx2
stash ry2
-- sky: a vertical gradient from deep blue to warm orange
set y 0
vibe sky
set r y
mul r 200
div r 400
add r 20
set g y
mul g 120
div g 400
add g 30
set b 400
sub b y
mul b 110
div b 400
add b 60
set rc b
shl rc 16
set t g
shl t 8
or rc t
or rc r
set rx 0
set ry y
set rw 640
set rh 1
do rect
add y 1
if y < 400 sky
-- sun: every pixel within 46 of the centre
set cx 470
set cy 72
set rad 2116
set y 26
vibe sun_row
set x 424
vibe sun_px
set dx x
if x >= cx sun_dx
set dx cx
sub dx x
slide sun_dx2
vibe sun_dx
sub dx cx
vibe sun_dx2
set dy y
if y >= cy sun_dy
set dy cy
sub dy y
slide sun_dy2
vibe sun_dy
sub dy cy
vibe sun_dy2
mul dx dx
mul dy dy
add dx dy
if dx > rad sun_next
set at y
mul at 640
add at x
mul at 4
pack px at 0x70D8FF
vibe sun_next
add x 1
if x < 518 sun_px
add y 1
if y < 120 sun_row
-- three mountain ranges from smooth value noise, far to near
set layer 0
vibe range
set period 160
set amp 150
set base 150
set rc 0x5A3A2E
set seed 11
if layer = 0 range_go
set period 96
set amp 120
set base 210
set rc 0x3A2A22
set seed 29
if layer = 1 range_go
set period 56
set amp 90
set base 280
set rc 0x1E1612
set seed 47
vibe range_go
set x 0
vibe col
set i x
div i period
set t x
mod t period
mul t 256
div t period
set s t
mul s t
set u 768
sub u t
sub u t
mul s u
shr s 16
set k i
do hash
set a h
add k 1
do hash
set b h
set u 256
sub u s
mul a u
mul b s
add a b
shr a 8
mul a amp
shr a 8
set top base
sub top a
set rx x
set ry top
set rw 1
set rh 400
sub rh top
do rect
add x 1
if x < 640 col
add layer 1
if layer < 3 range
-- save the picture as a BMP any tool can open
set at 0
ink bmp at BM
pack bmp at 1024054
pack bmp at 0
pack bmp at 54
pack bmp at 40
pack bmp at 640
pack bmp at 0xFFFFFE70
pack bmp at 0x00200001
pack bmp at 0
pack bmp at 1024000
pack bmp at 2835
pack bmp at 2835
pack bmp at 0
pack bmp at 0
set i 0
vibe save
grab r px i
add i 1
grab g px i
add i 1
grab b px i
add i 2
push bmp at b
push bmp at g
push bmp at r
push bmp at 255
if i < 1024000 save
set at 0
ink name at art.bmp\0
dump bmp 1024054 name ok
-- load a sprite: any 32-bit BMP named on the command line
arg name 1 got
if got = 0 show
slurp img name got
if got = 0xFFFFFFFF show
set p 10
do u32
set off v
set p 18
do u32
set w v
set p 22
do u32
set hh v
set top 0
if hh < 0x80000000 bottom_up
set top 1
set u 0
sub u hh
set hh u
vibe bottom_up
set p 28
do u32
and v 0xFFFF
set bpp v
if bpp != 32 show
set row w
mul row 4
set y 0
vibe sp_row
set q y
if top = 1 sp_down
set q hh
sub q 1
sub q y
vibe sp_down
mul q row
add q off
set x 0
vibe sp_px
set p x
mul p 4
add p q
grab b img p
add p 1
grab g img p
add p 1
grab r img p
add p 1
grab a img p
if a < 128 sp_next
set rc b
shl rc 16
set t g
shl t 8
or rc t
or rc r
set rx x
mul rx 3
add rx 40
set ry y
mul ry 3
add ry 220
set rw 3
set rh 3
do rect
vibe sp_next
add x 1
if x < w sp_px
add y 1
if y < hh sp_row
vibe show
vibe wait
paint px
feel ev ex ey
if ev = 9 bye
if ev = 1 key
nap 16
slide wait
vibe key
if ex = 'q bye
slide wait
vibe bye
dip 0
-- k + seed -> h in 0..255
vibe hash
set h k
mul h 374761393
set u seed
mul u 668265263
add h u
set u h
shr u 13
xor h u
mul h 1274126177
set u h
shr u 16
xor h u
and h 255
done
-- 4 little-endian bytes of img at p -> v
vibe u32
set v 0
set n 3
vibe u32_loop
set t p
add t n
grab c img t
shl v 8
or v c
if n = 0 u32_end
sub n 1
slide u32_loop
vibe u32_end
done
vibe rect
set ry2 0
vibe rect_row
if ry2 >= rh rect_end
set at ry
add at ry2
mul at 640
add at rx
mul at 4
set rx2 0
vibe rect_px
pack px at rc
add rx2 1
if rx2 < rw rect_px
add ry2 1
slide rect_row
vibe rect_end
done
