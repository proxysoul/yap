-- solution.yap: sums the scores in FILE (name,score lines) and names the best line
stash tot
stash bst
stash bs
stash bl
stash have
stash p
stash size
stash c
stash sc
stash ns
stash nl
stash n
stash at
tape name 256
tape buf 65536
tape out 256
arg name 1 n
if n = 0 bad
slurp buf name size
if size = 0xFFFFFFFF bad
set p 0
set tot 0
set have 0
vibe line
if p >= size finish
set ns p
set nl 0
vibe nameLoop
if p >= size nameEnd
grab c buf p
if c < 65 nameEnd
if c > 122 nameEnd
if c < 97 upper
add p 1
add nl 1
slide nameLoop
vibe upper
if c > 90 nameEnd
add p 1
add nl 1
slide nameLoop
vibe nameEnd
if p >= size skipLine
grab c buf p
if c != 44 skipLine
add p 1
set sc 0
vibe digitLoop
if p >= size record
grab c buf p
if c < 48 record
if c > 57 record
mul sc 10
add sc c
sub sc 48
add p 1
slide digitLoop
vibe record
if nl = 0 skipLine
add tot sc
if have = 0 take
if sc > bst take
slide skipLine
vibe take
set bst sc
set bs ns
set bl nl
set have 1
vibe skipLine
if p >= size line
grab c buf p
add p 1
if c != 10 skipLine
slide line
vibe finish
set at 0
ink out at total\s
num out at tot
ink out at \n
if have = 0 none
ink out at best\s
copy out at buf bs bl
ink out at \n
slide print
vibe none
ink out at best\snone\n
vibe print
spill out at
dip 0
vibe bad
dip 1
