-- solution.yap: sums scores and finds the best name in FILE (lines: name,score)
slurp data 1 n
total = 0
have = 0
bestV = 0
bestS = 0
bestE = 0
ls = 0
cm = 0
v = 0
for i in 0..n {
  c = data[i]
  if c == 10 {
    if i > ls { do fin }
    ls = i + 1
    cm = 0
    v = 0
  } else if c == 44 {
    cm = i
    v = 0
  } else if cm != 0 {
    v = v * 10 + c - 48
  }
}
if n > ls { do fin }
print "total", total
if have == 1 {
  print "best", data[bestS:bestE]
} else {
  print "best none"
}
dip 0
vibe fin
total = total + v
if have == 0 {
  have = 1
  bestV = v
  bestS = ls
  bestE = cm
} else if v > bestV {
  bestV = v
  bestS = ls
  bestE = cm
}
done
