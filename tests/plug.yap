-- foreign calls on Windows: plug kernel32, hook functions, ring them with 1 to 7 arguments
tape k32 8
tape pid 8
tape muldiv 8
tape create 8
tape write 8
tape close 8
tape h 8
tape n 8
tape out 64
tape fname 16
tape back 64
stash r
stash at
stash ok
stash got
plug k32 kernel32.dll
hook pid k32 GetCurrentProcessId
hook muldiv k32 MulDiv
hook create k32 CreateFileA
hook write k32 WriteFile
hook close k32 CloseHandle
ring pid r
set at 0
ink out at pid\s
num out at r
ink out at \n
spill out at
ring muldiv r 7000 300 21
set at 0
ink out at muldiv\s
num out at r
ink out at \n
spill out at
set at 0
ink fname at ring.txt\0
ring create h fname 0x40000000 0 0 2 0x80 0
ring write r *h out at n 0
ring close r *h
slurp back fname got
set at 0
ink out at slurp\s
num out at got
ink out at \n
spill out at
spill back got
set at 0
ink fname at dump.txt\0
dump back got fname ok
slurp out fname got
set at 0
ink back at dump\s
num back at ok
ink back at \s
num back at got
ink back at \n
spill back at
dip 3
