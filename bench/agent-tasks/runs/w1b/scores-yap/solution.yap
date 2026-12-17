-- solution.yap: sum scores in NAME,SCORE lines and find the best one
-- build: ./yap solution.yap sol && ./sol FILE
tape name 256
tape buf 65536
tape bname 32
tape out 64
stash got
stash p
stash ns
stash nl
stash bl
stash c
stash score
stash total
stash bestsc
stash have
stash at
arg name 1 got
slurp buf name got
if got != 0xFFFFFFFF go
set got 0
vibe go
set p 0
set total 0
set have 0
vibe loop
if p >= got fin
set ns p
vibe nm
grab c buf p
if c = 44 nmdone
add p 1
slide nm
vibe nmdone
set nl p
sub nl ns
add p 1
set score 0
vibe dig
if p >= got digdone
grab c buf p
if c < 48 digdone
if c > 57 digdone
sub c 48
mul score score 10 c
add p 1
slide dig
vibe digdone
vibe eol
if p >= got rec
grab c buf p
if c = 10 rec
add p 1
slide eol
vibe rec
add total score
if have = 0 takebest
if score > bestsc takebest
slide afterbest
vibe takebest
set bestsc score
set have 1
set bl nl
set at 0
copy bname at buf ns nl
vibe afterbest
add p 1
slide loop
vibe fin
set at 0
ink out at total\s
num out at total
ink out at \n
ink out at best\s
if have = 0 nobest
copy out at bname 0 bl
slide endl
vibe nobest
ink out at none
vibe endl
ink out at \n
spill out at
dip 0
