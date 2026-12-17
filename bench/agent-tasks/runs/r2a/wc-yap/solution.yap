-- wc: print lines, words and bytes of the file named by argument 1
tape name 4096
tape buf 65536
tape out 64
stash got
stash i
stash c
stash lines
stash words
stash inw
stash at
arg name 1 got
if got = 0 nofile
slurp buf name got
if got = 0xFFFFFFFF nofile
set lines 0
set words 0
set inw 0
set i 0
vibe loop
if i >= got fin
grab c buf i
add i 1
if c = 10 nl
if c = 32 ws
if c = 9 ws
if inw = 1 more
set inw 1
add words 1
slide loop
vibe more
slide loop
vibe ws
set inw 0
slide loop
vibe nl
add lines 1
set inw 0
slide loop
vibe fin
set at 0
num out at lines
ink out at \s
num out at words
ink out at \s
num out at got
ink out at \n
spill out at
dip 0
vibe nofile
dip 1
