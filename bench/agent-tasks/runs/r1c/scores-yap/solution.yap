-- parse FILE of name,score lines: print total and the best (first highest) name
tape path 256
tape buf 65536
tape out 64
stash got
stash size
stash pos
stash st
stash nlen
stash c
stash d
stash score
stash total
stash best
stash bestAt
stash bestLen
stash has
stash one
stash at
set one 1
set total 0
set has 0
arg path 1 got
slurp buf path size
if size = 0xFFFFFFFF zero
if one = 1 begin
vibe zero
set size 0
vibe begin
set pos 0
vibe line
if pos >= size report
set st pos
vibe nm
if pos >= size nmdone
grab c buf pos
if c = 44 nmdone
add pos 1
if one = 1 nm
vibe nmdone
sub nlen pos st
add pos 1
set score 0
vibe dg
if pos >= size scdone
grab c buf pos
if c < 48 scdone
if c > 57 scdone
sub d c 48
mul score 10
add score d
add pos 1
if one = 1 dg
vibe scdone
vibe skip
if pos >= size lnend
grab c buf pos
if c = 10 lnend
add pos 1
if one = 1 skip
vibe lnend
add pos 1
add total score
if has = 0 newbest
if score > best newbest
if one = 1 line
vibe newbest
set has 1
set best score
set bestAt st
set bestLen nlen
if one = 1 line
vibe report
set at 0
ink out at total\s
num out at total
ink out at \n
ink out at best\s
if has = 0 nobest
copy out at buf bestAt bestLen
ink out at \n
spill out at
dip 0
vibe nobest
ink out at none\n
spill out at
dip 0
