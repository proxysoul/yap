-- sums the scores in FILE and names the best line (first on a tie)
slurp data 1 n
total = 0
have = 0
bs = 0
be = 0
bv = 0
i = 0
loop {
  if i >= n { break }
  c = data[i]
  if c == 10 || c == 13 {
    i++
    continue
  }
  s = i
  while i < n {
    c = data[i]
    if c == 44 { break }
    i++
  }
  e = i
  i++
  v = 0
  while i < n {
    c = data[i]
    if c < 48 { break }
    if c > 57 { break }
    d = c - 48
    v = v * 10 + d
    i++
  }
  total += v
  if have == 0 || v > bv {
    have = 1
    bv = v
    bs = s
    be = e
  }
  while i < n {
    c = data[i]
    i++
    if c == 10 { break }
  }
}
print "total", total
if have == 0 {
  print "best none"
} else {
  print "best", data[bs:be]
}
dip 0
