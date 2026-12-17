-- solution.yap: ROT13 of file IN written to file OUT
-- usage: ./sol IN OUT    prints nothing, exits 0 on success
tape inName 256
tape outName 256
tape buf 65536
stash n
stash i
stash b
stash base
stash got
stash got2
stash ok
arg inName 1 got
if got = 0 usage
arg outName 2 got2
if got2 = 0 usage
slurp buf inName n
if n = 0xFFFFFFFF fail
set i 0
vibe loop
if i >= n write
grab b buf i
if b < 0x41 next
if b > 0x7A next
if b > 0x5A lower
set base 0x41
slide rot
vibe lower
if b < 0x61 next
set base 0x61
vibe rot
sub b base
add b 13
mod b 26
add b base
drop buf i b
vibe next
add i 1
slide loop
vibe write
dump buf n outName ok
if ok = 0 fail
dip 0
vibe usage
dip 2
vibe fail
dip 1