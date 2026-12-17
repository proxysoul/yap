-- count primes below N with a sieve of Eratosthenes
arg n 1
tape s 10000001
count = 0
i = 2
while i < n {
  if s[i] == 0 {
    count++
    if i <= n / i {
      j = i * i
      while j < n {
        s[j] = 1
        j += i
      }
    }
  }
  i++
}
print count
dip 0
