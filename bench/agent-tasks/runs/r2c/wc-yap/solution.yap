-- wc: print lines, words and bytes of the file named by argument 1
tape path 1024
tape buf 65536
tape out 64
stash got
stash n
stash lc
stash wc
stash inw
stash i
stash c
stash at
arg path 1 got
if got = 0 fail
slurp buf path n
if n = 0xFFFFFFFF fail
set lc 0
set wc 0
set inw 0
set i 0
vibe scan
if i >= n counted
grab c buf i
if c = 10 newline
if c = 32 blank
if c = 9 blank
if inw != 0 step
set inw 1
add wc 1
vibe step
add i 1
slide scan
vibe newline
add lc 1
vibe blank
set inw 0
slide step
vibe counted
set at 0
num out at lc
ink out at \s
num out at wc
ink out at \s
num out at n
ink out at \n
spill out at
dip 0
vibe fail
dip 1
