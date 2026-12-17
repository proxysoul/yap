// Counts the primes strictly below N using a sieve of Eratosthenes.
// Usage: ./sol N   (0 <= N <= 10000000)
#include <cstdint>
#include <cstdio>
#include <vector>

int main(int argc, char* argv[]) {
    if (argc != 2) {
        std::fprintf(stderr, "Usage: %s N\n", argc > 0 ? argv[0] : "sol");
        return 1;
    }

    const char* s = argv[1];
    if (*s == '\0') {
        std::fprintf(stderr, "error: N must be a decimal number\n");
        return 1;
    }

    std::uint64_t n = 0;
    for (const char* p = s; *p != '\0'; ++p) {
        if (*p < '0' || *p > '9') {
            std::fprintf(stderr, "error: N must be a decimal number\n");
            return 1;
        }
        n = n * 10 + static_cast<std::uint64_t>(*p - '0');
        if (n > 10000000ULL) {
            std::fprintf(stderr, "error: N must be between 0 and 10000000\n");
            return 1;
        }
    }

    if (n <= 2) {
        std::printf("0\n");
        return 0;
    }

    // composite[i] == 1 means i is not prime; only indices below n are used.
    const std::size_t limit = static_cast<std::size_t>(n);
    std::vector<std::uint8_t> composite(limit, 0);
    std::uint64_t count = 0;

    for (std::size_t i = 2; i < limit; ++i) {
        if (composite[i]) continue;
        ++count;
        if (i * i < limit) {
            for (std::size_t j = i * i; j < limit; j += i) {
                composite[j] = 1;
            }
        }
    }

    std::printf("%llu\n", static_cast<unsigned long long>(count));
    return 0;
}
