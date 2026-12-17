-- solution.yap: sum scores and find the best name in FILE (name,score lines)
tape fname 256
tape data 65536
arg fname 1 got
if got == 0 { dip 1 }
slurp data fname n
if n == 0xFFFFFFFF { dip 1 }
set total 0
set have 0
set ls 0
set cpos 0
set comma 0
set num 0
set bs 0
set be 0
set bv 0
set m n
add m 1
for i in 0..m {
  grab c data i
  if i == n { set c 10 }
  if c == 44 {
    cpos = i
    comma = 1
    num = 0
  }
  if c >= 48 && c <= 57 && comma == 1 { num = num * 10 + c - 48 }
  if c == 10 {
    if comma == 1 {
      total = total + num
      if have == 0 || num > bv {
        bv = num
        have = 1
        bs = ls
        be = cpos
      }
    }
    ls = i + 1
    comma = 0
    num = 0
  }
}
print "total", total
if have == 0 { print "best none" } else { print "best", data[bs:be] }
dip 0
