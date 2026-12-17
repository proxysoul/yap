tape name 256
tape buf 65536
tape out 64
stash got
stash size
stash i
stash c
stash inw
stash nlines
stash nwords
stash at
arg name 1 got
if got = 0 nofile
slurp buf name size
if size = 0xFFFFFFFF nofile
set nlines 0
set nwords 0
set inw 0
set i 0
vibe count_loop
if i >= size count_done
grab c buf i
if c = 10 count_nl
if c = 32 count_sep
if c = 9 count_sep
if inw = 1 count_next
set inw 1
add nwords 1
slide count_next
vibe count_nl
add nlines 1
vibe count_sep
set inw 0
vibe count_next
add i 1
slide count_loop
vibe count_done
set at 0
num out at nlines
ink out at \s
num out at nwords
ink out at \s
num out at size
ink out at \n
spill out at
dip 0
vibe nofile
dip 1
