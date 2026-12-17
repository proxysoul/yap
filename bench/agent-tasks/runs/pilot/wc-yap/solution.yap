tape name 256
tape buf 65536
tape out 64
stash got
stash size
stash i
stash c
stash lines
stash words
stash inword
stash at
arg name 1 got
if got = 0 nofile
slurp buf name size
if size = 0xFFFFFFFF nofile
set lines 0
set words 0
set inword 0
set i 0
vibe loop
if i >= size counted
grab c buf i
add i 1
if c = 10 isnl
if c = 32 isspace
if c = 9 isspace
if inword != 0 loop
set inword 1
add words 1
slide loop
vibe isnl
add lines 1
vibe isspace
set inword 0
slide loop
vibe counted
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
