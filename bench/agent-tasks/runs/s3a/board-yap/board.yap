-- board: prints X wins, O wins or none for a tic-tac-toe board given as 9 characters
arg b 1 got
bad = 0
empty = 0
if got != 9 { bad = 1 }
if bad == 0 {
  for j in 0..9 {
    c = b[j]
    if c != 'X' && c != 'O' && c != '.' { bad = 1 }
    if c == '.' { empty = 1 }
  }
}
if bad == 1 {
  yap invalid
  dip 0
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
if empty == 0 { yap draw } else { yap none }
