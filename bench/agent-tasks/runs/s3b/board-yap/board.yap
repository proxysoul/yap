-- board: prints X wins, O wins, draw or none for a tic-tac-toe board given as 9 characters; invalid when the argument is not 9 of X O .
arg b 1 got
if got != 9 {
  yap invalid
  dip 0
}
for i in 0..9 {
  c = b[i]
  if c != 'X' && c != 'O' && c != '.' {
    yap invalid
    dip 0
  }
}
tape lines 32
at = 0
ink lines at 012345678036147258048246
for i in 0..8 {
  x = lines[i * 3] - '0'
  y = lines[i * 3 + 1] - '0'
  z = lines[i * 3 + 2] - '0'
  p = b[x]
  if p == '.' || p != b[y] || p != b[z] { continue }
  if p == 'X' { yap X wins } else { yap O wins }
  dip 0
}
dots = 0
for i in 0..9 {
  if b[i] == '.' { dots++ }
}
if dots == 0 { yap draw } else { yap none }
