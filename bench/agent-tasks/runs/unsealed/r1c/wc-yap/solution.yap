-- wc: print lines, words and bytes of FILE (usage: sol FILE)
tape name 256
tape buf 65536
tape out 64
stash got
stash at
stash i
stash c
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
vibe scan
if i >= got scanned
grab c buf i
if c = 10 nl
if c = 32 sep
if c = 9 sep
if inw != 0 advance
set inw 1
add words 1
slide advance
vibe nl
add lines 1
vibe sep
set inw 0
vibe advance
add i 1
slide scan
vibe scanned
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
