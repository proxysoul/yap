-- solution: sum scores and find the best name in a name,score file
tape name 256
tape buf 32768
tape cname 32
tape bname 32
tape out 64
stash got
stash n
stash i
stash c
stash mode
stash nlen
stash cur
stash total
stash has
stash bestsc
stash bestlen
stash o
arg name 1 got
if got = 0 nofile
slurp buf name got
if got = 0xFFFFFFFF nofile
set n got
set i 0
set mode 0
set nlen 0
set cur 0
set total 0
set has 0
set bestsc 0
set bestlen 0
vibe loop
if i >= n eof
grab c buf i
add i 1
if c = 10 eol
if c = 44 comma
if mode = 1 digit
drop cname nlen c
add nlen 1
slide loop
vibe comma
set mode 1
set cur 0
slide loop
vibe digit
if c < 48 loop
if c > 57 loop
sub c 48
mul cur 10
add cur c
slide loop
vibe eol
do fin
set mode 0
set nlen 0
set cur 0
slide loop
vibe eof
do fin
set o 0
ink out o total\s
num out o total
ink out o \n
spill out o
set o 0
ink out o best\s
if has = 0 nob
copy out o bname 0 bestlen
slide pr
vibe nob
ink out o none
vibe pr
ink out o \n
spill out o
dip 0
vibe nofile
yap usage: PROG FILE
dip 2
vibe fin
if nlen = 0 fdone
add total cur
if has = 0 take
if cur > bestsc take
slide fdone
vibe take
set has 1
set bestsc cur
set bestlen nlen
set o 0
copy bname o cname 0 nlen
vibe fdone
done
