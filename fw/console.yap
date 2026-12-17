-- console: firmware for a bare RISC-V board. No OS and no libc: it drives the serial port itself.
stash i
stash j
stash k
stash t
stash count
stash last
stash a
stash b
stash keys
row sieve 3000
yap
yap yap firmware on RISC-V, no OS, no libc, every byte written by yap
say primes below 3000:\s
set i 2
vibe fill
if i >= 3000 sieve_go
drop sieve i 1
add i 1
slide fill
vibe sieve_go
set i 2
vibe outer
mul t i i
if t >= 3000 count_go
grab k sieve i
if k = 0 next_i
set j t
vibe inner
if j >= 3000 next_i
drop sieve j 0
add j i
slide inner
vibe next_i
add i 1
slide outer
vibe count_go
set i 2
set count 0
vibe cnt
if i >= 3000 cnt_done
grab k sieve i
if k = 0 cnt_next
add count 1
set last i
vibe cnt_next
add i 1
slide cnt
vibe cnt_done
num count
say , the last one is\s
num last
yap
say fibonacci:\s
set a 0
set b 1
set i 0
vibe fib
if i >= 20 fib_done
num a
put 32
add t a b
set a b
set b t
add i 1
slide fib
vibe fib_done
yap
yap type on the serial port and the board answers in capitals. ! reads past a row, q powers off
vibe key
get k
add keys 1
if k = 'q bye
if k = '! oops
if k < 'a echo
if k > 'z echo
sub k 32
vibe echo
if k != 13 plain
put 13
set k 10
vibe plain
put k
slide key
vibe oops
yap
set t 5000
grab k sieve t
vibe bye
yap
say keys read:\s
num keys
yap
yap power off
dip 0
