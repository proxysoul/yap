-- solution.yap: sum scores and find the best name in FILE (name,score lines)
stash got
stash i
stash c
stash d
stash ls
stash nl
stash v
stash total
stash cnt
stash bv
stash bs
stash bl
stash at
tape fname 256
tape data 32768
tape out 128
arg fname 1 got
slurp data fname got
if got = 4294967295 zero
vibe scan
if i >= got tail
grab c data i
if c = 10 eol
if c = 44 comma
if c < 48 nextc
if c > 57 nextc
set d c
sub d 48
mul v v 10
add v d
vibe nextc
add i 1
slide scan
vibe zero
set got 0
slide tail
vibe tail
if ls >= got report
do finish
vibe report
set at 0
ink out at total\s
num out at total
ink out at \nbest\s
if cnt = 0 nobest
copy out at data bs bl
ink out at \n
spill out at
dip 0
vibe nobest
ink out at none\n
spill out at
dip 0
vibe eol
do finish
set ls i
add ls 1
set nl 0
set v 0
slide nextc
vibe comma
set nl i
sub nl ls
set v 0
slide nextc
vibe finish
add total v
if cnt = 0 take
if v > bv take
add cnt 1
done
vibe take
set bv v
set bs ls
set bl nl
add cnt 1
done
