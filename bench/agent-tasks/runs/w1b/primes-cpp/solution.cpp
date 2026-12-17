// Counts primes strictly below N using a sieve of Eratosthenes.
// Usage: ./sol N   (N is a decimal integer, 0 <= N <= 10000000)

#include <cstdio>
#include <cstdlib>
#include <vector>

int main(int argc, char** argv) {
    if (argc != 2) {
        std::fprintf(stderr, "usage: %s N\n", argv[0]);
        return 1;
    }

    const char* s = argv[1];
    if (*s == '\0') {
        std::fprintf(stderr, "error: N must be a decimal number\n");
        return 1;
    }
    unsigned long long n = 0;
    for (const char* p = s; *p; ++p) {
        if (*p < '0' || *p > '9') {
            std::fprintf(stderr, "error: N must be a decimal number\n");
            return 1;
        }
        n = n * 10 + static_cast<unsigned>(*p - '0');
        if (n > 100000000ULL) {
            std::fprintf(stderr, "error: N out of range\n");
            return 1;
        }
    }

    // Primes below n: candidates are 2..n-1.
    if (n <= 2) {
        std::printf("0\n");
        return 0;
    }

    const std::size_t limit = static_cast<std::size_t>(n); // exclusive bound
    std::vector<unsigned char> composite(limit, 0);
    std::size_t count = 0;

    for (std::size_t i = 2; i < limit; ++i) {
        if (composite[i]) continue;
        ++count;
        if (i <= (limit - 1) / i) {
            for (std::size_t j = i * i; j < limit; j += i) {
                composite[j] = 1;
            }
        }
    }

    std::printf("%zu\n", count);
    return 0;
}
