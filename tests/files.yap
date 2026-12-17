tape name 256
tape back 256
tape buf 4096
tape out 64
row list 4
stash got
stash at
stash a
stash depth
stash ok
arg name 1 got
if got = 0 nofile
slurp buf name got
if got = 0xFFFFFFFF nofile
set at 0
ink out at read\s
num out at got
ink out at \sbytes, starts\s
copy out at buf 0 4
ink out at \n
spill out at
set a 0xF0
or a 0x0F
xor a 0xFF00
shl a 4
shr a 8
ror a 4
set at 0
num out at a
ink out at \n
spill out at
set a 0x11223344
swap a
set at 0
pack out at a
ink out at \n
spill out at
set at 0
push list at 7
push list at 9
grab a list 1
set depth 0
do outer
add a depth
set at 0
num out at a
ink out at \n
spill out at
arg back 2 got
dump buf 10 back ok
set at 0
num out at ok
ink out at \n
spill out at
set at 3
push list at 1
push list at 2
dip 0
vibe outer
add depth 1
do inner
done
vibe inner
add depth 10
done
vibe nofile
yap no file
dip 2
