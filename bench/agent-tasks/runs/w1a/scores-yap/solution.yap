-- solution.yap: total and best scorer of a name,score file
stash size
stash i
stash ns
stash nl
stash bnl
stash v
stash total
stash bestv
stash have
stash c
stash at
stash got
tape data 16384
tape bname 32
tape out 64
tape fname 256
arg fname 1 got
if got = 0 usage
slurp data fname size
if size = 0xFFFFFFFF usage
set i 0
set total 0
set have 0
vibe line
if i >= size finish
grab c data i
if c = 10 skipnl
if c = 13 skipnl
set ns i
vibe nm
if i >= size finish
grab c data i
if c = 44 nm_end
add i 1
slide nm
vibe nm_end
set nl i
sub nl ns
add i 1
set v 0
vibe sc
if i >= size sc_end
grab c data i
if c < 48 sc_end
if c > 57 sc_end
mul v 10
sub c 48
add v c
add i 1
slide sc
vibe sc_end
add total v
if have = 0 take
if v > bestv take
slide eol
vibe take
set bestv v
set have 1
set bnl nl
set at 0
copy bname at data ns nl
vibe eol
if i >= size finish
grab c data i
add i 1
if c = 10 line
slide eol
vibe skipnl
add i 1
slide line
vibe finish
set at 0
ink out at total\s
num out at total
ink out at \n
ink out at best\s
if have = 0 none
copy out at bname 0 bnl
ink out at \n
spill out at
dip 0
vibe none
ink out at none\n
spill out at
dip 0
vibe usage
yap usage: sol FILE
dip 1
