stash got
stash n
stash i
stash c
stash ns
stash nl
stash num
stash total
stash best
stash found
stash bs
stash bl
stash at
tape name 4096
tape data 65536
tape out 128
arg name 1 got
slurp data name got
if got = 0xFFFFFFFF zero
set n got
slide go
vibe zero
set n 0
vibe go
vibe top
if i >= n finish
set ns i
vibe nameloop
if i >= n nameend
grab c data i
if c < 'A nameend
if c > 'z nameend
add i 1
slide nameloop
vibe nameend
set nl i
sub nl ns
add i 1
set num 0
vibe digloop
if i >= n digend
grab c data i
if c < '0' digend
if c > '9' digend
sub c 48
mul num num 10 c
add i 1
slide digloop
vibe digend
add total num
if found = 0 takebest
if num > best takebest
slide skipbest
vibe takebest
set best num
set bs ns
set bl nl
set found 1
vibe skipbest
vibe eol
if i >= n finish
grab c data i
add i 1
if c != 10 eol
slide top
vibe finish
set at 0
ink out at total\s
num out at total
drop out at 10
add at 1
if found = 0 nonebest
ink out at best\s
copy out at data bs bl
drop out at 10
add at 1
slide print
vibe nonebest
ink out at best\snone\n
vibe print
spill out at
dip 0
