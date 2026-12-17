tape wave 800000
stash at
stash n
stash noise
stash wind
stash phase
stash chirp
stash tick
stash sample
stash t
stash note
stash surge
stash rumble
ink wave at RIFF
pack wave at 793836
ink wave at WAVEfmt\s
pack wave at 16
pack wave at 65537
pack wave at 22050
pack wave at 44100
pack wave at 1048578
ink wave at data
pack wave at 793800
vibe loop
roll noise 400
sub noise 200
mul wind 247
sar wind 8
add wind noise
set sample wind
mod tick n 99225
if tick > 17500 insects
mod t tick 4700
if t > 2500 insects
mul note t 13300
add note 370000000
add phase note
shr chirp phase 20
sub chirp 2048
abs chirp
sub chirp 1024
mul t 2
sub t 2500
abs t
sub t 2500 t
mul chirp t
sar chirp 11
add sample chirp
vibe insects
roll noise 1850
sub noise 925
add sample noise
mul rumble 252
sar rumble 8
add rumble noise
if n < 124000 rain_only
sub surge n 124000
if surge >= 74000 rain_only
sub surge 74000 surge
shr surge 8
mul t rumble surge
sar t 8
add sample t
vibe rain_only
push wave at sample
shr sample 8
push wave at sample
add n 1
if n < 396900 loop
spill wave at
dip
