-- wc-style counter: prints lines, words and bytes of FILE
tape name 4096
tape buf 65540
tape out 64
stash at
stash got
stash size
stash i
stash v
stash lines
stash words
stash inword
arg name 1 got
if got = 0 fail
slurp buf name got
if got = 0xFFFFFFFF fail
set size got
set lines 0
set words 0
set inword 0
set i 0
if size = 0 report
vibe scan
unpack v buf i
and v 0xFF
if v != 10 chk_space
add lines 1
vibe chk_space
if v = 10 sep
if v = 32 sep
if v = 9 sep
if inword = 1 next
set inword 1
add words 1
slide next
vibe sep
set inword 0
vibe next
add i 1
if i < size scan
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
vibe fail
dip 1
