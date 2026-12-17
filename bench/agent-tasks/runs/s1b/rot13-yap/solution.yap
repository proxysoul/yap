-- rot13 IN OUT: rotate a-z and A-Z by 13, copy every other byte unchanged
tape data 65536
tape fin 4096
tape fout 4096
arg fin 1 got
if got == 0 { dip 1 }
arg fout 2 got
if got == 0 { dip 1 }
slurp data fin n
if n == 0xFFFFFFFF { dip 1 }
for i in 0..n {
  c = data[i]
  if c >= 65 && c <= 90 {
    c = c - 65 + 13
    if c >= 26 { c -= 26 }
    data[i] = c + 65
  }
  if c >= 97 && c <= 122 {
    c = c - 97 + 13
    if c >= 26 { c -= 26 }
    data[i] = c + 97
  }
}
dump data n fout ok
dip 0
