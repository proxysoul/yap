-- solution.yap: ROT13 of file IN written to file OUT
-- build: ./yap solution.yap sol    run: ./sol IN OUT
tape buf 60000
slurp buf 1 n
for i in 0..n {
  c = buf[i]
  if c >= 'a' && c <= 'z' { buf[i] = (c - 'a' + 13) % 26 + 'a' }
  if c >= 'A' && c <= 'Z' { buf[i] = (c - 'A' + 13) % 26 + 'A' }
}
dump buf n 2
dip 0
