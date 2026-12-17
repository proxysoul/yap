tape fname 256
tape buf 65536
tape out 128
stash got
stash size
stash i
stash c
stash ls
stash comma
stash hc
stash k
stash total
stash val
stash found
stash best
stash bs
stash bl
stash at
arg fname 1 got
if got = 0 nousage
slurp buf fname size
if size = 0xFFFFFFFF nousage
set total 0
set found 0
set best 0
set ls 0
set comma 0
set hc 0
set i 0
vibe loop
if i >= size eof
grab c buf i
if c = 10 eol
if c != 44 nextc
set comma i
set hc 1
vibe nextc
add i 1
slide loop
vibe eol
do finish
set ls i
add ls 1
add i 1
slide loop
vibe eof
if ls >= size outp
do finish
vibe outp
set at 0
ink out at total\s
num out at total
ink out at \n
ink out at best\s
if found = 0 nonebest
copy out at buf bs bl
slide tailo
vibe nonebest
ink out at none
vibe tailo
ink out at \n
spill out at
dip 0
vibe nousage
dip 1
vibe finish
if hc = 0 fin_end
set val 0
set k comma
add k 1
vibe dig
if k >= i dig_done
grab c buf k
sub c 48
mul val 10
add val c
add k 1
slide dig
vibe dig_done
add total val
if found = 0 take
if val <= best fin_end
vibe take
set found 1
set best val
set bs ls
sub bl comma ls
vibe fin_end
set hc 0
done
