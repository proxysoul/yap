-- solution.yap: sum the scores in a "name,score" file and find the best name
-- build: ./yap solution.yap sol   run: ./sol FILE
slurp data 1 n
total = 0
have = 0
bsc = 0
bs = 0
be = 0
i = 0
loop {
  if i >= n { break }
  start = i
  loop {
    if i >= n { break }
    c = data[i]
    if c == 44 { break }
    i++
  }
  len = i - start
  i++
  sc = 0
  loop {
    if i >= n { break }
    c = data[i]
    if c < 48 { break }
    if c > 57 { break }
    sc = sc * 10 + c - 48
    i++
  }
  loop {
    if i >= n { break }
    c = data[i]
    if c == 10 { break }
    i++
  }
  i++
  total += sc
  if have == 0 || sc > bsc {
    bsc = sc
    bs = start
    be = start + len
    have = 1
  }
}
print "total", total
if have == 0 {
  print "best none"
} else {
  print "best", data[bs:be]
}
dip 0