-- rot13: PROG IN OUT, letters rotate 13, other bytes copied
slurp data 1 n
for i in 0..n {
  c = data[i]
  if c >= 'a' && c <= 'z' { r = c - 97 + 13; if r >= 26 { r -= 26 }; data[i] = r + 97 }
  if c >= 'A' && c <= 'Z' { r = c - 65 + 13; if r >= 26 { r -= 26 }; data[i] = r + 65 }
}
dump data n 2
