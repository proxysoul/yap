tape lc 8
tape fn 8
tape msg 64
tape fmt 16
tape buf 64
tape out 64
tape two 8
tape root 8
stash pid
stash n
stash at
stash hi
plug lc /usr/lib/libSystem.B.dylib
hook fn lc getpid
ring fn pid
set at 0
ink msg at hello from ffi\0
hook fn lc strlen
ring fn n msg
set at 0
ink out at strlen=
num out at n
ink out at \n
spill out at
set at 0
ink fmt at %d-%d-%s\0
hook fn lc snprintf
ring fn n buf 64 fmt ... 7 9 msg
set at 0
ink out at snprintf=
copy out at buf 0 n
ink out at \n
spill out at
set at 0
pack two at 0
pack two at 0x40000000
hook fn lc sqrt
ring fn ^root.0 ^two.0
set at 4
unpack hi root at
set at 0
ink out at sqrt2hi=
num out at hi
ink out at \n
spill out at
set hi 0
sub hi 7
hook fn lc floor
ring fn ~n ~hi
set at 0
ink out at floor=
num out at n
ink out at \n
spill out at
hook fn lc fmax
ring fn ~n ~12 ~40
set at 0
ink out at fmax=
num out at n
ink out at \n
spill out at
if pid = 0 bad
dip 0
vibe bad
dip 3
