// Counts primes strictly below N using a sieve of Eratosthenes.
// Usage: ./sol N   (N is a decimal integer in [0, 10000000])

#include <cstdint>
#include <cstdio>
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

    std::uint64_t n = 0;
    for (const char* p = s; *p; ++p) {
        if (*p < '0' || *p > '9') {
            std::fprintf(stderr, "error: N must be a decimal number\n");
            return 1;
        }
        n = n * 10 + static_cast<std::uint64_t>(*p - '0');
        if (n > 10000000ULL) {
            std::fprintf(stderr, "error: N must be in [0, 10000000]\n");
            return 1;
        }
    }

    const std::size_t limit = static_cast<std::size_t>(n);  // candidates are 0..limit-1
    if (limit <= 2) {
        std::printf("0\n");
        return 0;
    }

    // composite[i] != 0 means i is known to be composite.
    std::vector<unsigned char> composite(limit, 0);
    composite[0] = composite[1] = 1;

    for (std::size_t i = 2; i * i < limit; ++i) {
        if (composite[i]) continue;
        for (std::size_t j = i * i; j < limit; j += i) {
            composite[j] = 1;
        }
    }

    std::size_t count = 0;
    for (std::size_t i = 2; i < limit; ++i) {
        count += composite[i] == 0;
    }

    std::printf("%zu\n", count);
    return 0;
}
