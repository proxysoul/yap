-- wc: print lines, words and bytes of FILE
tape name 256
tape buf 65536
tape out 64
stash got
stash idx
stash ch
stash nlines
stash nwords
stash inword
stash at
arg name 1 got
if got = 0 nofile
slurp buf name got
if got = 0xFFFFFFFF nofile
set idx 0
set nlines 0
set nwords 0
set inword 0
vibe loop
if idx >= got fin
grab ch buf idx
if ch = 10 newline
if ch = 32 space
if ch = 9 space
if inword = 0 startword
slide advance
vibe newline
add nlines 1
vibe space
set inword 0
slide advance
vibe startword
add nwords 1
set inword 1
vibe advance
add idx 1
slide loop
vibe fin
set at 0
num out at nlines
ink out at \s
num out at nwords
ink out at \s
num out at got
ink out at \n
spill out at
dip 0
vibe nofile
dip 1
