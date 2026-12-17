-- count primes below N with a sieve of Eratosthenes
arg n 1
tape s 10000002
count = 0
for i in 2..n {
  if s[i] == 0 {
    count++
    if i <= 3162 {
      j = i * i
      while j < n {
        s[j] = 1
        j += i
      }
    }
  }
}
print count
