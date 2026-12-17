-- squad.yap: every squad word checked against the same work done one number at a time
row a 8
row b 8
row c 8
row r 8
squad p
squad q
squad k
stash i
stash x
stash y
stash m
stash n
stash bad
stash sum
stash tests
tape out 64
stash at
set i 0
vibe fill
set x i
mul x 2654435761
drop a i x
set y i
mul y 40503
sub y 70000
drop b i y
add i 1
if i < 8 fill
grab p a 0
grab q b 0
sub p q
mul p 248
sar p 8
add p 3
drop c 0 p
grab p a 4
grab q b 4
sub k p q
mul k k 248
sar k k 8
add k 3
drop c 4 k
set i 0
vibe r1
grab x a i
grab y b i
sub x y
mul x 248
sar x 8
add x 3
drop r i x
add i 1
if i < 8 r1
do check
grab p a 0
grab q b 0
sub k p q
abs k
drop c 0 k
grab p a 4
grab q b 4
and k p q
or k 0x1234
xor k p
drop c 4 k
set i 0
vibe r2
grab x a i
grab y b i
if i >= 4 r2b
sub x y
abs x
slide r2c
vibe r2b
and x y
or x 0x1234
xor x i
grab y a i
and x 0xFFFFFFFF
set x i
grab x a i
grab y b i
and x y
or x 0x1234
grab y a i
xor x y
vibe r2c
drop r i x
add i 1
if i < 8 r2
do check
grab p a 0
shl q p 3
shr q 5
drop c 0 q
grab p b 4
sar q p 31
drop c 4 q
set i 0
vibe r3
grab x a i
shl x 3
shr x 5
if i < 4 r3s
grab x b i
sar x 31
vibe r3s
drop r i x
add i 1
if i < 8 r3
do check
set n 1000003
set k 7
grab p a 0
grab q b 0
mul k p q k
drop c 0 k
grab p a 4
grab q b 4
mul k p q n
drop c 4 k
set i 0
vibe r4
grab x a i
grab y b i
mul x y
if i >= 4 r4b
add x 7
slide r4c
vibe r4b
add x n
vibe r4c
drop r i x
add i 1
if i < 8 r4
do check
grab p a 1
drop c 1 p
set i 0
grab p a i
drop c i p
set i 4
grab p a i
add p 1
sub p 1
drop c i p
set i 0
vibe r5
grab x a i
drop r i x
add i 1
if i < 8 r5
do check
set m 0
grab p a 0
pick m p p > m
grab p a 4
pick m p p > m
set n 0xFFFFFFFF
grab q b 0
pick n q q < n
grab q b 4
pick n q q < n
set x 0
set y 0xFFFFFFFF
set i 0
vibe r6
grab sum a i
pick x sum sum > x
grab sum b i
pick y sum sum < y
add i 1
if i < 8 r6
set sum 0
if x != m bad6
if y != n bad6
slide ok6
vibe bad6
add bad 1
vibe ok6
add tests 1
set x 123456
set p x
set q 9
set k 0xFFFFFF50
set at 0
ink out at spill\s
num out at x
ink out at \n
spill out at
drop c 0 p
drop c 4 q
set i 0
vibe r7
set x 123456
if i < 4 r7s
set x 9
vibe r7s
drop r i x
add i 1
if i < 8 r7
do check
drop c 0 k
set i 0
vibe r8
set x 0xFFFFFF50
drop r i x
add i 1
if i < 4 r8
do check
set at 0
ink out at squad\s
num out at tests
ink out at \stests\s
num out at bad
ink out at \sbad\s
num out at sum
ink out at \n
spill out at
if bad != 0 fail
dip 0
vibe fail
dip 1
vibe check
add tests 1
set i 0
vibe ck
grab x c i
grab y r i
if x = y ck_ok
add bad 1
vibe ck_ok
mul sum 31
add sum x
add i 1
if i < 8 ck
done
