-- solution.yap: ROT13 of file IN written to file OUT
-- build: ./yap solution.yap sol    run: ./sol IN OUT
tape data 60000
slurp data 1 n
for i in 0..n {
  c = data[i]
  if c >= 'a' && c <= 'z' { data[i] = 'a' + (c - 'a' + 13) % 26 }
  if c >= 'A' && c <= 'Z' { data[i] = 'A' + (c - 'A' + 13) % 26 }
}
dump data n 2
dip 0
