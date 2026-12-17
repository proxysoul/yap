-- wc: prints lines, words and bytes of FILE, exits 1 if it cannot be read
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
set i 0
set lines 0
set words 0
set inw 0
vibe loop
if i >= n write
grab c data i
if c = 32 sp
if c = 9 sp
if c = 10 nl
if inw = 1 next
set inw 1
add words 1
slide next
vibe sp
set inw 0
slide next
vibe nl
add lines 1
set inw 0
slide next
vibe next
add i 1
slide loop
vibe write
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
