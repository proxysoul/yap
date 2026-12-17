tape buf 65536
tape path 1024
tape out 128
stash n
stash i
stash p
stash c
stash ls
stash comma
stash inS
stash sc
stash total
stash hasBest
stash bestSc
stash bestS
stash bestL
stash got
stash at
arg path 1 got
if got = 0 nofile
slurp buf path n
if n = 0xFFFFFFFF nofile
set total 0
set ls 0
set inS 0
set sc 0
set comma 0
set hasBest 0
set i 0
vibe scan
if i >= n eof
unpack c buf i
and c 0xFF
set p i
add i 1
if c = 10 eol
if c = 13 scan
if c = 44 commahit
if inS = 0 scan
sub c 48
mul sc 10
add sc c
slide scan
vibe commahit
set comma p
set inS 1
set sc 0
slide scan
vibe eof
if inS = 0 output
slide eol
vibe eol
if inS = 0 nextline
add total sc
if hasBest = 0 newbest
if sc <= bestSc nextline
vibe newbest
set bestSc sc
set bestS ls
sub bestL comma ls
set hasBest 1
vibe nextline
set ls i
set inS 0
set sc 0
slide scan
vibe output
set at 0
ink out at total\s
num out at total
ink out at \n
ink out at best\s
if hasBest = 0 nobest
copy out at buf bestS bestL
slide print
vibe nobest
ink out at none
vibe print
ink out at \n
spill out at
dip 0
vibe nofile
dip 2
