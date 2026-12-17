-- solution.yap: count lines, words and bytes of FILE, print "lines words bytes"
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
if i >= n report
grab c data i
if c = 10 newline
if c = 32 sep
if c = 9 sep
if inword = 1 next
set inword 1
add words 1
slide next
vibe newline
add lines 1
vibe sep
set inword 0
vibe next
add i 1
slide loop
vibe report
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
