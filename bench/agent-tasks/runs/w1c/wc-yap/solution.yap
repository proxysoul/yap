-- wc-style counter: lines, words, bytes of FILE
stash lines
stash words
stash bytes
stash inw
stash i
stash c
stash got
stash at
tape fname 512
tape data 65536
tape out 64
arg fname 1 got
if got = 0 bad
slurp data fname got
if got = 0xFFFFFFFF bad
set bytes got
set i 0
vibe loop
if i >= bytes fin
grab c data i
if c = 10 nl
if c = 32 sep
if c = 9 sep
if inw != 0 step
set inw 1
add words 1
slide step
vibe step
add i 1
slide loop
vibe nl
add lines 1
vibe sep
set inw 0
add i 1
slide loop
vibe fin
set at 0
num out at lines
ink out at \s
num out at words
ink out at \s
num out at bytes
ink out at \n
spill out at
dip 0
vibe bad
dip 1
