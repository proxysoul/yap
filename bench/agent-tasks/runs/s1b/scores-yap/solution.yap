-- solution.yap: sums scores in FILE and names the top scorer
-- build: ./yap solution.yap sol   run: ./sol FILE
tape f 4096
tape data 65536
arg f 1 got
if got == 0 { dip 1 }
slurp data f n
if n == 0xFFFFFFFF { dip 1 }
set pos 0
set total 0
set have 0
set bs 0
set be 0
set best 0
while pos < n {
  ns = pos
  while pos < n {
    c = data[pos]
    if c == 44 { break }
    pos++
  }
  if pos >= n { break }
  ne = pos
  pos++
  v = 0
  while pos < n {
    c = data[pos]
    if c == 10 { break }
    if c >= 48 && c <= 57 { v = v * 10 + (c - 48) }
    pos++
  }
  total += v
  if have == 0 { best = v; bs = ns; be = ne; have = 1 }
  if have == 1 && v > best { best = v; bs = ns; be = ne }
  pos++
}
print "total", total
if have == 0 { print "best", "none" } else { print "best", data[bs:be] }
dip 0
