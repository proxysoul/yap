-- sum the scores of FILE (name,score lines) and report the best name
tape fname 1024
tape buf 65536
tape out 256
stash got
stash sz
stash i
stash ls
stash cm
stash sc
stash c
stash d
stash total
stash best
stash bs
stash bl
stash has
stash at
arg fname 1 got
if got = 0 usage
slurp buf fname sz
if sz = 0xFFFFFFFF nofile
set total 0
set best 0
set bs 0
set bl 0
set has 0
set i 0
set ls 0
set cm 0
set sc 0
vibe scan
if i >= sz eol
grab c buf i
if c = 10 eol
if c = 44 comma
if c < 48 skip
if c > 57 skip
mul sc 10
set d c
sub d 48
add sc d
vibe skip
add i 1
slide scan
vibe comma
set cm i
add i 1
slide scan
vibe eol
if i = ls eolempty
add total sc
if has = 0 take
if sc <= best eolempty
vibe take
set best sc
set bs ls
set bl cm
sub bl ls
set has 1
vibe eolempty
add i 1
set ls i
set cm 0
set sc 0
if i > sz finish
slide scan
vibe finish
set at 0
ink out at total\s
num out at total
ink out at \n
ink out at best\s
if has = 0 nonebest
copy out at buf bs bl
vibe printend
ink out at \n
spill out at
dip 0
vibe nonebest
ink out at none
slide printend
vibe usage
yap usage: sol FILE
dip 2
vibe nofile
yap cannot read file
dip 1
