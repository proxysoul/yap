-- prints how many primes are below N (Sieve of Eratosthenes)
arg n 1
for i in 0..n {
  sieve[i] = 0
}
i = 2
sq = 4
while sq < n {
  v = sieve[i]
  if v == 0 {
    j = sq
    while j < n {
      sieve[j] = 1
      j += i
    }
  }
  i++
  sq = i * i
}
count = 0
for k in 2..n {
  v = sieve[k]
  if v == 0 {
    count++
  }
}
print count
