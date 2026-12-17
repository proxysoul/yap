-- solution.yap: count primes below N with a sieve of Eratosthenes
-- build ./yap solution.yap sol, run ./sol N
arg n 1
tape composite 10000000
i = 2
while i * i < n {
  if composite[i] == 0 {
    j = i * i
    while j < n {
      composite[j] = 1
      j += i
    }
  }
  i++
}
count = 0
for k in 2..n {
  if composite[k] == 0 { count++ }
}
print count
