-- wc: print the lines, words and bytes of FILE
tape fname 256
tape data 65536
arg fname 1 got
if got == 0 { dip 1 }
slurp data fname n
if n == 0xFFFFFFFF { dip 1 }
set lines 0
set words 0
set inw 0
for i in 0..n {
  c = data[i]
  if c == 10 { lines++ }
  sep = 0
  if c == 32 { sep = 1 }
  if c == 9 { sep = 1 }
  if c == 10 { sep = 1 }
  if sep == 1 { inw = 0 }
  if sep == 0 {
    if inw == 0 { words++ }
    inw = 1
  }
}
print lines, words, n
dip 0
