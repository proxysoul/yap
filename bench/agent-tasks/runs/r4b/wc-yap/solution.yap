-- solution.yap: wc-like counter. build: ./yap solution.yap sol && ./sol FILE
stash lines
stash words
stash bytes
stash inword
stash i
stash c
stash got
stash at
tape name 4096
tape buf 65536
tape out 64
arg name 1 got
if got = 0 usage
slurp buf name got
if got = 0xFFFFFFFF usage
set bytes got
set i 0
vibe loop
if i >= bytes report
grab c buf i
add i 1
if c = 10 newline
if c = 32 separator
if c = 9 separator
if inword = 1 loop
set inword 1
add words 1
slide loop
vibe newline
add lines 1
set inword 0
slide loop
vibe separator
set inword 0
slide loop
vibe report
set at 0
num out at lines
ink out at \s
num out at words
ink out at \s
num out at bytes
ink out at \n
spill out at
dip 0
vibe usage
dip 1
