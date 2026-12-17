tape path 256
tape buf 32768
tape bestn 32
tape out 64
stash got
stash size
stash pos
stash start
stash nl
stash sc
stash total
stash best
stash bestl
stash cnt
stash at
stash c
arg path 1 got
if got = 0 usage
slurp buf path size
if size = 0xFFFFFFFF bad_file
set pos 0
set total 0
set cnt 0
set best 0
set bestl 0
vibe ln_top
if pos >= size fin
set start pos
vibe nm_scan
if pos >= size nm_end
grab c buf pos
if c = 44 nm_end
add pos 1
slide nm_scan
vibe nm_end
sub nl pos start
add pos 1
set sc 0
vibe sc_top
if pos >= size sc_end
grab c buf pos
if c < 48 sc_end
if c > 57 sc_end
mul sc 10
sub c 48
add sc c
add pos 1
slide sc_top
vibe sc_end
add total sc
vibe sk_top
if pos >= size sk_end
grab c buf pos
add pos 1
if c = 10 sk_end
slide sk_top
vibe sk_end
if cnt = 0 upd_take
if sc > best upd_take
vibe upd_count
add cnt 1
slide ln_top
vibe upd_take
set best sc
set bestl nl
set at 0
copy bestn at buf start nl
slide upd_count
vibe fin
set at 0
ink out at total\s
num out at total
ink out at \n
ink out at best\s
if cnt = 0 nobest
copy out at bestn 0 bestl
vibe endl
ink out at \n
spill out at
dip 0
vibe nobest
ink out at none
slide endl
vibe usage
yap usage: solution PROG FILE
dip 1
vibe bad_file
yap cannot read file
dip 1
