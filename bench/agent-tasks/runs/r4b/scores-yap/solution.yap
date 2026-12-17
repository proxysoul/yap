-- solution.yap: sum scores and find the best name in FILE (name,score per line)
tape fname 256
tape buf 65536
tape out 64
stash ga
stash flen
stash i
stash n
stash c
stash at
stash cs
stash cm
stash ls
stash sc
stash total
stash hasbest
stash bestsc
stash bestls
stash bestlen
arg fname 1 ga
if ga = 0 usage
slurp buf fname flen
if flen = 0xFFFFFFFF bad
set n flen
set i 0
set ls 0
set cs 0
set cm 0
set sc 0
set total 0
set hasbest 0
vibe scan
if i = n eofscan
grab c buf i
if c = 10 eol
if c = 44 comma
if cs = 0 next
if c < 48 next
if c > 57 next
mul sc 10
sub c 48
add sc c
vibe next
add i 1
slide scan
vibe comma
if cs = 1 next
set cs 1
set cm i
set sc 0
slide next
vibe eol
do finish
set ls i
add ls 1
slide next
vibe eofscan
do finish
set at 0
ink out at total\s
num out at total
ink out at \n
ink out at best\s
if hasbest = 0 nobest
copy out at buf bestls bestlen
ink out at \n
slide output
vibe nobest
ink out at none\n
vibe output
spill out at
dip 0
vibe finish
if cs = 0 fdone
set cs 0
add total sc
if hasbest = 0 takebest
if sc > bestsc takebest
vibe fdone
done
vibe takebest
set hasbest 1
set bestsc sc
set bestls ls
set bestlen cm
sub bestlen ls
done
vibe usage
yell fname 0
dip 1
vibe bad
dip 1
