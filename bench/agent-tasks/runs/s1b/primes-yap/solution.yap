-- primes below N: sieve of Eratosthenes, usage: ./sol N
arg s 1 got
if got == 0 { dip 1 }
n = 0
for i in 0..got {
  c = s[i]
  if c < 48 { dip 1 }
  if c > 57 { dip 1 }
  n = n * 10 + (c - 48)
}
tape sieve 10000000
count = 0
root r n
top = r + 1
for i in 2..top {
  c = sieve[i]
  if c == 0 {
    j = i * i
    while j < n {
      sieve[j] = 1
      j += i
    }
  }
}
for i in 2..n {
  c = sieve[i]
  if c == 0 { count++ }
}
print count
