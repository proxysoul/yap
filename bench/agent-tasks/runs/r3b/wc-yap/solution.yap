-- wc: print lines, words and bytes of FILE as "lines words bytes"
-- lines = newline bytes; words = runs of bytes not space, tab or newline
tape name 256
tape buf 65536
tape out 64
stash got
stash at
stash c
stash i
stash lines
stash words
stash inw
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
if c = 10 nl
if c = 32 sp
if c = 9 sp
if inw != 0 next
add words 1
set inw 1
slide next
vibe nl
add lines 1
vibe sp
set inw 0
vibe next
add i 1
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
set at 0
ink out at wc: cannot read file\n
yell out at
dip 1
