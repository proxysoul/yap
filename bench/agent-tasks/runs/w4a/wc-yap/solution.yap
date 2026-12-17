-- wc: prints lines, words and bytes of FILE (arg 1)
stash got
stash n
stash i
stash c
stash ln
stash wd
stash inw
stash at
tape name 4096
tape data 65536
tape out 64
arg name 1 got
if got = 0 fail
slurp data name got
if got = 0xFFFFFFFF fail
set n got
set i 0
set ln 0
set wd 0
set inw 0
vibe top
if i >= n report
grab c data i
if c = 10 lf
if c = 32 sp
if c = 9 sp
if inw = 1 nxt
add wd 1
set inw 1
slide nxt
vibe lf
add ln 1
vibe sp
set inw 0
vibe nxt
add i 1
slide top
vibe report
set at 0
num out at ln
ink out at \s
num out at wd
ink out at \s
num out at n
ink out at \n
spill out at
dip 0
vibe fail
dip 1
