row keyBits 65536
tape chunk 1048576
tape profile 2048
stash hash
stash previousHash
stash newWorker
stash fileIx
stash pressedBit
stash held
stash trigger
stash hotSize
stash mark
stash prevPressed
stash hintTime
stash statsOn
stash interval
stash pendingKey
stash action
stash pulse
stash track
stash pad
stash hashN
stash hashByte
stash counterId
stash watching
vibe session_start
drop keyBits 'w 1
drop keyBits 's 2
drop keyBits 'a 4
drop keyBits 'd 8
drop keyBits 32 16
drop keyBits 'e 32
drop keyBits 'r 64
drop keyBits 'c 128
drop keyBits 'j 512
drop keyBits 'f 1024
drop keyBits 'q 2048
drop keyBits 63234 4096
drop keyBits 63235 8192
drop keyBits 'b 16384
set worker 0
set pos 0
ink path pos .play/court\0
attach worker path ok
if ok = 0 launch_error
do hash_sources
set previousHash hash
set pos 0
ink savePath pos .play/court.hot\0
done
vibe hash_sources
set hash 2166136261
set pos 0
ink path pos games/hood/court.yap\0
do sample_source
set pos 0
ink path pos games/hood/ledges.yap\0
do sample_source
set pos 0
ink path pos games/hood/sites.yap\0
do sample_source
set pos 0
ink path pos games/hood/motion.yap\0
do sample_source
set pos 0
ink path pos games/hood/contact.yap\0
do sample_source
set pos 0
ink path pos games/hood/relief.yap\0
do sample_source
done
vibe sample_source
slurp chunk path hashN
if hashN > 1048576 missing_source
set fileIx 0
vibe hash_next
if fileIx >= hashN hash_end
grab hashByte chunk fileIx
xor hash hashByte
mul hash 16777619
add fileIx 1
slide hash_next
vibe missing_source
xor hash 0xFFFFFFFF
vibe hash_end
done
vibe inputs
set it 0
set trigger 0
set pulse 0
set pressed 0
vibe events
feel ev aa bb
if ev = 0 states
if ev = 9 leave
if ev = 2 click
if ev = 1 down
if ev != 4 more
if aa >= 65536 more
if aa < 65 released
if aa > 90 released
add aa 32
vibe released
grab pressedBit keyBits aa
xor pressedBit 0xFFFFFFFF
and held pressedBit
if aa >= 32 key_up
slide more
vibe key_up
if aa >= 128 more
drop actions aa 0
slide more
vibe click
if mouse = 1 shot_down
if aa < 760 take_mouse
if bb < 638 take_mouse
if aa < 937 gesture
if takeHasRig = 0 click_test
set aa 'm
slide take_control
vibe click_test
set trigger 1
slide more
vibe shot_down
set pulse 4
slide more
vibe take_mouse
set mouse 1
cursor 1
slide more
tape actions 128
vibe down
if aa = 27 escape
if aa = 9 toggle_cursor
if aa < 65 lowered
if aa > 90 lowered
add aa 32
vibe lowered
if aa >= 65536 more
grab pressedBit keyBits aa
or held pressedBit
or pressed pressedBit
if aa >= 128 more
grab action actions aa
if action != 0 more
drop actions aa 1
slide take_control
vibe game_keys
if aa = 'p gesture
if aa = 'h help_key
if aa = 't track_key
if aa = 'g gpu_key
if aa = 'v quality_key
slide more
vibe gesture
set trigger 1
set mouse 0
cursor 0
slide more
vibe escape
if motion = 1 end_motion
if mouse = 0 leave
vibe toggle_cursor
xor mouse 1
cursor mouse
slide more
vibe help_key
xor help 1
slide more
vibe track_key
xor track 1
slide more
vibe gpu_key
xor statsOn 1
renderfps statsOn
slide more
vibe quality_key
xor quality 1
if quality = 1 high
samples 2
frame 2000
slide more
vibe high
samples 2
frame 4000
vibe more
add it 1
if it < 96 events
vibe states
sense deltaX deltaY pointerFlags buttons
and focus pointerFlags 0x40000000
if focus != 0 active_keys
if oldFocus = 0 inactive
set action 0
vibe clear_keys
drop actions action 0
add action 1
if action < 128 clear_keys
set mouse 0
cursor 0
set held 0
set pressed 0
vibe inactive
set buttons 0
set pointerFlags 0
vibe active_keys
set oldFocus focus
or pressed held
and keyState pressed 255
shr modeState pressed 8
and tmp pointerFlags 131072
if tmp = 0 no_sprint
or modeState 1
vibe no_sprint
if mouse != 0 mouse_move
set deltaX 0
set deltaY 0
and tmp buttons 2
if tmp = 0 finish_keys
set mouse 1
cursor 1
vibe mouse_move
and tmp buttons 1
if tmp = 0 no_fire
or modeState 4
vibe no_fire
and tmp buttons 2
or modeState tmp
or modeState pulse
if tmp = 0 finish_keys
sdiv deltaX 2
sdiv deltaY 2
vibe finish_keys
pick keyState 255 trigger = 1
done
vibe session_step
set length 0
push request length 254
push request length modeState
push request length keyState
pack request length deltaX
pack request length deltaY
if replay != 0 send_input
mod interval stepNo 20
if interval != 0 send_input
if stepNo = 0 send_input
do hash_sources
if hash = previousHash send_input
set previousHash hash
xor newWorker worker 1
set pos 0
if newWorker = 1 build_second
build games/hood/court.yap .play/live0 ok
ink path pos .play/live0\0
slide staged
vibe build_second
build games/hood/court.yap .play/live1 ok
ink path pos .play/live1\0
vibe staged
if ok = 0 rejected
attach newWorker path ok
if ok = 0 rollback
set length 0
push request length 254
or tmp modeState 128
push request length tmp
copy request length reply 344 428
push request length keyState
pack request length deltaX
pack request length deltaY
exchange newWorker request length reply 2048 ok
if ok = 0 rollback
detach worker
set worker newWorker
add buildNo 1
set status 1
slide save_counts
vibe rollback
detach newWorker
set length 0
push request length 254
push request length modeState
push request length keyState
pack request length deltaX
pack request length deltaY
vibe rejected
set status 0
vibe send_input
exchange worker request length reply 2048 ok
if ok != 1 launch_error
vibe save_counts
mod interval stepNo 30
if interval != 0 session_end
unpack hotSize reply 900
if hotSize > 286 launch_error
mul hotSize 4
add hotSize 8
set pos 0
copy profile pos reply 896 hotSize
dump profile pos savePath ok
vibe session_end
done
vibe launch_error
set pos 0
num text pos ok
ink text pos \sSimulation failed at frame\s
num text pos stepNo
ink text pos \n
spill text pos
cursor 0
detach worker
dip 1
vibe readout
sub runtime now lastFps
if runtime < 500 no_fps
counter rendered
sub fps rendered lastCount
mul fps 1000
div fps runtime
set lastCount rendered
set lastFps now
set pos 0
ink text pos   \s
num text pos fps
ink text pos \sFPS   /   METAL\0
label 1 text
set pos 0
ink titleText pos Hood Raider   /   LIVE\s
num titleText pos buildNo
if status = 1 caption_ok
ink titleText pos   EDIT FAILED - last build kept
vibe caption_ok
push titleText pos 0
caption titleText
vibe no_fps
if motion = 1 end_hud
mod tmp stepNo 8
if tmp != 0 end_hud
set pos 0
ink text pos   HOOD RAIDER    /    \s
copy text pos reply 772 86
push text pos 0
label 0 text
set pos 0
if help = 1 keys_help
ink text pos   H   Controls     Tab   Mouse     V   Quality     G   GPU     B   Springs     P   Motion\0
slide label_help
vibe keys_help
ink text pos   WASD   Shift run   Q crouch   Space jump   E mantle   J aim   F fire   R reset   C inspect   Esc quit\0
vibe label_help
label 2 text
vibe end_hud
done
