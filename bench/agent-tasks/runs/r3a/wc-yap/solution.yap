-- wc: print lines, words and bytes of FILE
tape name 256
tape buf 65536
tape out 64
stash got
stash at
stash n
stash i
stash c
stash inw
stash lines
stash words
arg name 1 got
if got = 0 nofile
slurp buf name n
if n = 0xFFFFFFFF nofile
set i 0
set inw 0
set lines 0
set words 0
vibe loop
if i >= n report
grab c buf i
if c = 10 addl
if c = 32 sep
if c = 9 sep
if inw = 1 next
set inw 1
add words 1
slide next
vibe sep
set inw 0
slide next
vibe addl
add lines 1
slide sep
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
vibe nofile
dip 1
