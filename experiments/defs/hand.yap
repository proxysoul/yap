tape screen 4096
tape keys 16
tape pcm 26460
tape keymap 128
tape labels 15
row incs 15
row recent 8
stash at
stash i
stash j
stash t
stash c
stash k
stash ki
stash got
stash nt
stash lit
stash littime
stash count
stash recent_n
stash recent_h
stash inc
stash phase
stash ph
stash ta
stash tb
stash amp
stash s
stash v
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
set at 0
ink labels at AWSEDFTGYHUJKOL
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
if k >= 128 key
grab nt keymap k
if nt = 0 key
sub nt 1
set lit nt
set littime 15
add count 1
drop recent recent_h nt
add recent_h 1
and recent_h 7
if recent_n >= 8 recent_full
add recent_n 1
vibe recent_full
do tone
bump pcm 26460
do draw
slide key
vibe quit
yap \e[?25hlater
dip 0
-- shared: drawing and sound (plain yap, used by both versions)
vibe draw
set at 0
ink screen at \e[H\e[2Kyap piano mini   notes\s
num screen at count
ink screen at \e[K\n
set i 0
vibe dk
grab c labels i
if i = lit dk_lit
push screen at c
slide dk_next
vibe dk_lit
ink screen at \e[7m
push screen at c
ink screen at \e[0m
vibe dk_next
ink screen at \s
add i 1
if i < 15 dk
ink screen at \e[K\nrecent:\s
set j 0
vibe dr
if j >= recent_n dr_end
set t recent_h
sub t recent_n
add t j
and t 7
grab t recent t
grab c labels t
push screen at c
add j 1
slide dr
vibe dr_end
ink screen at \e[K\n
spill screen at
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
