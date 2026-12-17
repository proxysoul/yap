-- wc: print lines, words and bytes of FILE
tape name 256
tape buf 65536
tape out 64
stash got
stash i
stash c
stash lines
stash words
stash inword
stash at
arg name 1 got
if got = 0 nofile
slurp buf name got
if got = 0xFFFFFFFF nofile
set i 0
set lines 0
set words 0
set inword 0
vibe loop
if i >= got fin
grab c buf i
add i 1
if c = 10 nl
if c = 32 ws
if c = 9 ws
if inword = 1 loop
set inword 1
add words 1
slide loop
vibe nl
add lines 1
set inword 0
slide loop
vibe ws
set inword 0
slide loop
vibe fin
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
