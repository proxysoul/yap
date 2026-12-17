-- wc: prints lines, words and bytes of FILE; exit 1 if it cannot be read
tape name 256
tape data 65536
arg name 1 got
if got == 0 { dip 1 }
slurp data name n
if n == 0xFFFFFFFF { dip 1 }
set lines 0
set words 0
set inw 0
for i in 0..n {
  c = data[i]
  if c == 10 { lines++ }
  if c == 32 || c == 9 || c == 10 {
    inw = 0
  } else {
    if inw == 0 { words++ }
    inw = 1
  }
}
print lines, words, n
dip 0
