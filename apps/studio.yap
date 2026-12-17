-- yap studio: an image editor with three layers, a brush and an eraser; opens and saves PNG and JPEG through ImageIO
-- ./studio photo.jpg outdir   opens the photo as the bottom layer; Save writes outdir/studio.png, studio.jpg and one PNG per layer
window 1020 600 yap studio
use glyph.yap
use ui.yap
tape px 2448000
tape lays 4992000
tape exp 1664000
row vis 3
row opa 3
row loff 3
row swatch 8
tape inpath 512
tape outdir 400
tape path 512
tape cf 8
tape cg 8
tape iio 8
tape fn 8
tape space 8
tape ctx 8
tape img 8
tape src 8
tape url 8
tape dest 8
tape kind 8
tape text 32
stash got
stash olen
stash ev
stash mx
stash my
stash lx
stash ly
stash down
stash tool
stash rad
stash pcol
stash cur
stash i
stash j
stash k
stash t
stash u
stash v
stash at
stash cx
stash cy
stash rx0
stash ry0
stash rx1
stash ry1
stash wat
stash lat
stash o
stash p
stash a
stash op
stash sa
stash inv
stash dr
stash dg
stash db
stash sr
stash sg
stash sb
stash toexp
stash sx
stash sy
stash yy
stash xx
stash x0
stash y0
stash x1
stash y1
stash ddx
stash ddy
stash r2
stash d2
stash val
stash n
stash step
stash adx
stash ady
stash iw
stash ih
stash dw
stash dh
stash ox
stash oy
stash r
stash ok
stash saved
set ui_w 1020
do glyph_init
plug cf /System/Library/Frameworks/CoreFoundation.framework/CoreFoundation
plug cg /System/Library/Frameworks/CoreGraphics.framework/CoreGraphics
plug iio /System/Library/Frameworks/ImageIO.framework/ImageIO
hook fn cg CGColorSpaceCreateDeviceRGB
ring fn space.0
drop swatch 0 0x1E1E2E
drop swatch 1 0xF38BA8
drop swatch 2 0xFAB387
drop swatch 3 0xF9E2AF
drop swatch 4 0xA6E3A1
drop swatch 5 0x89B4FA
drop swatch 6 0xCBA6F7
drop swatch 7 0xFFFFFF
drop vis 0 1
drop vis 1 1
drop vis 2 1
drop opa 0 255
drop opa 1 255
drop opa 2 170
drop loff 0 0
drop loff 1 1664000
drop loff 2 3328000
set tool 0
set rad 8
set pcol 0xF38BA8
set cur 1
do white_base
arg inpath 1 got
if got = 0 no_photo
do open_photo
vibe no_photo
arg outdir 2 olen
do draw_ui
set rx0 0
set ry0 0
set rx1 800
set ry1 520
do compose
paint px
vibe loop
feel ev mx my
if ev = 9 quit
if ev = 2 press
if ev = 6 drag
if ev = 3 lift
if ev = 1 keyp
nap 4
slide loop
vibe quit
dip 0
-- pressing: buttons on the panels, or the first dab of a stroke on the canvas
vibe press
if my < 44 top_bar
if mx < 200 side_panel
if mx < 210 loop
if my < 64 loop
set lx mx
sub lx 210
set ly my
sub ly 64
if lx >= 800 loop
if ly >= 520 loop
set down 1
set sx lx
set sy ly
do stamp
do region_dab
slide show
vibe drag
if down = 0 loop
set u mx
sub u 210
set v my
sub v 64
if u >= 800 loop
if v >= 520 loop
do stroke
set lx u
set ly v
slide show
vibe lift
set down 0
slide loop
vibe show
do compose
paint px
slide loop
vibe keyp
if mx = 'b pick_brush
if mx = 'e pick_eraser
if mx = '1 pick_l0
if mx = '2 pick_l1
if mx = '3 pick_l2
if mx = 's save_all
if mx = 'q quit
slide loop
vibe pick_brush
set tool 0
slide redraw_ui
vibe pick_eraser
set tool 1
slide redraw_ui
vibe pick_l0
set cur 0
slide redraw_ui
vibe pick_l1
set cur 1
slide redraw_ui
vibe pick_l2
set cur 2
slide redraw_ui
vibe redraw_ui
do draw_ui
paint px
slide loop
vibe top_bar
if mx < 800 loop
if mx < 900 save_all
slide save_all
vibe save_all
do save_files
do draw_ui
paint px
slide loop
vibe side_panel
if my < 70 loop
if my < 100 sp_tools
if my < 126 loop
if my < 156 sp_sizes
if my < 186 loop
if my < 266 sp_colors
if my < 300 loop
if my < 410 sp_layers
if my < 430 loop
if my < 460 sp_opacity
slide loop
vibe sp_tools
set tool 0
if mx < 100 redraw_ui
set tool 1
slide redraw_ui
vibe sp_sizes
set rad 3
if mx < 66 redraw_ui
set rad 8
if mx < 124 redraw_ui
set rad 16
slide redraw_ui
vibe sp_colors
set t mx
sub t 16
div t 44
if t >= 4 loop
set u my
sub u 186
div u 44
mul u 4
add t u
grab pcol swatch t
set tool 0
slide redraw_ui
vibe sp_layers
set t my
sub t 300
div t 36
if t >= 3 loop
if mx >= 50 sp_select
grab u vis t
xor u 1
drop vis t u
do draw_ui
set rx0 0
set ry0 0
set rx1 800
set ry1 520
slide show
vibe sp_select
set cur t
slide redraw_ui
vibe sp_opacity
grab u opa cur
if mx < 60 sp_less
if mx < 140 loop
add u 32
if u <= 255 sp_opa_set
set u 255
slide sp_opa_set
vibe sp_less
if u < 32 sp_zero
sub u 32
slide sp_opa_set
vibe sp_zero
set u 0
vibe sp_opa_set
drop opa cur u
do draw_ui
set rx0 0
set ry0 0
set rx1 800
set ry1 520
slide show
-- painting: a stroke is a line of round dabs two pixels apart from the last point to the mouse
vibe stroke
set adx u
sub adx lx
if u >= lx st_dx
set adx lx
sub adx u
vibe st_dx
set ady v
sub ady ly
if v >= ly st_dy
set ady ly
sub ady v
vibe st_dy
set n adx
if ady <= n st_n
set n ady
vibe st_n
set rx0 lx
if u >= rx0 st_r1
set rx0 u
vibe st_r1
set rx1 lx
if u <= rx1 st_r2
set rx1 u
vibe st_r2
set ry0 ly
if v >= ry0 st_r3
set ry0 v
vibe st_r3
set ry1 ly
if v <= ry1 st_r4
set ry1 v
vibe st_r4
do grow_region
if n = 0 st_last
set step 2
vibe st_loop
if step >= n st_last
set t adx
mul t step
div t n
set sx lx
if u >= lx st_px
sub sx t
slide st_py0
vibe st_px
add sx t
vibe st_py0
set t ady
mul t step
div t n
set sy ly
if v >= ly st_py
sub sy t
slide st_dab
vibe st_py
add sy t
vibe st_dab
do stamp
add step 2
slide st_loop
vibe st_last
set sx u
set sy v
do stamp
done
vibe region_dab
set rx0 sx
set rx1 sx
set ry0 sy
set ry1 sy
do grow_region
done
vibe grow_region
set t rad
add t 1
if rx0 < t gr_x0
sub rx0 t
slide gr_x1
vibe gr_x0
set rx0 0
vibe gr_x1
add rx1 t
add rx1 1
if rx1 <= 800 gr_y0
set rx1 800
vibe gr_y0
if ry0 < t gr_y0z
sub ry0 t
slide gr_y1
vibe gr_y0z
set ry0 0
vibe gr_y1
add ry1 t
add ry1 1
if ry1 <= 520 gr_end
set ry1 520
vibe gr_end
done
vibe stamp
set val pcol
or val 0xFF000000
if tool = 0 sm_go
set val 0
vibe sm_go
set r2 rad
mul r2 rad
set y0 0
if sy < rad sm_y0
set y0 sy
sub y0 rad
vibe sm_y0
set y1 sy
add y1 rad
add y1 1
if y1 <= 520 sm_y1
set y1 520
vibe sm_y1
set x0 0
if sx < rad sm_x0
set x0 sx
sub x0 rad
vibe sm_x0
set x1 sx
add x1 rad
add x1 1
if x1 <= 800 sm_x1
set x1 800
vibe sm_x1
grab o loff cur
set yy y0
vibe sm_row
if yy >= y1 sm_end
set ddy yy
sub ddy sy
mul ddy ddy
set xx x0
vibe sm_px
if xx >= x1 sm_next
set ddx xx
sub ddx sx
mul ddx ddx
add ddx ddy
if ddx > r2 sm_skip
set at yy
mul at 800
add at xx
mul at 4
add at o
pack lays at val
vibe sm_skip
add xx 1
slide sm_px
vibe sm_next
add yy 1
slide sm_row
vibe sm_end
done
-- compose: every visible layer over a checkerboard (or white for export), premultiplied alpha times layer opacity
vibe compose
set cy ry0
vibe cp_row
if cy >= ry1 cp_end
set cx rx0
set lat cy
mul lat 800
add lat cx
mul lat 4
set wat cy
add wat 64
mul wat 1020
add wat cx
add wat 210
mul wat 4
vibe cp_px
if cx >= rx1 cp_next
set dr 255
if toexp = 1 cp_white
set t cx
shr t 3
set u cy
shr u 3
xor t u
and t 1
if t = 0 cp_white
set dr 228
vibe cp_white
set dg dr
set db dr
set k 0
vibe cp_layer
if k >= 3 cp_store
grab t vis k
if t = 0 cp_lnext
grab o loff k
add o lat
unpack p lays o
set a p
shr a 24
if a = 0 cp_lnext
grab op opa k
set sr p
shr sr 16
and sr 255
set sg p
shr sg 8
and sg 255
set sb p
and sb 255
if op = 255 cp_full
mul sr op
div sr 255
mul sg op
div sg 255
mul sb op
div sb 255
mul a op
div a 255
vibe cp_full
set inv 255
sub inv a
mul dr inv
div dr 255
add dr sr
mul dg inv
div dg 255
add dg sg
mul db inv
div db 255
add db sb
vibe cp_lnext
add k 1
slide cp_layer
vibe cp_store
if toexp = 1 cp_rgb
set t db
shl t 16
set u dg
shl u 8
or t u
or t dr
pack px wat t
add lat 4
slide cp_adv
vibe cp_rgb
set t dr
shl t 16
set u dg
shl u 8
or t u
or t db
or t 0xFF000000
pack exp lat t
add wat 4
vibe cp_adv
add cx 1
slide cp_px
vibe cp_next
add cy 1
slide cp_row
vibe cp_end
done
vibe white_base
set at 0
vibe wb_loop
if at >= 1664000 wb_end
pack lays at 0xFFFFFFFF
slide wb_loop
vibe wb_end
done
-- ImageIO: read the photo, fit it to cover the canvas and draw it into the bottom layer
vibe open_photo
hook fn cf CFURLCreateFromFileSystemRepresentation
ring fn url.0 0 inpath got 0
hook fn iio CGImageSourceCreateWithURL
ring fn src.0 *url.0 0
hook fn iio CGImageSourceCreateImageAtIndex
ring fn img.0 *src.0 0 0
hook fn cg CGImageGetWidth
ring fn iw *img.0
hook fn cg CGImageGetHeight
ring fn ih *img.0
if iw = 0 op_end
if ih = 0 op_end
set dh 520
set dw iw
mul dw 520
div dw ih
if dw >= 800 op_fit
set dw 800
set dh ih
mul dh 800
div dh iw
vibe op_fit
set ox 0
sub ox dw
add ox 800
sar ox 1
set oy 0
sub oy dh
add oy 520
sar oy 1
hook fn cg CGBitmapContextCreate
ring fn ctx.0 lays 800 520 8 3200 *space.0 0x2002
hook fn cg CGContextDrawImage
ring fn r *ctx.0 ~ox ~oy ~dw ~dh *img.0
hook fn cf CFRelease
ring fn r *ctx.0
ring fn r *img.0
ring fn r *src.0
ring fn r *url.0
vibe op_end
done
-- saving: the composite as PNG and JPEG, and each layer with its own alpha as PNG
vibe save_files
if olen = 0 sv_end
set toexp 1
set rx0 0
set ry0 0
set rx1 800
set ry1 520
do compose
set toexp 0
set at 0
ink text at public.png\0
set at 0
copy path at outdir 0 olen
ink path at /studio.png\0
do write_image
set at 0
ink text at public.jpeg\0
set at 0
copy path at outdir 0 olen
ink path at /studio.jpg\0
do write_image
set k 0
vibe sv_layer
if k >= 3 sv_done
grab o loff k
set at 0
copy exp at lays o 1664000
set at 0
ink text at public.png\0
set at 0
copy path at outdir 0 olen
ink path at /layer-
set t k
add t '1
push path at t
ink path at .png\0
do write_image
add k 1
slide sv_layer
vibe sv_done
add saved 1
vibe sv_end
done
vibe write_image
hook fn cg CGBitmapContextCreate
ring fn ctx.0 exp 800 520 8 3200 *space.0 0x2002
hook fn cg CGBitmapContextCreateImage
ring fn img.0 *ctx.0
hook fn cf CFStringCreateWithCString
ring fn kind.0 0 text 0x08000100
set t 0
vibe wi_len
grab u path t
if u = 0 wi_have
add t 1
slide wi_len
vibe wi_have
hook fn cf CFURLCreateFromFileSystemRepresentation
ring fn url.0 0 path t 0
hook fn iio CGImageDestinationCreateWithURL
ring fn dest.0 *url.0 *kind.0 1 0
set ok 0
unpack t dest 0
if t = 0 wi_nodest
hook fn iio CGImageDestinationAddImage
ring fn r *dest.0 *img.0 0
hook fn iio CGImageDestinationFinalize
ring fn ok *dest.0
hook fn cf CFRelease
ring fn r *dest.0
vibe wi_nodest
hook fn cf CFRelease
ring fn r *url.0
ring fn r *kind.0
ring fn r *img.0
ring fn r *ctx.0
done
-- to_win: swatches are kept as 0xRRGGBB for the layers; the window wants 0xBBGGRR
vibe to_win
set t ui_c
shr t 16
and t 255
set u ui_c
and u 255
shl u 16
and ui_c 0xFF00
or ui_c t
or ui_c u
done
-- the panels: tools, sizes, colors, layers with an eye, opacity, save buttons
vibe draw_ui
set ui_x 0
set ui_y 44
set ui_wd 210
set ui_ht 556
set ui_c 0x1B1111
do ui_rect
set ui_x 210
set ui_y 44
set ui_wd 810
set ui_ht 20
do ui_rect
set ui_y 584
set ui_ht 16
do ui_rect
set ui_x 1010
set ui_y 64
set ui_wd 10
set ui_ht 520
do ui_rect
set ui_x 0
set ui_y 0
set ui_ht 44
set ui_c 0x251818
do ui_rect
set ui_x 18
set ui_y 13
set ui_c 0xF4D6CD
set ui_len 0
ink ui_str ui_len yap studio
do ui_text
set ui_x 800
set ui_y 8
set ui_wd 100
set ui_ht 28
set ui_c 0xFAB489
do ui_rect
set ui_x 814
set ui_y 13
set ui_c 0x1B1111
set ui_len 0
ink ui_str ui_len Save PNG
do ui_text
set ui_x 910
set ui_y 8
set ui_wd 100
set ui_ht 28
set ui_c 0xA1E3A6
do ui_rect
set ui_x 924
set ui_y 13
set ui_c 0x1B1111
set ui_len 0
ink ui_str ui_len Save JPG
do ui_text
if saved = 0 du_side
set ui_x 600
set ui_y 13
set ui_c 0xA1E3A6
set ui_len 0
ink ui_str ui_len saved
do ui_text
vibe du_side
set ui_x 16
set ui_y 52
set ui_c 0x9C847F
set ui_len 0
ink ui_str ui_len TOOLS
do ui_text
set ui_x 16
set ui_y 70
set ui_wd 80
set ui_ht 30
set ui_c 0x443231
if tool != 0 du_b1
set ui_c 0x705B58
vibe du_b1
do ui_rect
set ui_x 26
set ui_y 76
set ui_c 0xF4D6CD
set ui_len 0
ink ui_str ui_len Brush
do ui_text
set ui_x 104
set ui_y 70
set ui_wd 80
set ui_ht 30
set ui_c 0x443231
if tool != 1 du_b2
set ui_c 0x705B58
vibe du_b2
do ui_rect
set ui_x 114
set ui_y 76
set ui_c 0xF4D6CD
set ui_len 0
ink ui_str ui_len Eraser
do ui_text
set ui_x 16
set ui_y 108
set ui_c 0x9C847F
set ui_len 0
ink ui_str ui_len SIZE
do ui_text
set k 0
vibe du_size
if k >= 3 du_colors
set ui_x k
mul ui_x 58
add ui_x 16
set ui_y 126
set ui_wd 50
set ui_ht 30
set ui_c 0x443231
set t 3
if k = 0 du_s
set t 8
if k = 1 du_s
set t 16
vibe du_s
if t != rad du_s2
set ui_c 0x705B58
vibe du_s2
do ui_rect
set ui_y 132
add ui_x 20
set ui_c 0xF4D6CD
set ui_len 0
set t 'S
if k = 0 du_s3
set t 'M
if k = 1 du_s3
set t 'L
vibe du_s3
push ui_str ui_len t
do ui_text
add k 1
slide du_size
vibe du_colors
set ui_x 16
set ui_y 166
set ui_c 0x9C847F
set ui_len 0
ink ui_str ui_len COLOR
do ui_text
set k 0
vibe du_sw
if k >= 8 du_layers
set ui_x k
and ui_x 3
mul ui_x 44
add ui_x 16
set ui_y k
shr ui_y 2
mul ui_y 44
add ui_y 186
set ui_wd 38
set ui_ht 38
grab ui_c swatch k
if ui_c != pcol du_sw2
set ui_c 0xDCE0F5
do ui_rect
add ui_x 3
add ui_y 3
set ui_wd 32
set ui_ht 32
grab ui_c swatch k
vibe du_sw2
do ui_rect
add k 1
slide du_sw
vibe du_layers
set ui_x 16
set ui_y 280
set ui_c 0x9C847F
set ui_len 0
ink ui_str ui_len LAYERS
do ui_text
set k 0
vibe du_lay
if k >= 3 du_opa
set ui_x 16
set ui_y k
mul ui_y 36
add ui_y 300
set ui_wd 168
set ui_ht 32
set ui_c 0x443231
if k != cur du_l2
set ui_c 0x705B58
vibe du_l2
do ui_rect
set ui_x 24
set ui_y k
mul ui_y 36
add ui_y 308
set ui_wd 16
set ui_ht 16
set ui_c 0x5A4745
grab t vis k
if t = 0 du_l3
set ui_c 0xAFE2F9
vibe du_l3
do ui_rect
set ui_x 56
sub ui_y 1
set ui_c 0xF4D6CD
set ui_len 0
if k = 0 du_n0
if k = 1 du_n1
ink ui_str ui_len Glow
slide du_n3
vibe du_n0
ink ui_str ui_len Photo
slide du_n3
vibe du_n1
ink ui_str ui_len Ink
vibe du_n3
do ui_text
add k 1
slide du_lay
vibe du_opa
set ui_x 16
set ui_y 430
set ui_wd 40
set ui_ht 30
set ui_c 0x443231
do ui_rect
set ui_x 144
do ui_rect
set ui_x 31
set ui_y 436
set ui_c 0xF4D6CD
set ui_len 0
ink ui_str ui_len -
do ui_text
set ui_x 159
set ui_len 0
ink ui_str ui_len +
do ui_text
set ui_x 74
set ui_len 0
grab t opa cur
mul t 100
div t 255
num ui_str ui_len t
ink ui_str ui_len %
do ui_text
set ui_x 16
set ui_y 476
set ui_c 0x9C847F
set ui_len 0
ink ui_str ui_len b e 1 2 3 s keys
do ui_text
done
