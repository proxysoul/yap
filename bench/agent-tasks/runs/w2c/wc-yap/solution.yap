-- wc: prints lines, words and bytes of FILE
stash got
stash n
stash i
stash c
stash lines
stash words
stash inword
stash at
tape name 4096
tape data 65536
tape out 64
arg name 1 got
if got = 0 fail
slurp data name got
if got = 0xFFFFFFFF fail
set n got
set lines 0
set words 0
set inword 0
set i 0
vibe loop
if i >= n write
grab c data i
if c != 10 notnl
add lines 1
vibe notnl
if c = 10 space
if c = 32 space
if c = 9 space
if inword = 1 next
add words 1
set inword 1
slide next
vibe space
set inword 0
vibe next
add i 1
slide loop
vibe write
set at 0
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
