-- yap piano: a window with a playable two-octave keyboard and a memory game
window 960 420 yap piano
tape px 1612800
tape pcm 26460
tape keymap 128
tape fmap 128
tape font 294
tape str 128
tape wl 9
tape gl 8
row wn 9
row gb 8
row incs 15
row seq 64
stash at
stash i
stash k
stash nt
stash t
stash u
stash c
stash g
stash r
stash ev
stash ex
stash ey
stash lit
stash littime
stash mode
stash msg
stash len
stash pos
stash score
stash best
stash step
stash inc
stash phase
stash ph
stash ta
stash tb
stash amp
stash s
stash v
stash j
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
stash tx
stash ty
stash ts
stash tc
stash sl
stash ti2
stash wt
stash wn2
drop keymap 'a 1
drop keymap 'w 2
drop keymap 's 3
drop keymap 'e 4
drop keymap 'd 5
drop keymap 'f 6
drop keymap 't 7
drop keymap 'g 8
drop keymap 'y 9
drop keymap 'h 10
drop keymap 'u 11
drop keymap 'j 12
drop keymap 'k 13
drop keymap 'o 14
drop keymap 'l 15
drop wl 0 'A
drop wl 1 'S
drop wl 2 'D
drop wl 3 'F
drop wl 4 'G
drop wl 5 'H
drop wl 6 'J
drop wl 7 'K
drop wl 8 'L
drop gl 0 87
drop gl 1 69
drop gl 2 32
drop gl 3 84
drop gl 4 89
drop gl 5 85
drop gl 6 32
drop gl 7 79
drop wn 0 0
drop wn 1 2
drop wn 2 4
drop wn 3 5
drop wn 4 7
drop wn 5 9
drop wn 6 11
drop wn 7 12
drop wn 8 14
drop gb 0 1
drop gb 1 3
drop gb 2 99
drop gb 3 6
drop gb 4 8
drop gb 5 10
drop gb 6 99
drop gb 7 13
drop incs 0 50960238
drop incs 1 53990491
drop incs 2 57200933
drop incs 3 60602278
drop incs 4 64205876
drop incs 5 68023757
drop incs 6 72068660
drop incs 7 76354085
drop incs 8 80894335
drop incs 9 85704563
drop incs 10 90800821
drop incs 11 96200119
drop incs 12 101920476
drop incs 13 107980983
drop incs 14 114401866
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
set lit 99
do draw
-- main loop: one event at a time, plus the timer that switches a lit key off
vibe tick
feel ev ex ey
if ev = 9 quit
if ev = 1 onkey
if ev = 2 onclick
if littime = 0 idle
sub littime 1
if littime != 0 idle
set lit 99
do draw
vibe idle
nap 8
slide tick
vibe onkey
if ex = 'q quit
if ex = 27 quit
if ex = 32 start
if ex >= 128 tick
grab nt keymap ex
if nt = 0 tick
sub nt 1
slide played
vibe onclick
if ey < 150 tick
if ey >= 380 tick
if ey >= 290 hit_white
set g 0
vibe hit_black
grab t gb g
if t = 99 hb_next
set u g
add u 1
mul u 100
sub u 2
if ex < u hb_next
add u 60
if ex >= u hb_next
set nt t
slide played
vibe hb_next
add g 1
if g < 8 hit_black
vibe hit_white
if ex < 30 tick
set t ex
sub t 30
div t 100
if t >= 9 tick
grab nt wn t
vibe played
do press
if mode != 2 tick
grab t seq pos
if t != nt wrong
add pos 1
if pos < len tick
set score len
if score <= best kept
set best score
vibe kept
set msg 3
do draw
set wt 60
do wait
slide round
vibe wrong
set mode 0
set msg 4
do draw
slide tick
vibe start
set len 0
set score 0
vibe round
if len >= 64 perfect
roll r 9
grab t wn r
push seq len t
set mode 1
set msg 1
set lit 99
do draw
set wt 50
do wait
set step 0
vibe show
grab nt seq step
do press
set wt 38
do wait
set lit 99
set littime 0
do draw
set wt 14
do wait
add step 1
if step < len show
set mode 2
set pos 0
set msg 2
do draw
slide tick
vibe perfect
set mode 0
set msg 5
do draw
slide tick
vibe quit
dip 0
-- wait wt times 10 ms while the window keeps answering
vibe wait
set wn2 0
vibe wait_loop
feel ev ex ey
if ev = 9 quit
nap 10
add wn2 1
if wn2 < wt wait_loop
done
-- one note: synthesize it, play it, light its key
vibe press
do tone
bump pcm 26460
set lit nt
set littime 30
do draw
done
vibe tone
grab inc incs nt
set phase 0x40000000
set amp 0
set i 0
set j 0
vibe tn
add phase inc
set ph phase
shr ph 16
set ta ph
if ph < 32768 tn_up
set ta 65535
sub ta ph
vibe tn_up
shl ta 1
set ph phase
shl ph 1
shr ph 16
set tb ph
if ph < 32768 tn_up2
set tb 65535
sub tb ph
vibe tn_up2
shl tb 1
mul ta 3
add ta tb
shr ta 2
if i >= 256 tn_decay
add amp 117
slide tn_mix
vibe tn_decay
mul amp 65510
shr amp 16
vibe tn_mix
set s ta
mul s amp
shr s 16
set v amp
mul v 32767
shr v 16
sub s v
drop pcm j s
add j 1
shr s 8
drop pcm j s
add j 1
add i 1
if i < 13230 tn
done
-- drawing: rectangles, 5x7 letters, text and the whole screen
vibe rect
set ry2 0
vibe rect_row
if ry2 >= rh rect_end
set at ry
add at ry2
mul at 960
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
add gx tx
set gy ty
set gs ts
set gc tc
do glyph
add ti2 1
slide t_loop
vibe text_end
done
vibe draw
set rx 0
set ry 0
set rw 960
set rh 420
set rc 2365972
do rect
set sl 0
ink str sl yap piano
set tx 30
set ty 28
set ts 5
set tc 15787750
do text
set sl 0
ink str sl score\s
num str sl score
ink str sl \s\sbest\s
num str sl best
set tx 600
set ty 40
set ts 2
set tc 10521740
do text
if msg = 0 say_free
if msg = 1 say_listen
if msg = 2 say_turn
if msg = 3 say_nice
if msg = 5 say_perfect
set sl 0
ink str sl wrong note! game over at round\s
num str sl len
set tc 7434744
slide said
vibe say_free
set sl 0
ink str sl play with keys or mouse. space starts the memory game
set tc 10521740
slide said
vibe say_listen
set sl 0
ink str sl listen... round\s
num str sl len
set tc 1428730
slide said
vibe say_turn
set sl 0
ink str sl your turn: play the\s
num str sl len
ink str sl \snotes back
set tc 15787750
slide said
vibe say_nice
set sl 0
ink str sl nice! next round
set tc 8445514
slide said
vibe say_perfect
set sl 0
ink str sl perfect! all 64 rounds. space to play again
set tc 0x80DE4A
slide said
vibe said
set tx 30
set ty 104
set ts 2
do text
set i 0
vibe dw
set rx i
mul rx 100
add rx 30
set ry 150
set rw 96
set rh 230
set rc 15528176
grab t wn i
if t != lit dw_paint
set rc 10045676
vibe dw_paint
do rect
grab gch wl i
set gx i
mul gx 100
add gx 70
set gy 336
set gs 3
set gc 9207674
if t != lit dw_label
set gc 15528176
vibe dw_label
do glyph
add i 1
if i < 9 dw
set g 0
vibe db
grab t gb g
if t = 99 db_next
set rx g
add rx 1
mul rx 100
sub rx 2
set ry 150
set rw 60
set rh 140
set rc 2761248
if t != lit db_paint
set rc 10045676
vibe db_paint
do rect
grab gch gl g
set gx g
add gx 1
mul gx 100
add gx 23
set gy 258
set gs 2
set gc 10521740
do glyph
vibe db_next
add g 1
if g < 8 db
set sl 0
ink str sl keys a s d f g h j k l and w e t y u o. space: memory game. q quits
set tx 30
set ty 396
set ts 2
set tc 10521740
do text
paint px
done
