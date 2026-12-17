window 1120 700 Hood Raider
use stage.yap
use route.yap
use player.yap
use session.yap
use take.yap
tape text 512
tape option 160
tape test 64
tape savePath 256
tape reply 2048
tape request 512
tape titleText 512
stash ok
stash now
stash start
stash runtime
stash lastTick
stash lastFps
stash rendered
stash lastCount
stash fps
stash keyState
stash modeState
stash ev
stash aa
stash bb
stash replay
stash stepNo
stash it
stash active
stash lastMask
stash help
stash springMode
stash hit
stash pressed
stash cur
stash deltaX
stash deltaY
stash buttons
stash length
stash focus
stash oldFocus
stash mouse
stash showing
stash restore
stash worker
stash status
stash buildNo
stash testKey
stash jpg
stash imageIndex
stash live
stash elapsed
stash maxFrames
stash uiTimer
stash quality
stash lockOff
stash clockBase
stash nextTick
stash nextPaint
stash ms
stash version
stash inspect
stash motion
stash traceN
stash replayOffset
stash clipCount
stash capturePose
stash sceneTime
stash intro
stash initTime
stash idx
stash tmp
stash scratch
arg option 1 bytes
grab skinType option 0
if skinType = 's new_skin
if skinType = 'f fit_skin
if skinType = 'l private
scene assets/courier.scn
slide opened
vibe new_skin
scene .play/suit.scn
slide opened
vibe fit_skin
scene .play/refined.scn
slide opened
vibe private
scene .play/atlas.scn
vibe opened
arg test 2 bytes
grab replay test 0
samples 2
frame 2000
do scenery
do load_take
do angles
do audio_setup
do session_start
clock start
set lastFps start
counter lastCount
set lastTick start
set nextTick 0
set nextPaint 0
set stepNo 0
set status 1
vibe main
clock now
sub elapsed now start
mul ms elapsed 3
if ms >= nextTick simulate
nap 1
slide main
vibe simulate
add nextTick 50
sub tmp ms nextTick
if tmp > 0x80000000 regular
if tmp < 130 regular
set nextTick ms
vibe regular
do inputs
if replay = 0 user
do automate
vibe user
if motion = 1 play_take
do session_step
begin
do draw
slide hud
vibe play_take
begin
do take_frame
vibe hud
mod tmp elapsed 18000
set shade 1
if tmp < 4780 sky_ready
pick shade 0 tmp < 4980
vibe sky_ready
hidden 98 shade
do readout
present
add stepNo 1
if replay = 0 main
do snapshots
slide main
vibe leave
cursor 0
detach worker
dip 0
