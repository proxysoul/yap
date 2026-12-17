-- score parser: reads FILE of "name,score" lines, prints total and best name
slurp data 1 n
i = 0
total = 0
have = 0
best = 0
bs = 0
be = 0
while i < n {
  start = i
  while i < n {
    c = data[i]
    if c >= 'a' && c <= 'z' {
      i++
    } else if c >= 'A' && c <= 'Z' {
      i++
    } else {
      break
    }
  }
  nend = i
  if i < n && data[i] == ',' { i++ }
  sc = 0
  while i < n {
    c = data[i]
    if c >= '0' && c <= '9' {
      sc = sc * 10 + c - '0'
      i++
    } else {
      break
    }
  }
  while i < n && data[i] != 10 { i++ }
  if i < n { i++ }
  if nend > start {
    total += sc
    if have == 0 || sc > best {
      best = sc
      bs = start
      be = nend
      have = 1
    }
  }
}
print "total", total
if have == 0 {
  print "best none"
} else {
  print "best", data[bs:be]
}
dip 0
