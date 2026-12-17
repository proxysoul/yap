window 960 600 Hood engine
tape fn 128
stash fpos
stash ev
stash aa
stash bb
stash now
stash until
stash start
scene .play/atlas.scn
node 0 lens
node 1 runner
node 2 hips
node 3 chest
node 4 head
lens 0 42500
position 0 0 1320 2050
rotation 0 0 0 0
position 1 0 0 0
clock start
add until start 1800
set fpos 0
ink fn fpos .play/native.tiff\0
samples 3
frame 4000
renderfps 0
vibe test
feel ev aa bb
if ev = 9 exit
if aa = 27 exit
clock now
if now >= until save
sub now start
begin
rotation 1 0 now 0
present
nap 8
slide test
vibe save
counter aa
set fpos 0
num fn fpos aa
spill fn fpos
set fpos 0
ink fn fpos .play/native.tiff\0
capture fn
vibe exit
dip 0
