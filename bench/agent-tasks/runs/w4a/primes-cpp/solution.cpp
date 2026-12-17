// Prints the number of primes strictly below N (0 <= N <= 10000000).
// Usage: ./sol N

#include <cerrno>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>

int main(int argc, char** argv) {
    if (argc != 2) {
        std::fprintf(stderr, "usage: %s N\n", argv[0]);
        return 1;
    }

    errno = 0;
    char* end = nullptr;
    unsigned long long n = std::strtoull(argv[1], &end, 10);
    if (errno != 0 || end == argv[1] || *end != '\0' || n > 10000000ULL) {
        std::fprintf(stderr, "error: N must be an integer in [0, 10000000]\n");
        return 1;
    }

    // Sieve of Eratosthenes over [0, n): composite[i] != 0 means i is not prime.
    std::vector<std::uint8_t> composite(n, 0);
    unsigned long long count = 0;

    for (unsigned long long i = 2; i < n; ++i) {
        if (composite[i]) {
            continue;
        }
        ++count;
        for (unsigned long long j = i * i; j < n; j += i) {
            composite[j] = 1;
        }
    }

    std::printf("%llu\n", count);
    return 0;
}
