stash size
stash lines
stash words
stash inword
stash i
stash c
stash got
stash at
tape name 512
tape dirchk 520
tape buf 65536
tape out 64
tape err 64
arg name 1 got
if got = 0 nofile
set at 0
copy dirchk at name 0 got
ink dirchk at /.
slurp buf dirchk size
if size != 0xFFFFFFFF nofile
slurp buf name size
if size = 0xFFFFFFFF nofile
set lines 0
set words 0
set inword 0
set i 0
vibe loop
if i >= size report
grab c buf i
if c = 10 sep
if c = 32 sep
if c = 9 sep
if inword != 0 next
set inword 1
add words 1
slide next
vibe sep
set inword 0
if c != 10 next
add lines 1
vibe next
add i 1
slide loop
vibe report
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
set at 0
ink err at cannot read file\n
yell err at
dip 1
