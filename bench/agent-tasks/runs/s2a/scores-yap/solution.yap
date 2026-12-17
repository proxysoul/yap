-- solution.yap: sums the scores in FILE and finds the best name
-- usage: ./sol FILE  (each line: name,score)
slurp data 1 n
i = 0
total = 0
has = 0
best = 0
bs = 0
be = 0
while i < n {
  ls = i
  loop {
    if i >= n { break }
    c = data[i]
    if c == ',' { break }
    if c == 10 { break }
    i++
  }
  ne = i
  if i < n {
    c = data[i]
    if c == ',' {
      i++
      sc = 0
      loop {
        if i >= n { break }
        c = data[i]
        if c < '0' { break }
        if c > '9' { break }
        sc = sc * 10 + c - 48
        i++
      }
      total += sc
      if has == 0 {
        has = 1
        best = sc
        bs = ls
        be = ne
      }
      if sc > best {
        best = sc
        bs = ls
        be = ne
      }
    }
  }
  loop {
    if i >= n { break }
    c = data[i]
    i++
    if c == 10 { break }
  }
}
print "total", total
if has == 0 {
  print "best none"
} else {
  print "best", data[bs:be]
}
dip 0
