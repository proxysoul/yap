-- solution.yap: print lines, words and bytes of FILE
tape data 65536
set lines 0
set words 0
set inword 0
slurp data 1 n
for i in 0..n {
  c = data[i]
  if c == 10 { lines++ }
  if c == 32 || c == 9 || c == 10 {
    inword = 0
  } else if inword == 0 {
    words++
    inword = 1
  }
}
print lines, words, n
