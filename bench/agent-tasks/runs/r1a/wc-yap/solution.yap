-- wc: prints lines, words and bytes of FILE
tape name 256
tape buf 65536
tape out 64
stash got
stash at
stash i
stash c
stash size
stash lines
stash words
stash inword
arg name 1 got
if got = 0 nofile
slurp buf name size
if size = 0xFFFFFFFF nofile
set lines 0
set words 0
set inword 0
set i 0
vibe scan
if i >= size report
grab c buf i
add i 1
if c = 10 newline
if c = 32 sep
if c = 9 sep
if inword != 0 scan
set inword 1
add words 1
slide scan
vibe newline
add lines 1
vibe sep
set inword 0
slide scan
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
dip 1
