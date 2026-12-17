-- solution.yap: count primes below N (0..10000000)
-- build: ./yap solution.yap sol    run: ./sol N
tape s 16
tape comp 10000001
arg s 1 got
if got == 0 { dip 1 }
set n 0
for i in 0..got {
  c = s[i]
  if c < 48 || c > 57 { dip 1 }
  n = n * 10 + (c - 48)
}
if n > 10000000 { dip 1 }
set cnt 0
for i in 2..n {
  v = comp[i]
  if v == 0 {
    cnt++
    if i < 3163 {
      j = i * i
      while j < n {
        comp[j] = 1
        j += i
      }
    }
  }
}
print cnt