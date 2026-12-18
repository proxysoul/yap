-- sugar.yap: the written-out forms. ./yap tests/sugar.yap s && ./s must print tests/sugar.out
a = 7
b = 3
x = a + b * 2 - (a - b) / 2
print "x", x
y = -a + 10
print "y", y
z = (a << 4) | (b & 1) ^ 2
print "z", z
c = 'A' + 2
print "c", c, 'z'
t[0] = 5
t[1] = t[0] * 3
t[1] += 4
print "t1", t[1]
k = 0
s = 0
while k < 10 {
  k++
  if k == 3 { continue }
  if k > 7 { break }
  s += k
}
print "s", s, "k", k
for (i = 0; i < 4; i++) {
  s -= 1
}
print "s2", s
if !(s > 100) && s != 0 { print "ok1" } else { print "bad1" }
if s == 0 || s == 22 {
  print "ok2"
} else if s == 21 {
  print "bad2"
} else {
  print "bad3"
}
q = 1
loop {
  q = q * 2
  if q >= 1000 { break }
}
print "q", q
row r 4
r[2] = 70000
r[2] += 5
print "row", r[2]
w = 0
str = 0
at = 0
tape msg 16
ink msg at hey you
for i in 0..at {
  if msg[i] == ' ' { w++ }
}
print "spaces", w, msg[0:3], "and", msg[4:at]
num = 3
num += 4
print "num", num
x = 10
x = 20 - x * 2 + x
print "x2", x
num += num % 4 + 1
print "num2", num
