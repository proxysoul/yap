-- wc: prints lines, words, bytes of FILE
tape name 256
tape buf 65536
tape out 64
stash got
stash size
stash at
stash i
stash c
stash lines
stash words
stash inw
arg name 1 got
if got = 0 nofile
slurp buf name size
if size = 0xFFFFFFFF nofile
set i 0
set lines 0
set words 0
set inw 0
vibe loop
if i >= size count_done
grab c buf i
add i 1
if c = 10 is_nl
if c = 32 is_sp
if c = 9 is_sp
if inw != 0 loop
set inw 1
add words 1
slide loop
vibe is_nl
add lines 1
vibe is_sp
set inw 0
slide loop
vibe count_done
set at 0
num out at lines
ink out at \s
num out at words
ink out at \s
num out at size
ink out at \n
spill out at
dip 0
vibe nofile
dip 1
