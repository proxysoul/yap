-- solution.yap: prints how many primes are below N (sieve of Eratosthenes)
tape buf 64
arg buf 1 got
if got == 0 { dip 1 }
n = 0
for i in 0..got {
  c = buf[i]
  if c >= '0' && c <= '9' { n = n * 10 + c - 48 }
}
count = 0
for i in 2..n {
  if comp[i] == 0 {
    count++
    if i < 3163 {
      for j = i * i; j < n; j += i { comp[j] = 1 }
    }
  }
}
print count
dip 0
