// Counts the primes strictly below N using a sieve of Eratosthenes.
// Usage: ./sol N   (0 <= N <= 10000000)

#include <cstdio>
#include <cstdlib>
#include <cstring>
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
        if (n > 10000000ULL) {
            std::fprintf(stderr, "error: N must be between 0 and 10000000\n");
            return 1;
        }
    }

    if (n < 3) {
        std::printf("0\n");
        return 0;
    }

    // composite[i] != 0 means i is not prime; indices cover [0, n).
    std::vector<unsigned char> composite(n, 0);
    unsigned long long count = 0;
    for (unsigned long long i = 2; i < n; ++i) {
        if (composite[i]) continue;
        ++count;
        if (i * i < n) {
            for (unsigned long long j = i * i; j < n; j += i) {
                composite[j] = 1;
            }
        }
    }

    std::printf("%llu\n", count);
    return 0;
}
