-- wc: prints lines, words and bytes of FILE; exits 1 if it cannot be read
stash got
stash n
stash i
stash c
stash lines
stash words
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
vibe scan
if i >= n report
grab c data i
add i 1
if c = 10 newline
if c = 32 blank
if c = 9 blank
if inw != 0 scan
set inw 1
add words 1
slide scan
vibe newline
add lines 1
vibe blank
set inw 0
slide scan
vibe report
set at 0
num out at lines
ink out at \s
num out at words
ink out at \s
num out at n
ink out at \n
spill out at
dip 0
vibe fail
dip 1
