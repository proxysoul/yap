stash at
stash i
stash got
stash c
stash nl
stash ns
stash sc
stash total
stash hasb
stash bsc
stash bs
stash bl
stash inscore
stash fin
tape fname 256
tape buf 65536
tape out 64
arg fname 1 got
slurp buf fname got
if got = 0xFFFFFFFF bad
set i 0
set ns 0
set nl 0
set sc 0
set inscore 0
set total 0
set hasb 0
set fin 0
vibe loop
if i >= got finish
grab c buf i
add i 1
if c = 10 eol
if c = 13 loop
if c = 44 comma
if inscore = 1 digit
add nl 1
slide loop
vibe comma
set inscore 1
set sc 0
slide loop
vibe digit
sub c 48
mul sc 10
add sc c
slide loop
vibe finish
if fin = 1 outp
set fin 1
slide eol
vibe eol
if inscore = 0 skip
add total sc
if hasb = 0 newbest
if sc > bsc newbest
slide skip
vibe newbest
set hasb 1
set bsc sc
set bs ns
set bl nl
vibe skip
set inscore 0
set ns i
set nl 0
slide loop
vibe outp
set at 0
ink out at total\s
num out at total
ink out at \n
if hasb = 0 nobest
ink out at best\s
copy out at buf bs bl
ink out at \n
spill out at
dip 0
vibe nobest
ink out at best\snone\n
spill out at
dip 0
vibe bad
yap no file
dip 1
