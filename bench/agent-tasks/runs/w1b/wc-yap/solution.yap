stash got
stash pos
stash cur
stash lines
stash words
stash inword
stash nbytes
stash at
tape name 256
tape buf 65536
tape out 64
arg name 1 got
if got = 0 nofile
slurp buf name got
if got = 0xFFFFFFFF nofile
set nbytes got
set pos 0
set lines 0
set words 0
set inword 0
vibe loop
if pos >= got count
grab cur buf pos
if cur = 10 nl
if cur = 32 sp
if cur = 9 sp
if inword = 1 nextc
add words 1
set inword 1
vibe nextc
add pos 1
slide loop
vibe nl
add lines 1
vibe sp
set inword 0
slide nextc
vibe count
set at 0
num out at lines
ink out at \s
num out at words
ink out at \s
num out at nbytes
ink out at \n
spill out at
dip 0
vibe nofile
dip 1
