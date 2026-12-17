-- yap piano: play the keys, or press space for a memory game
tape screen 4096
tape keys 16
tape pcm 26460
tape keymap 128
tape wl 9
tape gl 8
row wn 9
row gb 8
row incs 15
row seq 64
stash at
stash i
stash k
stash ki
stash got
stash nt
stash t
stash c
stash r
stash lit
stash littime
stash mode
stash say
stash len
stash pos
stash score
stash best
stash inc
stash phase
stash ph
stash ta
stash tb
stash amp
stash s
stash v
stash j
stash n
stash step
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
seed
raw
amp
set lit 99
yap \e[2J\e[?25l
do draw
vibe tick
nap 20
if littime = 0 listen
sub littime 1
if littime != 0 listen
set lit 99
do draw
vibe listen
peep keys 16 got
set ki 0
vibe key
if ki >= got tick
grab k keys ki
add ki 1
if k = 'q quit
if k = 3 quit
if k = 32 start
if k >= 128 key
grab nt keymap k
if nt = 0 key
sub nt 1
do press
if mode != 2 key
grab t seq pos
if t != nt wrong
add pos 1
if pos < len key
set score len
if score <= best kept
set best score
vibe kept
set say 3
do draw
nap 700
slide round
vibe wrong
set mode 0
set say 4
do draw
slide key
vibe start
set len 0
set score 0
vibe round
roll r 9
grab t wn r
push seq len t
set mode 1
set say 1
set lit 99
do draw
nap 500
set step 0
vibe show
grab nt seq step
do press
nap 380
set lit 99
set littime 0
do draw
nap 140
add step 1
if step < len show
set mode 2
set pos 0
set say 2
do draw
peep keys 16 got
slide tick
vibe quit
yap \e[2J\e[H\e[?25hlater
dip 0
-- play one note: synthesize it, send it to the speakers, light its key
vibe press
do tone
bump pcm 26460
set lit nt
set littime 12
do draw
done
-- 0.6 seconds of a soft triangle tone with its octave, plucked envelope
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
-- draw the whole screen into one tape, then write it once
vibe draw
set at 0
ink screen at \e[H\e[1;35m  yap piano\e[0m   play: a s d f g h j k l  w e t y u o   space: memory game   q: quit\e[K\n\e[K\n
ink screen at \s\s\s\s
set i 0
vibe db
grab t gb i
if t = 99 db_gap
if t = lit db_lit
ink screen at \e[47;30m[\s
grab c gl i
push screen at c
ink screen at \s]\e[0m\s
slide db_next
vibe db_lit
ink screen at \e[45;97m[\s
grab c gl i
push screen at c
ink screen at \s]\e[0m\s
slide db_next
vibe db_gap
ink screen at \s\s\s\s\s\s
vibe db_next
add i 1
if i < 8 db
ink screen at \e[K\n
set n 0
vibe dw_row
set i 0
vibe dw
ink screen at |
grab t wn i
if t = lit dw_lit
ink screen at \s\s
slide dw_label
vibe dw_lit
ink screen at \e[45;97m\s\s
vibe dw_label
if n = 0 dw_char
ink screen at _
slide dw_end
vibe dw_char
grab c wl i
push screen at c
vibe dw_end
ink screen at \s\s\e[0m
add i 1
if i < 9 dw
ink screen at |\e[K\n
add n 1
if n < 2 dw_row
ink screen at \e[K\n
if say = 0 say_free
if say = 1 say_listen
if say = 2 say_turn
if say = 3 say_nice
ink screen at \e[31mwrong note. game over at round\s
num screen at len
ink screen at . space to try again\e[0m
slide said
vibe say_free
ink screen at free play. press space to start the memory game
slide said
vibe say_listen
ink screen at \e[33mlisten... round\s
num screen at len
ink screen at \e[0m
slide said
vibe say_turn
ink screen at \e[36myour turn: play the\s
num screen at len
ink screen at \snote(s) back\e[0m
slide said
vibe say_nice
ink screen at \e[32mnice! next round\e[0m
vibe said
ink screen at \e[K\n\e[Kscore\s
num screen at score
ink screen at \s\s\sbest\s
num screen at best
ink screen at \e[K\n
spill screen at
done
