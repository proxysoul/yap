#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>

// Counts primes strictly below N using a sieve of Eratosthenes.
// Usage: ./sol N   (0 <= N <= 10000000)
int main(int argc, char** argv) {
    if (argc != 2) {
        std::fprintf(stderr, "Usage: %s N\n", argc > 0 ? argv[0] : "sol");
        return 1;
    }

    const char* s = argv[1];
    if (*s == '\0') {
        std::fprintf(stderr, "error: N must be a decimal number in [0, 10000000]\n");
        return 1;
    }
    long long n = 0;
    for (const char* p = s; *p; ++p) {
        if (*p < '0' || *p > '9') {
            std::fprintf(stderr, "error: N must be a decimal number in [0, 10000000]\n");
            return 1;
        }
        n = n * 10 + (*p - '0');
        if (n > 10000000LL) {
            std::fprintf(stderr, "error: N must be a decimal number in [0, 10000000]\n");
            return 1;
        }
    }

    if (n <= 2) {
        std::printf("0\n");
        return 0;
    }

    // composite[i] == 1 means i is not prime; only indices < n are relevant.
    const size_t limit = static_cast<size_t>(n);
    std::vector<unsigned char> composite(limit, 0);
    composite[0] = composite[1] = 1;
    for (size_t i = 2; i * i < limit; ++i) {
        if (!composite[i]) {
            for (size_t j = i * i; j < limit; j += i) {
                composite[j] = 1;
            }
        }
    }

    size_t count = 0;
    for (size_t i = 2; i < limit; ++i) {
        count += !composite[i];
    }

    std::printf("%zu\n", count);
    return 0;
}
