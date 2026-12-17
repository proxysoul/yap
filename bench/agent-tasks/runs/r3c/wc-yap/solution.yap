-- wc.yap: print lines, words and bytes of FILE
tape name 1024
tape buf 65536
tape out 64
stash got
stash at
stash i
stash c
stash lines
stash words
stash inword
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
if c = 10 lnl
if c = 32 spc
if c = 9 spc
if inword = 1 cont
add words 1
set inword 1
vibe cont
add i 1
slide loop
vibe lnl
add lines 1
vibe spc
set inword 0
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
dip 1
