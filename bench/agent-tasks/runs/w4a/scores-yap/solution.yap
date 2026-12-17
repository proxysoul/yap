-- solution.yap: sums scores in FILE lines "name,score" and reports the best name
stash total
stash bs
stash have
stash sc
stash field
stash nstart
stash nlen
stash i
stash n
stash c
stash bp
stash bl
stash op
stash got
tape name 4096
tape data 65536
tape bname 64
tape out 128
arg name 1 got
if got = 0 fail
slurp data name got
if got = 0xFFFFFFFF fail
set n got
set i 0
set nstart 0
set field 0
set sc 0
vibe lp
if i >= n eof
grab c data i
if c = 10 eol
if c = 13 nxt
if c = 44 comma
if field = 0 nxt
mul sc sc 10
sub c 48
add sc c
vibe nxt
add i 1
slide lp
vibe comma
set nlen i
sub nlen nstart
set sc 0
set field 1
slide nxt
vibe eol
if field = 0 nl
do rec
vibe nl
set field 0
set sc 0
set nstart i
add nstart 1
slide nxt
vibe eof
if field = 0 ou
do rec
vibe ou
set op 0
ink out op total\s
num out op total
ink out op \n
ink out op best\s
if have = 0 nobest
copy out op bname 0 bl
slide tl
vibe nobest
ink out op none
vibe tl
ink out op \n
spill out op
dip 0
vibe rec
add total sc
if have = 0 take
if sc > bs take
done
vibe take
set bs sc
set have 1
set bp 0
set bl nlen
copy bname bp data nstart nlen
done
vibe fail
dip 1
