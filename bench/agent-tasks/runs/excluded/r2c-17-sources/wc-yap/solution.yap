-- wc: prints lines, words and bytes of FILE, exit 0; missing or unreadable FILE exits 1
tape name 1024
tape buf 65536
tape out 64
stash alen
stash got
stash at
stash i
stash c
stash lines
stash words
stash inw
arg name 1 alen
if alen = 0 nofile
slurp buf name got
if got = 0xFFFFFFFF nofile
set lines 0
set words 0
set inw 0
set i 0
vibe wsloop
if i >= got wstally
grab c buf i
if c = 10 wsnl
if c = 32 wssep
if c = 9 wssep
if inw = 1 wsnext
add words 1
set inw 1
vibe wsnext
add i 1
slide wsloop
vibe wsnl
add lines 1
vibe wssep
set inw 0
slide wsnext
vibe wstally
set at 0
num out at lines
ink out at \s
num out at words
ink out at \s
num out at got
ink out at \n
spill out at
dip 0
vibe nofile
dip 1