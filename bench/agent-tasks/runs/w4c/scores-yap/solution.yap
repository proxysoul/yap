-- solution.yap: sums scores in FILE (name,score lines), prints total and best name
-- build: ./yap solution.yap sol   run: ./sol FILE
stash got
stash n
stash i
stash c
stash ls
stash nl
stash sc
stash cm
stash tot
stash best
stash bl
stash hb
stash bat
stash at
tape fname 256
tape data 1000000
tape bestname 32
tape out 128
arg fname 1 got
if got = 0 fail
slurp data fname got
if got = 0xFFFFFFFF fail
set n got
set i 0
set tot 0
set hb 0
vibe line
if i >= n fin
set ls i
set nl 0
set sc 0
set cm 0
vibe scan
if i >= n eol
grab c data i
if c = 10 eol
if c = 44 comma
if cm = 1 digit
add nl 1
add i 1
slide scan
vibe comma
set cm 1
add i 1
slide scan
vibe digit
sub c 48
mul sc sc 10 c
add i 1
slide scan
vibe eol
add i 1
if nl = 0 line
add tot sc
if hb = 0 newbest
if sc > best newbest
slide line
vibe newbest
set best sc
set bl nl
set hb 1
set bat 0
copy bestname bat data ls nl
slide line
vibe fin
set at 0
ink out at total\s
num out at tot
ink out at \n
if hb = 0 none
ink out at best\s
copy out at bestname 0 bl
ink out at \n
spill out at
dip 0
vibe none
ink out at best\snone\n
spill out at
dip 0
vibe fail
dip 1
