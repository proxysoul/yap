-- Sum scores and find the best name in FILE (lines: name,score)
tape name 256
tape buf 65536
tape out 64
stash got
stash size
stash i
stash c
stash total
stash score
stash inS
stash ns
stash nl
stash found
stash bs
stash bsc
stash bl
stash at
arg name 1 got
slurp buf name size
if size != 0xFFFFFFFF readgo
set size 0
vibe readgo
set i 0
set inS 0
set ns 0
set total 0
set score 0
set found 0
set bs 0
vibe ploop
if i >= size pend
grab c buf i
add i 1
if c = 10 peol
if c = 44 pcomma
if inS = 0 ploop
if c < 48 ploop
if c > 57 ploop
mul score 10
sub c 48
add score c
slide ploop
vibe pcomma
set nl i
sub nl 1
sub nl ns
set inS 1
set score 0
slide ploop
vibe peol
if inS = 0 pskip
do pfin
vibe pskip
set inS 0
set ns i
slide ploop
vibe pend
if inS = 0 print
do pfin
vibe print
set at 0
ink out at total\s
num out at total
ink out at \n
spill out at
set at 0
if found = 0 nonebest
ink out at best\s
copy out at buf bsc bl
ink out at \n
spill out at
dip 0
vibe nonebest
ink out at best\snone\n
spill out at
dip 0
vibe pfin
add total score
if found = 0 ftake
if score > bs ftake
done
vibe ftake
set found 1
set bs score
set bsc ns
set bl nl
done
