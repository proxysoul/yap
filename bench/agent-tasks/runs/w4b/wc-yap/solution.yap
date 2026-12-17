-- solution.yap: prints "lines words bytes" of FILE, exit 1 if unreadable
-- lines = newline bytes, words = runs of bytes not space, tab or newline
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
vibe loop
if i >= n report
grab c data i
if c = 10 nl
if c = 32 ws
if c = 9 ws
if inw = 1 next
add words 1
set inw 1
slide next
vibe nl
add lines 1
vibe ws
set inw 0
vibe next
add i 1
slide loop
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
