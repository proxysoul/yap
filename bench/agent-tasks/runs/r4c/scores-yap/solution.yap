-- solution: sum the scores in FILE and find the best name (first on a tie)
tape name 256
tape buf 32768
tape out 64
stash got
stash lim
stash pos
stash ls
stash le
stash cm
stash t
stash ch
stash num
stash nl
stash total
stash best
stash bl
stash bs
stash at
arg name 1 got
if got = 0 usage
slurp buf name got
if got = 0xFFFFFFFF usage
set lim got
set pos 0
set total 0
set best 0
set bl 0
set bs 0
vibe line
set ls pos
set cm 0
vibe scan
if pos >= lim eol
grab ch buf pos
if ch = 10 eol
if ch != 44 next
if cm != 0 next
set cm pos
vibe next
add pos 1
slide scan
vibe eol
set le pos
if le = ls blank
set t le
sub t 1
grab ch buf t
if ch != 13 nocr
sub le 1
vibe nocr
if le = ls blank
if cm = 0 advance
set nl cm
sub nl ls
set num 0
set t cm
add t 1
vibe dig
if t >= le scored
grab ch buf t
sub ch 48
mul num num 10
add num ch
add t 1
slide dig
vibe scored
add total num
if bl = 0 take
if num > best take
slide advance
vibe take
set best num
set bs ls
set bl nl
slide advance
vibe blank
if pos >= lim finish
vibe advance
if pos >= lim line
add pos 1
slide line
vibe finish
set at 0
ink out at total\s
num out at total
ink out at \n
if bl = 0 none
ink out at best\s
copy out at buf bs bl
ink out at \n
slide print
vibe none
ink out at best\snone\n
vibe print
spill out at
dip 0
vibe usage
dip 1
