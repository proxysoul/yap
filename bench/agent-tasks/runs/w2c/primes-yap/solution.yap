-- solution.yap: prints how many primes are below N (PROG N, N in 0..10000000)
-- sieve of Eratosthenes; sieve byte 1 = composite, 0 = unmarked
stash got
stash n
stash i
stash j
stash c
stash d
stash count
stash at
tape arg 32
tape sieve 10000000
tape out 32
arg arg 1 got
set n 0
set i 0
vibe digit
if i >= got sieve_start
grab c arg i
sub c 48
mul n n 10 c
add i 1
slide digit
vibe sieve_start
set i 2
vibe outer
mul d i i 0
if d >= n count_primes
grab c sieve i
if c != 0 next_i
mul j i i 0
vibe inner
if j >= n next_i
drop sieve j 1
add j i
slide inner
vibe next_i
add i 1
slide outer
vibe count_primes
set count 0
set i 2
vibe count_loop
if i >= n print_count
grab c sieve i
if c != 0 count_skip
add count 1
vibe count_skip
add i 1
slide count_loop
vibe print_count
set at 0
num out at count
ink out at \n
spill out at
dip 0