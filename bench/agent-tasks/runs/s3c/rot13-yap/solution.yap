-- solution.yap: ROT13 of file IN written to file OUT
-- usage: ./sol IN OUT
tape data 65536
slurp data 1 n
for i in 0..n {
  c = data[i]
  if c >= 'a' && c <= 'z' { data[i] = (c - 'a' + 13) % 26 + 'a' }
  if c >= 'A' && c <= 'Z' { data[i] = (c - 'A' + 13) % 26 + 'A' }
}
dump data n 2
dip 0
