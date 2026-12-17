tape layout 500000
tape poses 104833
tape gait 43009
tape path 256
tape sounds 310701
tape wav 44144
stash bytes
stash pos
stash cursorAt
stash asset
stash kind
stash w
stash u
stash v
stash yw
stash xx
stash yy
stash zz
stash countInBatch
stash hudWidth
stash hotFile
stash pointerFlags
stash skinType
vibe scenery
node 0 lens
node 1 runner
node 2 fill
node 3 relic
node 4 burst
node 5 ray
node 6 seal0
node 7 seal1
node 8 seal2
node 9 seal3
node 10 hips
node 11 chest
node 12 head
node 13 arm.L
node 14 elbow.L
node 15 arm.R
node 16 elbow.R
node 17 thigh.L
node 18 shin.L
node 19 foot.L
node 20 thigh.R
node 21 shin.R
node 22 foot.R
node 30 spring_chest.L
node 31 spring_chest.R
node 32 spring_glute.L
node 33 spring_glute.R
node 34 spring_braid_1
node 35 spring_braid_2
node 36 spring_braid_3
node 37 spring_braid_4
node 38 spring_braid_5
node 39 spring_braid_6
node 40 spring_braid_7
node 41 spring_strap_1.L
node 42 spring_strap_2.L
node 43 spring_strap_1.R
node 44 spring_strap_2.R
node 45 spring_pouch
node 46 spring_flap_1
node 47 spring_flap_2
node 48 spring_flap_3
node 50 hand.L
node 51 IndexF1.L
node 52 IndexF2.L
node 53 MiddleF1.L
node 54 MiddleF2.L
node 55 RingF1.L
node 56 RingF2.L
node 57 PinkyF1.L
node 58 PinkyF2.L
node 59 Thumb1.L
node 60 Thumb2.L
node 61 hand.R
node 62 IndexF1.R
node 63 IndexF2.R
node 64 MiddleF1.R
node 65 MiddleF2.R
node 66 RingF1.R
node 67 RingF2.R
node 68 PinkyF1.R
node 69 PinkyF2.R
node 70 Thumb1.R
node 71 Thumb2.R
node 80 prefab0
node 81 prefab1
node 82 prefab2
node 83 prefab3
node 84 prefab4
node 85 prefab5
node 86 prefab6
node 87 prefab7
node 88 prefab8
node 89 prefab9
node 90 prefab10
node 94 prefab14
node 95 prefab15
node 96 prefab16
node 97 prefab17
node 98 lightning
node 205 prefab18
node 206 prefab19
node 207 prefab20
node 208 prefab21
node 209 prefab22
node 210 prefab23
set pos 0
ink path pos assets/movements.bin\0
slurp poses path bytes
if bytes != 61824 bad_asset
set pos 0
ink path pos assets/gait.bin\0
slurp gait path pos
if pos != 43008 bad_asset
copy poses bytes gait 0 pos
set pos 0
ink path pos .play/grove\0
slurp layout path bytes
if bytes > 500000 bad_asset
if bytes < 66564 bad_asset
set kind 80
vibe templates
hidden kind 1
add kind 1
if kind = 91 skip_old
if kind < 98 templates
if kind = 98 start_scans
if kind <= 210 templates
slide laid_out
vibe skip_old
set kind 94
slide templates
vibe start_scans
set kind 205
slide templates
vibe laid_out
set cursorAt 66564
begin
batch
set countInBatch 0
vibe instance
if cursorAt >= bytes forest_done
unpack kind layout cursorAt
if kind > 23 bad_asset
if skinType = 's prefab_ok
pick kind 2 kind >= 14
pick kind 7 kind = 13
pick kind 8 kind > 10
vibe prefab_ok
add cursorAt 4
unpack xx layout cursorAt
add cursorAt 4
unpack yy layout cursorAt
add cursorAt 4
unpack zz layout cursorAt
add cursorAt 4
unpack u layout cursorAt
add cursorAt 4
unpack v layout cursorAt
add cursorAt 4
unpack w layout cursorAt
add cursorAt 4
unpack yw layout cursorAt
add cursorAt 4
if kind != 6 stamp
shr asset v 1
add yy asset
sub yy 1600
vibe stamp
add kind 80
if kind < 98 loaded_kind
add kind 107
vibe loaded_kind
clone kind
position 255 xx yy zz
scale 255 u v w
mul yw 17453
div yw 1000
rotation 255 0 yw 0
add countInBatch 1
if countInBatch < 192 instance
batch
set countInBatch 0
slide instance
vibe forest_done
batch
hidden 4 1
hidden 5 1
panel 0 22000 659000 445000 26000
panel 1 949000 659000 149000 25000
panel 2 22000 21000 714000 24000
panel 5 760000 21000 164000 24000
set pos 0
ink text pos   P   Motion test\0
label 5 text
panel 3 937000 21000 153000 24000
panel 4 551000 340000 16000 18000
set pos 0
ink text pos   HOOD RAIDER    /    LOST CANOPY\0
label 0 text
set pos 0
if skinType != 's standard_key
ink text pos   M   Original take\0
slide show_key
vibe standard_key
ink text pos   P   Motion test\0
vibe show_key
label 3 text
present
done
vibe bad_asset
yap Missing stage or clip data
dip 1
vibe audio_setup
set pos 0
ink path pos .play/sounds.pcm\0
slurp sounds path bytes
if bytes != 308700 bad_asset
set cursorAt 0
set asset 1
vibe effect_file
set pos 0
ink wav pos RIFF
pack wav pos 44136
ink wav pos WAVEfmt\s
pack wav pos 16
pack wav pos 65537
pack wav pos 22050
pack wav pos 44100
pack wav pos 1048578
ink wav pos data
pack wav pos 44100
copy wav pos sounds cursorAt 44100
set pos 0
ink path pos .play/fx
num path pos asset
ink path pos .wav\0
dump wav 44144 path ok
if ok = 0 bad_asset
add cursorAt 44100
add asset 1
if asset <= 7 effect_file
sound 0 .play/canopy.wav
sound 1 .play/fx1.wav
sound 2 .play/fx2.wav
sound 3 .play/fx3.wav
sound 4 .play/fx4.wav
sound 5 .play/fx5.wav
sound 6 .play/fx6.wav
sound 7 .play/fx7.wav
play 0 1
done
