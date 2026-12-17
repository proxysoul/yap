-- rot13 IN OUT: rotates a-z and A-Z by 13, copies every other byte; silent, exit 0
tape name 1024
tape buf 65536
stash got
stash size
stash i
stash c
stash ok
arg name 1 got
if got = 0 finish
slurp buf name size
if size = 0xFFFFFFFF finish
set i 0
vibe rot_loop
if i >= size rot_write
grab c buf i
if c < 'A rot_next
if c > 'z rot_next
if c > 'Z rot_lower
if c > 'M rot_upper_sub
add c 13
drop buf i c
slide rot_next
vibe rot_upper_sub
sub c 13
drop buf i c
slide rot_next
vibe rot_lower
if c < 'a rot_next
if c > 'm rot_lower_sub
add c 13
drop buf i c
slide rot_next
vibe rot_lower_sub
sub c 13
drop buf i c
vibe rot_next
add i 1
slide rot_loop
vibe rot_write
arg name 2 got
if got = 0 finish
dump buf size name ok
vibe finish
dip 0
