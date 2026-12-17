-- count primes below N with a sieve of Eratosthenes
arg n 1
root lim n
add hi lim 1
for i in 2..hi {
  c = sv[i]
  if c == 0 {
    j = i * i
    while j < n {
      sv[j] = 1
      j += i
    }
  }
}
count = 0
for i in 2..n {
  c = sv[i]
  if c == 0 { count++ }
}
print count
