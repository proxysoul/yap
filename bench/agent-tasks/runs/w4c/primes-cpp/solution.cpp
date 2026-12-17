// Counts primes strictly below N using a sieve of Eratosthenes.
// Usage: ./sol N   (0 <= N <= 10000000)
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

    const char* s = argv[1];
    if (*s < '0' || *s > '9') {
        std::fprintf(stderr, "error: N must be a decimal number from 0 to 10000000\n");
        return 1;
    }

    char* end = nullptr;
    errno = 0;
    unsigned long long n = std::strtoull(s, &end, 10);
    if (errno != 0 || *end != '\0' || n > 10000000ULL) {
        std::fprintf(stderr, "error: N must be a decimal number from 0 to 10000000\n");
        return 1;
    }

    const std::size_t limit = static_cast<std::size_t>(n);  // count primes in [0, limit)
    std::vector<std::uint8_t> composite(limit, 0);

    unsigned long long count = 0;
    for (std::size_t i = 2; i < limit; ++i) {
        if (composite[i]) continue;
        ++count;
        for (std::size_t j = i * i; j < limit; j += i) {
            composite[j] = 1;
        }
    }

    std::printf("%llu\n", count);
    return 0;
}
