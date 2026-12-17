-- solution.yap: ROT13 of file IN written to file OUT. Usage: sol IN OUT
stash gi
stash go
stash ok
stash i
stash at
stash c
tape inn 256
tape outn 256
tape buf 65536
tape outb 65536
arg inn 1 gi
if gi = 0 quit
arg outn 2 go
if go = 0 quit
slurp buf inn gi
if gi = 0xFFFFFFFF quit
set i 0
set at 0
vibe loop
if i >= gi finish
grab c buf i
if c < 65 keep
if c > 122 keep
if c > 90 maybe
add c 13
if c < 91 put
sub c 26
slide put
vibe maybe
if c < 97 keep
add c 13
if c < 123 put
sub c 26
vibe put
push outb at c
add i 1
slide loop
vibe keep
push outb at c
add i 1
slide loop
vibe finish
dump outb at outn ok
vibe quit
dip 0
