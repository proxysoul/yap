-- rot13: ./yap solution.yap sol, then ./sol IN OUT
slurp data 1 n
for i in 0..n {
  c = data[i]
  if c >= 97 && c <= 122 { data[i] = (c - 84) % 26 + 97 }
  if c >= 65 && c <= 90 { data[i] = (c - 52) % 26 + 65 }
}
dump data n 2
