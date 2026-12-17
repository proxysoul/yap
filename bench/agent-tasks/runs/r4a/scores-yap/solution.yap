-- solution.yap: sum the scores in FILE and find the best name (first on a tie)
tape fname 256
tape data 65536
tape out 128
stash n
stash pos
stash ns
stash nl
stash sc
stash ch
stash have
stash bv
stash bs
stash bl
stash total
stash at
stash got
arg fname 1 got
if got = 0 bad
slurp data fname n
if n = 0xFFFFFFFF bad
set pos 0
vibe line
if pos >= n finish
set ns pos
vibe nm
if pos >= n finish
grab ch data pos
if ch = 44 gotcomma
add pos 1
slide nm
vibe gotcomma
set nl pos
sub nl ns
add pos 1
set sc 0
vibe dg
if pos >= n scored
grab ch data pos
if ch < 48 scored
if ch > 57 scored
mul sc 10
sub ch 48
add sc ch
add pos 1
slide dg
vibe scored
add total sc
if have = 0 newbest
if sc > bv newbest
slide skipnl
vibe newbest
set have 1
set bv sc
set bs ns
set bl nl
vibe skipnl
if pos >= n finish
grab ch data pos
add pos 1
if ch = 10 line
slide skipnl
vibe finish
set at 0
ink out at total\s
num out at total
ink out at \nbest\s
if have = 0 nobest
copy out at data bs bl
ink out at \n
slide print
vibe nobest
ink out at none\n
vibe print
spill out at
dip 0
vibe bad
dip 1
