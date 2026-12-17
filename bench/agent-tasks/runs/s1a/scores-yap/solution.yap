-- solution.yap: sum the scores in FILE and print the best name
tape data 65536
tape nm 32
tape bn 32
arg fname 1 got
if got == 0 { dip 1 }
slurp data fname n
if n == 0xFFFFFFFF { dip 1 }
set total 0
set cnt 0
set best 0
set mode 0
set cur 0
set nl 0
set bl 0
for i in 0..n {
  c = data[i]
  if c == 44 { mode = 1 }
  if c == 10 { do fin }
  if mode == 0 && c >= 65 { nm[nl] = c; nl++ }
  if mode == 1 && c >= 48 && c <= 57 { cur = cur * 10 + c - 48 }
}
do fin
print "total", total
if cnt == 0 { print "best none" } else { print "best", bn[0:bl] }
dip 0
vibe fin
if mode == 1 {
  total += cur
  if cnt == 0 || cur > best {
    best = cur
    bl = nl
    for k in 0..nl { bn[k] = nm[k] }
  }
  cnt++
}
mode = 0
cur = 0
nl = 0
done
