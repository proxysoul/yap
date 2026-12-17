tape inp 65536
tape outb 65536
tape inpath 1024
tape outpath 1024
stash got
stash ok
stash i
stash c
stash n
arg inpath 1 got
if got = 0 fail
arg outpath 2 got
if got = 0 fail
slurp inp inpath n
if n = 0xFFFFFFFF fail
set i 0
vibe loop
if i >= n finish
grab c inp i
if c < 65 put
if c > 122 put
if c > 96 low
if c > 90 put
add c 13
if c > 90 uwrap
slide put
vibe uwrap
sub c 26
slide put
vibe low
add c 13
if c > 122 lwrap
slide put
vibe lwrap
sub c 26
vibe put
drop outb i c
add i 1
slide loop
vibe finish
dump outb n outpath ok
dip 0
vibe fail
dip 1
