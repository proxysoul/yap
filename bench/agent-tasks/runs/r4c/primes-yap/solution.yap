-- primes below N (0..10000000), Sieve of Eratosthenes; prints the count and a newline
tape argv 64
tape sv 10000001
tape out 32
tape err 64
stash n
stash got
stash k
stash c
stash sq
stash i
stash j
stash cnt
stash at
arg argv 1 got
if got = 0 usage
set n 0
set k 0
vibe dig
if k >= got parsed
grab c argv k
sub c '0
if c > 9 usage
mul n 10
add n c
if n > 10000000 usage
add k 1
slide dig
vibe parsed
root sq n
set i 2
vibe mark
if i > sq count
grab c sv i
if c != 0 mark_next
set j i
mul j i
vibe mk
if j >= n mark_next
drop sv j 1
add j i
slide mk
vibe mark_next
add i 1
slide mark
vibe count
set cnt 0
set i 2
vibe cnt_lp
if i >= n print_out
grab c sv i
if c != 0 cnt_next
add cnt 1
vibe cnt_next
add i 1
slide cnt_lp
vibe print_out
set at 0
num out at cnt
ink out at \n
spill out at
dip 0
vibe usage
set at 0
ink err at usage:\s./sol\sN\n
yell err at
dip 1
