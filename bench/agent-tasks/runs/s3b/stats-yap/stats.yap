-- stats: prints count, min, max and sum of the numbers in FILE, one number per line
arg name 1 got
slurp buf name size
if size == 0xFFFFFFFF {
  yap usage: stats FILE
  dip 1
}
lo = 0xFFFFFFFF
for i in 0..size {
  c = buf[i]
  if c == 10 {
    if have == 1 { do commit }
    continue
  }
  if c < '0' || c > '9' { continue }
  n = n * 10 + c - '0'
  have = 1
}
if have == 1 { do commit }
if count == 0 { lo = 0 }
print "count", count
print "min", lo
print "max", hi
print "sum", sum
dip 0
vibe commit
count += 1
sum += n
if n < lo { lo = n }
if n > hi { hi = n }
n = 0
have = 0
done
