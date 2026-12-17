-- solution.yap: ROT13 of file IN written to OUT. Usage: sol IN OUT
arg src 1 got
if got == 0 { dip 1 }
arg dst 2 got
if got == 0 { dip 1 }
slurp data src n
if n == 0xFFFFFFFF { dip 1 }
for i in 0..n {
  c = data[i]
  if c >= 97 && c <= 122 {
    data[i] = (c - 97 + 13) % 26 + 97
  }
  if c >= 65 && c <= 90 {
    data[i] = (c - 65 + 13) % 26 + 65
  }
}
dump data n dst ok
if ok == 0 { dip 1 }
dip 0
