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
