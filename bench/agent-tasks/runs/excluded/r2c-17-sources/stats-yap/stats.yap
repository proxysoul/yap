tape name 256
tape buf 65536
tape out 128
stash got
stash size
stash i
stash c
stash n
stash have
stash count
stash lo
stash hi
stash sum
stash at
arg name 1 got
if got = 0 bad
slurp buf name size
if size = 0xFFFFFFFF bad
set lo 0xFFFFFFFF
set i 0
vibe scan
if i >= size finish
grab c buf i
add i 1
if c = 10 line
sub c '0
if c >= 10 scan
mul n 10
add n c
set have 1
slide scan
vibe line
if have = 0 scan
do commit
slide scan
vibe finish
if have = 0 report
do commit
slide report
vibe report
if count != 0 print
set lo 0
vibe print
set at 0
ink out at count\s
num out at count
ink out at \nmin\s
num out at lo
ink out at \nmax\s
num out at hi
ink out at \nsum\s
num out at sum
ink out at \n
spill out at
dip 0
vibe bad
yap usage: stats FILE
dip 1
vibe commit
add count 1
add sum n
pick lo n n < lo
pick hi n n > hi
set n 0
set have 0
done
