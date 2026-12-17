-- solution.yap: sum the scores in a name,score file and name the top scorer
stash n
stash i
stash c
stash ns
stash nl
stash sc
stash total
stash best
stash bs
stash bl
stash has
stash got
stash at
tape name 256
tape buf 65536
tape out 64
arg name 1 got
if got = 0 usage
slurp buf name got
if got = 0xFFFFFFFF nofile
set n got
set i 0
set total 0
set has 0
vibe lp
if i >= n finish
set ns i
set nl 0
vibe nscan
if i >= n endname
grab c buf i
if c = 44 endname
if c = 10 endname
add i 1
add nl 1
slide nscan
vibe endname
if i >= n eol
grab c buf i
if c != 44 eol
add i 1
set sc 0
vibe digits
if i >= n gotnum
grab c buf i
if c < 48 gotnum
if c > 57 gotnum
mul sc 10
sub c 48
add sc c
add i 1
slide digits
vibe gotnum
if nl = 0 eol
add total sc
if has = 0 takebest
if best < sc takebest
slide eol
vibe takebest
set best sc
set bs ns
set bl nl
set has 1
slide eol
vibe eol
if i >= n lp
grab c buf i
add i 1
if c = 10 lp
slide eol
vibe finish
set at 0
ink out at total\s
num out at total
ink out at \n
if has = 0 nobest
ink out at best\s
copy out at buf bs bl
ink out at \n
spill out at
dip 0
vibe nobest
ink out at best none\n
spill out at
dip 0
vibe usage
yap usage: PROG FILE
dip 1
vibe nofile
yap cannot read file
dip 1
