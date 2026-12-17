-- solution.yap: sums name,score lines from FILE; prints total and best name
stash got
stash n
stash i
stash start
stash nlen
stash sc
stash c
stash total
stash best
stash bestlen
stash cnt
stash bat
stash oa
tape fname 512
tape data 100000
tape bestname 32
tape out 128
set n 0
set total 0
set cnt 0
arg fname 1 got
if got = 0 report
slurp data fname got
if got = 0xFFFFFFFF report
set n got
vibe line
if i >= n report
set start i
vibe namescan
if i >= n report
grab c data i
if c = 44 namedone
add i 1
slide namescan
vibe namedone
sub nlen i start
add i 1
set sc 0
vibe digits
if i >= n scored
grab c data i
if c < 48 scored
if c > 57 scored
sub c 48
mul sc 10
add sc c
add i 1
slide digits
vibe scored
vibe eol
if i >= n eoldone
grab c data i
if c = 10 eoldone
add i 1
slide eol
vibe eoldone
add i 1
add total sc
if cnt = 0 take
if sc <= best skipbest
vibe take
set best sc
set bestlen nlen
set bat 0
copy bestname bat data start nlen
vibe skipbest
add cnt 1
slide line
vibe report
set oa 0
ink out oa total\s
num out oa total
ink out oa \n
if cnt = 0 nobest
ink out oa best\s
copy out oa bestname 0 bestlen
ink out oa \n
slide done_out
vibe nobest
ink out oa best\snone\n
vibe done_out
spill out oa
dip 0
