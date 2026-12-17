-- yap fps: a tiny Counter-Strike style shooter. wasd move, arrows or j/l turn, space jump, click or f shoot, esc quits
window 480 300 yap fps
tape scr 576000
tape map 256
tape fmap 128
tape font 294
tape str 128
tape held 128
tape arrows 8
tape shot 24000
tape thud 16000
row sinq 257
row zbuf 480
row ex 6
row ey 6
row ealive 6
row ehit 6
row eleft 6
row eright 6
row edepth 6
stash at
stash i
stash j
stash k
stash t
stash u
stash v
stash w
stash c
stash x
stash y
stash n
stash ev
stash kx
stash ky
stash px
stash py
stash ang
stash dirx
stash diry
stash planex
stash planey
stash camx
stash rdx
stash rdy
stash adx
stash ady
stash nx
stash ny
stash ddx
stash ddy
stash sdx
stash sdy
stash fr
stash mapx
stash mapy
stash steps
stash cell
stash side
stash perp
stash lineh
stash half
stash mid
stash top
stash bot
stash wx
stash texy
stash col
stash base
stash hp
stash score
stash wave
stash alive
stash flash
stash hurt
stash jz
stash vz
stash speed
stash mx
stash my
stash relx
stash rely
stash det
stash txn
stash tyn
stash tx
stash ty
stash sxp
stash size
stash wd
stash left
stash right
stash r
stash amp
stash phase
stash ta
stash s
stash sv
stash st2
stash mr
stash m1
stash m2
stash qa
stash qb
stash qn
stash qr
stash q1
stash q2
stash sa
stash so
stash sx2
stash t2
stash rx
stash ry
stash rw
stash rh
stash rc
stash rx2
stash ry2
stash gch
stash gx
stash gy
stash gs
stash gc
stash gi
stash gr
stash gb2
stash gcol
stash tx2
stash ty2
stash ts
stash tc
stash sl
stash ti2
stash dead
set at 0
ink map at ################
ink map at #..............#
ink map at #..##....A..#..#
ink map at #..#........#..#
ink map at #.....BB.......#
ink map at #..............#
ink map at #..A......####.#
ink map at #.........#....#
ink map at #..BB.....#.A..#
ink map at #..............#
ink map at #....####......#
ink map at #....#.........#
ink map at #....#...BB....#
ink map at #..............#
ink map at #..............#
ink map at ################
drop sinq 0 0
drop sinq 1 2
drop sinq 2 3
drop sinq 3 5
drop sinq 4 6
drop sinq 5 8
drop sinq 6 9
drop sinq 7 11
drop sinq 8 13
drop sinq 9 14
drop sinq 10 16
drop sinq 11 17
drop sinq 12 19
drop sinq 13 20
drop sinq 14 22
drop sinq 15 24
drop sinq 16 25
drop sinq 17 27
drop sinq 18 28
drop sinq 19 30
drop sinq 20 31
drop sinq 21 33
drop sinq 22 34
drop sinq 23 36
drop sinq 24 38
drop sinq 25 39
drop sinq 26 41
drop sinq 27 42
drop sinq 28 44
drop sinq 29 45
drop sinq 30 47
drop sinq 31 48
drop sinq 32 50
drop sinq 33 51
drop sinq 34 53
drop sinq 35 55
drop sinq 36 56
drop sinq 37 58
drop sinq 38 59
drop sinq 39 61
drop sinq 40 62
drop sinq 41 64
drop sinq 42 65
drop sinq 43 67
drop sinq 44 68
drop sinq 45 70
drop sinq 46 71
drop sinq 47 73
drop sinq 48 74
drop sinq 49 76
drop sinq 50 77
drop sinq 51 79
drop sinq 52 80
drop sinq 53 82
drop sinq 54 83
drop sinq 55 85
drop sinq 56 86
drop sinq 57 88
drop sinq 58 89
drop sinq 59 91
drop sinq 60 92
drop sinq 61 94
drop sinq 62 95
drop sinq 63 97
drop sinq 64 98
drop sinq 65 99
drop sinq 66 101
drop sinq 67 102
drop sinq 68 104
drop sinq 69 105
drop sinq 70 107
drop sinq 71 108
drop sinq 72 109
drop sinq 73 111
drop sinq 74 112
drop sinq 75 114
drop sinq 76 115
drop sinq 77 117
drop sinq 78 118
drop sinq 79 119
drop sinq 80 121
drop sinq 81 122
drop sinq 82 123
drop sinq 83 125
drop sinq 84 126
drop sinq 85 128
drop sinq 86 129
drop sinq 87 130
drop sinq 88 132
drop sinq 89 133
drop sinq 90 134
drop sinq 91 136
drop sinq 92 137
drop sinq 93 138
drop sinq 94 140
drop sinq 95 141
drop sinq 96 142
drop sinq 97 144
drop sinq 98 145
drop sinq 99 146
drop sinq 100 147
drop sinq 101 149
drop sinq 102 150
drop sinq 103 151
drop sinq 104 152
drop sinq 105 154
drop sinq 106 155
drop sinq 107 156
drop sinq 108 157
drop sinq 109 159
drop sinq 110 160
drop sinq 111 161
drop sinq 112 162
drop sinq 113 164
drop sinq 114 165
drop sinq 115 166
drop sinq 116 167
drop sinq 117 168
drop sinq 118 170
drop sinq 119 171
drop sinq 120 172
drop sinq 121 173
drop sinq 122 174
drop sinq 123 175
drop sinq 124 177
drop sinq 125 178
drop sinq 126 179
drop sinq 127 180
drop sinq 128 181
drop sinq 129 182
drop sinq 130 183
drop sinq 131 184
drop sinq 132 185
drop sinq 133 186
drop sinq 134 188
drop sinq 135 189
drop sinq 136 190
drop sinq 137 191
drop sinq 138 192
drop sinq 139 193
drop sinq 140 194
drop sinq 141 195
drop sinq 142 196
drop sinq 143 197
drop sinq 144 198
drop sinq 145 199
drop sinq 146 200
drop sinq 147 201
drop sinq 148 202
drop sinq 149 203
drop sinq 150 204
drop sinq 151 205
drop sinq 152 206
drop sinq 153 207
drop sinq 154 207
drop sinq 155 208
drop sinq 156 209
drop sinq 157 210
drop sinq 158 211
drop sinq 159 212
drop sinq 160 213
drop sinq 161 214
drop sinq 162 215
drop sinq 163 215
drop sinq 164 216
drop sinq 165 217
drop sinq 166 218
drop sinq 167 219
drop sinq 168 220
drop sinq 169 220
drop sinq 170 221
drop sinq 171 222
drop sinq 172 223
drop sinq 173 224
drop sinq 174 224
drop sinq 175 225
drop sinq 176 226
drop sinq 177 227
drop sinq 178 227
drop sinq 179 228
drop sinq 180 229
drop sinq 181 229
drop sinq 182 230
drop sinq 183 231
drop sinq 184 231
drop sinq 185 232
drop sinq 186 233
drop sinq 187 233
drop sinq 188 234
drop sinq 189 235
drop sinq 190 235
drop sinq 191 236
drop sinq 192 237
drop sinq 193 237
drop sinq 194 238
drop sinq 195 238
drop sinq 196 239
drop sinq 197 239
drop sinq 198 240
drop sinq 199 241
drop sinq 200 241
drop sinq 201 242
drop sinq 202 242
drop sinq 203 243
drop sinq 204 243
drop sinq 205 244
drop sinq 206 244
drop sinq 207 245
drop sinq 208 245
drop sinq 209 245
drop sinq 210 246
drop sinq 211 246
drop sinq 212 247
drop sinq 213 247
drop sinq 214 248
drop sinq 215 248
drop sinq 216 248
drop sinq 217 249
drop sinq 218 249
drop sinq 219 249
drop sinq 220 250
drop sinq 221 250
drop sinq 222 250
drop sinq 223 251
drop sinq 224 251
drop sinq 225 251
drop sinq 226 252
drop sinq 227 252
drop sinq 228 252
drop sinq 229 252
drop sinq 230 253
drop sinq 231 253
drop sinq 232 253
drop sinq 233 253
drop sinq 234 254
drop sinq 235 254
drop sinq 236 254
drop sinq 237 254
drop sinq 238 254
drop sinq 239 255
drop sinq 240 255
drop sinq 241 255
drop sinq 242 255
drop sinq 243 255
drop sinq 244 255
drop sinq 245 255
drop sinq 246 256
drop sinq 247 256
drop sinq 248 256
drop sinq 249 256
drop sinq 250 256
drop sinq 251 256
drop sinq 252 256
drop sinq 253 256
drop sinq 254 256
drop sinq 255 256
drop sinq 256 256
set at 0
ink font at NQQ_QQQ^QQ^QQ^NQPPPQN\\RQQQR\\_PP^PP__PP^PPPNQPWQQOQQQ_QQQNDDDDDNGBBBBRLQRTXTRQPPPPPP_Q[UUQQQQQYUSQQNQQQQQN^QQ^PPPNQQQURM^QQ^TRQOPPNAA^_DDDDDDQQQQQQNQQQQQJDQQQUUUJQQJDJQQQQJDDDD_ABDHP_NQSUYQNDLDDDDNNQABDH__BDBAQNBFJR_BB_P^AAQNFHP^QQN_ABDHHHNQQNQQNNQQOABL@@@@@@@@@@@@LL@LL@LL@DDDDD@D@@@_@@@AABDHPP
set c 0
vibe fm_letters
set t c
add t 'A
set u c
add u 1
drop fmap t u
set t c
add t 'a
drop fmap t u
add c 1
if c < 26 fm_letters
set c 0
vibe fm_digits
set t c
add t '0
set u c
add u 27
drop fmap t u
add c 1
if c < 10 fm_digits
drop fmap 32 37
drop fmap '. 38
drop fmap ': 39
drop fmap '! 40
drop fmap '- 41
drop fmap '/ 42
seed
amp
-- gunshot: decaying noise; hit: low thump
set i 0
set amp 30000
vibe mk_shot
roll r 65536
set s r
mul s amp
shr s 16
set v amp
mul v 32768
shr v 16
sub s v
drop shot i s
add i 1
shr s 8
drop shot i s
add i 1
mul amp 65180
shr amp 16
if i < 24000 mk_shot
set i 0
set amp 30000
set phase 0
vibe mk_thud
add phase 23000000
set ta phase
shr ta 16
if ta < 32768 th_up
set t 65535
sub t ta
set ta t
vibe th_up
shl ta 1
set s ta
mul s amp
shr s 16
set v amp
mul v 32767
shr v 16
sub s v
drop thud i s
add i 1
shr s 8
drop thud i s
add i 1
mul amp 65300
shr amp 16
if i < 16000 mk_thud
vibe restart
set px 384
set py 384
set ang 128
set hp 100
set score 0
set wave 0
set jz 0
set vz 0
set dead 0
do spawn
-- one frame: read every pending event, move, think, draw
vibe frame
feel ev kx ky
if ev = 0 update
if ev = 9 quit
if ev = 1 key_down
if ev = 4 key_up
if ev = 2 fire
slide frame
vibe key_down
if kx = 27 quit
if kx = 32 jump
if kx = 'f fire
if kx = 'r try_restart
set v 1
slide key_set
vibe key_up
set v 0
vibe key_set
if kx >= 0xF704 frame
if kx >= 0xF700 key_arrow
if kx >= 128 frame
drop held kx v
slide frame
vibe key_arrow
set t kx
sub t 0xF700
drop arrows t v
slide frame
vibe try_restart
if dead = 0 frame
slide restart
vibe jump
if dead = 1 frame
if jz != 0 frame
set vz 15
slide frame
vibe fire
if dead = 1 frame
set flash 4
bump shot 24000
set k 0
vibe fire_check
grab t ealive k
if t = 0 fire_next
grab t eleft k
if t > 240 fire_next
grab t eright k
if t <= 240 fire_next
grab t edepth k
grab u zbuf 240
if t >= u fire_next
drop ealive k 0
drop ehit k 0
add score 1
bump thud 16000
slide frame
vibe fire_next
add k 1
if k < 6 fire_check
slide frame
vibe update
if dead = 1 draw
set sa ang
do sin
set diry so
set sa ang
add sa 256
do sin
set dirx so
-- turning
grab t arrows 2
grab u held 'j
or t u
if t = 0 no_left
sub ang 14
vibe no_left
grab t arrows 3
grab u held 'l
or t u
if t = 0 no_right
add ang 14
vibe no_right
and ang 1023
-- walking with wall sliding
set m1 dirx
set m2 26
do smul8
set mx mr
set m1 diry
do smul8
set my mr
grab t held 'w
grab u arrows 0
or t u
if t = 0 no_fwd
set nx px
add nx mx
set ny py
add ny my
do try_move
vibe no_fwd
grab t held 's
grab u arrows 1
or t u
if t = 0 no_back
set nx px
sub nx mx
set ny py
sub ny my
do try_move
vibe no_back
grab t held 'd
if t = 0 no_sr
set nx px
sub nx my
set ny py
add ny mx
do try_move
vibe no_sr
grab t held 'a
if t = 0 no_sl
set nx px
add nx my
set ny py
sub ny mx
do try_move
vibe no_sl
-- jumping
add jz vz
if jz = 0 grounded
sub vz 1
if jz < 0x80000000 grounded
set jz 0
set vz 0
vibe grounded
if jz != 0 jz_ok
set vz 0
vibe jz_ok
if flash = 0 enemies
sub flash 1
-- enemies walk toward you and hurt you up close
vibe enemies
set alive 0
set k 0
vibe en_loop
grab t ealive k
if t = 0 en_next
add alive 1
grab mx ex k
grab my ey k
set nx mx
if px > mx en_xp
sub nx 3
slide en_xd
vibe en_xp
add nx 3
vibe en_xd
set t my
shr t 8
mul t 16
set u nx
shr u 8
add t u
grab cell map t
if cell != '. en_y
drop ex k nx
vibe en_y
grab mx ex k
set ny my
if py > my en_yp
sub ny 3
slide en_yd
vibe en_yp
add ny 3
vibe en_yd
set t ny
shr t 8
mul t 16
set u mx
shr u 8
add t u
grab cell map t
if cell != '. en_near
drop ey k ny
vibe en_near
grab mx ex k
grab my ey k
set t px
sub t mx
set u py
sub u my
set sv t
do sabs
set t sv
set sv u
do sabs
add t sv
if t > 110 en_next
add hurt 1
if hurt < 12 en_next
set hurt 0
if hp < 5 you_die
sub hp 5
slide en_next
vibe you_die
set hp 0
set dead 1
vibe en_next
add k 1
if k < 6 en_loop
if alive != 0 draw
do spawn
vibe draw
do render
paint scr
nap 4
slide frame
vibe quit
dip 0
-- movement with collision: move each axis only into open floor
vibe try_move
set t py
shr t 8
mul t 16
set u nx
shr u 8
add t u
grab cell map t
if cell != '. tm_y
set px nx
vibe tm_y
set t ny
shr t 8
mul t 16
set u px
shr u 8
add t u
grab cell map t
if cell != '. tm_done
set py ny
vibe tm_done
done
vibe spawn
add wave 1
drop ex 0 3200
drop ey 0 640
drop ealive 0 1
drop ex 1 3456
drop ey 1 2176
drop ealive 1 1
drop ex 2 896
drop ey 2 3200
drop ealive 2 1
drop ex 3 2176
drop ey 3 3456
drop ealive 3 1
drop ex 4 3456
drop ey 4 3456
drop ealive 4 1
drop ex 5 1920
drop ey 5 1920
drop ealive 5 1
done
-- signed helpers: numbers are 32-bit two's complement
vibe sar8
if sv < 0x80000000 sar_pos
set st2 0
sub st2 sv
shr st2 8
set sv 0
sub sv st2
done
vibe sar_pos
shr sv 8
done
vibe sabs
if sv < 0x80000000 sabs_end
set st2 0
sub st2 sv
set sv st2
vibe sabs_end
done
vibe smul8
set mr m1
mul mr m2
set sv mr
do sar8
set mr sv
done
vibe sdiv8
set qn 0
set qa q1
if qa < 0x80000000 sd1
set qa 0
sub qa q1
xor qn 1
vibe sd1
set qb q2
if qb < 0x80000000 sd2
set qb 0
sub qb q2
xor qn 1
vibe sd2
if qb = 0 sd_inf
shl qa 8
div qa qb
slide sd_sign
vibe sd_inf
set qa 0xFFFFFF
vibe sd_sign
set qr qa
if qn = 0 sd_end
set qr 0
sub qr qa
vibe sd_end
done
vibe sin
set sx2 sa
and sx2 1023
if sx2 < 256 s_q1
if sx2 < 512 s_q2
if sx2 < 768 s_q3
set t2 1024
sub t2 sx2
grab so sinq t2
slide s_neg
vibe s_q3
set t2 sx2
sub t2 512
grab so sinq t2
vibe s_neg
set t2 0
sub t2 so
set so t2
done
vibe s_q2
set t2 512
sub t2 sx2
grab so sinq t2
done
vibe s_q1
grab so sinq sx2
done
-- the 3D view: one ray per screen column through the map grid
vibe render
set sa ang
do sin
set diry so
set sa ang
add sa 256
do sin
set dirx so
set m1 diry
set m2 169
do smul8
set planex 0
sub planex mr
set m1 dirx
do smul8
set planey mr
set mid 150
add mid jz
set x 0
vibe column
set camx x
mul camx 512
div camx 480
sub camx 256
set m1 planex
set m2 camx
do smul8
set rdx dirx
add rdx mr
set m1 planey
do smul8
set rdy diry
add rdy mr
set mapx px
shr mapx 8
set mapy py
shr mapy 8
set adx rdx
set nx 0
if adx < 0x80000000 cx1
set adx 0
sub adx rdx
set nx 1
vibe cx1
set ddx 0x3FFFFF
if adx = 0 cx2
set ddx 65536
div ddx adx
vibe cx2
set fr px
and fr 255
if nx = 1 cx3
set t 256
sub t fr
set fr t
vibe cx3
set sdx fr
mul sdx ddx
shr sdx 8
set ady rdy
set ny 0
if ady < 0x80000000 cy1
set ady 0
sub ady rdy
set ny 1
vibe cy1
set ddy 0x3FFFFF
if ady = 0 cy2
set ddy 65536
div ddy ady
vibe cy2
set fr py
and fr 255
if ny = 1 cy3
set t 256
sub t fr
set fr t
vibe cy3
set sdy fr
mul sdy ddy
shr sdy 8
set steps 0
vibe dda
if sdx < sdy dda_x
add sdy ddy
set side 1
if ny = 1 dy_neg
add mapy 1
slide dda_check
vibe dy_neg
sub mapy 1
slide dda_check
vibe dda_x
add sdx ddx
set side 0
if nx = 1 dx_neg
add mapx 1
slide dda_check
vibe dx_neg
sub mapx 1
vibe dda_check
set t mapy
mul t 16
add t mapx
grab cell map t
if cell != '. dda_hit
add steps 1
if steps < 40 dda
vibe dda_hit
set perp sdx
sub perp ddx
if side = 0 perp_ok
set perp sdy
sub perp ddy
vibe perp_ok
if perp >= 16 perp_min
set perp 16
vibe perp_min
drop zbuf x perp
set lineh 76800
div lineh perp
set half lineh
shr half 1
set top 0
if half >= mid top_ok
set top mid
sub top half
vibe top_ok
set bot mid
add bot half
if bot <= 300 bot_ok
set bot 300
vibe bot_ok
set m1 perp
set m2 rdy
set wx py
if side = 0 wx_go
set m2 rdx
set wx px
vibe wx_go
do smul8
add wx mr
and wx 255
set base 9211020
if cell != 'A base_b
set base 3030176
vibe base_b
if cell != 'B base_s
set base 11819570
vibe base_s
if side = 0 base_fog
shr base 1
and base 0x7F7F7F
vibe base_fog
if perp < 1400 base_done
shr base 1
and base 0x7F7F7F
vibe base_done
set at x
mul at 4
set y 0
vibe ceil
if y >= top wall
pack scr at 2760218
add at 1916
add y 1
slide ceil
vibe wall
if y >= bot floor
set texy y
add texy half
sub texy mid
mul texy 256
div texy lineh
set col base
set t texy
and t 63
if t < 5 mortar
set t texy
shr t 6
and t 1
mul t 32
add t wx
and t 63
if t >= 4 brick
vibe mortar
shr col 1
and col 0x7F7F7F
vibe brick
pack scr at col
add at 1916
add y 1
slide wall
vibe floor
if y >= 300 col_done
pack scr at 3948614
add at 1916
add y 1
slide floor
vibe col_done
add x 1
if x < 480 column
-- enemies as standing figures, hidden behind nearer walls
set k 0
vibe sprite
drop eleft k 0
drop eright k 0
grab t ealive k
if t = 0 sprite_next
grab relx ex k
sub relx px
grab rely ey k
sub rely py
set m1 diry
set m2 relx
do smul8
set txn mr
set m1 dirx
set m2 rely
do smul8
sub txn mr
set m1 planex
set m2 rely
do smul8
set tyn mr
set m1 planey
set m2 relx
do smul8
sub tyn mr
set m1 planex
set m2 diry
do smul8
set det mr
set m1 dirx
set m2 planey
do smul8
sub det mr
set q1 txn
set q2 det
do sdiv8
set tx qr
set q1 tyn
do sdiv8
set ty qr
if ty >= 0x80000000 sprite_next
if ty < 40 sprite_next
drop edepth k ty
set q1 tx
set q2 ty
do sdiv8
set m1 qr
set m2 240
do smul8
set sxp 240
add sxp mr
set size 76800
div size ty
set wd size
shr wd 2
set left sxp
sub left wd
set right sxp
add right wd
if left < 0x80000000 left_ok
set left 0
vibe left_ok
if right < 0x80000000 right_pos
set right 0
vibe right_pos
if right <= 480 right_ok
set right 480
vibe right_ok
if left >= right sprite_next
drop eleft k left
drop eright k right
set c left
vibe sp_col
grab t zbuf c
if ty >= t sp_col_next
set half size
shr half 1
set y mid
add y half
set top mid
if half > mid sp_top0
sub top half
slide sp_top1
vibe sp_top0
set top 0
vibe sp_top1
set t size
shr t 2
add top t
if y <= 300 sp_bot
set y 300
vibe sp_bot
set at top
mul at 480
add at c
mul at 4
set n top
set u size
shr u 3
add u top
vibe sp_px
if n >= y sp_col_next
set col 3828526
if n >= u sp_paint
set col 9221350
vibe sp_paint
pack scr at col
add at 1916
add n 1
slide sp_px
vibe sp_col_next
add c 1
if c < right sp_col
vibe sprite_next
add k 1
if k < 6 sprite
-- gun, flash, crosshair, health and score
set rx 236
set ry 145
set rw 8
set rh 2
set rc 16777215
do rect
set rx 239
set ry 142
set rw 2
set rh 8
do rect
set rx 252
set ry 250
set rw 40
set rh 50
set rc 5263440
do rect
if flash = 0 no_flash
set rx 260
set ry 232
set rw 24
set rh 18
set rc 4251903
do rect
vibe no_flash
set rx 10
set ry 284
set rw hp
set rh 8
set rc 2105568
do rect
set sl 0
ink str sl score\s
num str sl score
ink str sl \s\swave\s
num str sl wave
set tx2 10
set ty2 8
set ts 2
set tc 15787750
do text
if dead = 0 render_end
set sl 0
ink str sl you died. r to restart
set tx2 110
set ty2 120
set ts 2
set tc 2105568
do text
vibe render_end
done
vibe rect
set ry2 0
vibe rect_row
if ry2 >= rh rect_end
set at ry
add at ry2
mul at 480
add at rx
mul at 4
set rx2 0
vibe rect_px
pack scr at rc
add rx2 1
if rx2 < rw rect_px
add ry2 1
slide rect_row
vibe rect_end
done
vibe glyph
grab gi fmap gch
if gi = 0 glyph_end
sub gi 1
mul gi 7
set gr 0
vibe g_row
if gr >= 7 glyph_end
set t gi
add t gr
grab gb2 font t
sub gb2 64
set gcol 0
vibe g_col
set t 16
shr t gcol
and t gb2
if t = 0 g_next
set rx gcol
mul rx gs
add rx gx
set ry gr
mul ry gs
add ry gy
set rw gs
set rh gs
set rc gc
do rect
vibe g_next
add gcol 1
if gcol < 5 g_col
add gr 1
slide g_row
vibe glyph_end
done
vibe text
set ti2 0
vibe t_loop
if ti2 >= sl text_end
grab gch str ti2
set gx ti2
mul gx 6
mul gx ts
add gx tx2
set gy ty2
set gs ts
set gc tc
do glyph
add ti2 1
slide t_loop
vibe text_end
done
