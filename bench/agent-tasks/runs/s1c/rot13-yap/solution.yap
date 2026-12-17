-- rot13: ./sol IN OUT, letters rotate 13, other bytes copied
tape name 4096
tape data 65536
tape out 4096
arg name 1 got
if got == 0 { dip 1 }
slurp data name n
if n == 0xFFFFFFFF { dip 1 }
for i in 0..n {
  c = data[i]
  if c >= 97 && c <= 122 {
    c = c + 13
    if c > 122 { c = c - 26 }
    data[i] = c
  } else if c >= 65 && c <= 90 {
    c = c + 13
    if c > 90 { c = c - 26 }
    data[i] = c
  }
}
arg out 2 got
if got == 0 { dip 1 }
dump data n out ok
if ok == 0 { dip 1 }
dip 0
