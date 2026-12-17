tape name 256
tape buf 65536
tape out 64
stash got
stash at
stash c
stash lines
stash words
stash inword
stash i
arg name 1 got
if got = 0 nofile
slurp buf name got
if got = 0xFFFFFFFF nofile
set i 0
set lines 0
set words 0
set inword 0
vibe scan
if i >= got report
grab c buf i
if c = 10 sep
if c = 32 sep
if c = 9 sep
if inword = 1 next
set inword 1
add words 1
slide next
vibe sep
set inword 0
if c != 10 next
add lines 1
vibe next
add i 1
slide scan
vibe report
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