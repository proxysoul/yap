-- solution.yap: total the scores and find the best name (first on tie)
tape buf 262144
slurp buf 1 n
total = 0
have = 0
best = 0
bs = 0
be = 0
i = 0
while i < n {
  sa = i
  while i < n && buf[i] != 44 { i++ }
  ea = i
  i++
  v = 0
  while i < n && buf[i] >= 48 && buf[i] <= 57 {
    v = v * 10 + (buf[i] - 48)
    i++
  }
  total += v
  if have == 0 || v > best {
    best = v
    bs = sa
    be = ea
    have = 1
  }
  while i < n && buf[i] != 10 { i++ }
  i++
}
print "total", total
if have == 0 { print "best none" } else { print "best", buf[bs:be] }
dip 0
