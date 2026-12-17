-- solution.yap: wc-style counter, prints "lines words bytes" for FILE
-- build ./yap solution.yap sol, run ./sol FILE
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
add i 1
if c != 10 notnl
add lines 1
vibe notnl
if c = 10 gap
if c = 32 gap
if c = 9 gap
if inw = 1 loop
set inw 1
add words 1
slide loop
vibe gap
set inw 0
slide loop
vibe report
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
