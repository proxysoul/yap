-- wc: print lines, words and bytes of FILE as "L W B"
tape name 4096
tape buf 65536
tape out 64
stash got
stash at
stash i
stash ch
stash lines
stash words
stash inw
arg name 1 got
if got = 0 nofile
slurp buf name got
if got = 0xFFFFFFFF nofile
set lines 0
set words 0
set inw 0
set i 0
vibe scan
if i >= got report
grab ch buf i
if ch = 10 nl
if ch = 32 gap
if ch = 9 gap
if inw = 1 step
set inw 1
add words 1
slide step
vibe nl
add lines 1
vibe gap
set inw 0
vibe step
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
