// Counts primes strictly below N (N in 0..10000000) using a sieve of Eratosthenes.
// Usage: ./sol N   -> prints the count followed by a newline.

#include <cctype>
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
    if (*s == '\0' || !std::isdigit(static_cast<unsigned char>(*s))) {
        std::fprintf(stderr, "error: N must be a non-negative decimal integer\n");
        return 1;
    }

    errno = 0;
    char* end = nullptr;
    unsigned long long parsed = std::strtoull(s, &end, 10);
    if (errno != 0 || *end != '\0' || parsed > 10000000ULL) {
        std::fprintf(stderr, "error: N must be an integer from 0 to 10000000\n");
        return 1;
    }

    const std::uint64_t n = parsed;
    std::uint64_t count = 0;

    if (n > 2) {
        // composite[i] != 0 means i is known to be composite. Indices 0..n-1.
        std::vector<unsigned char> composite(n, 0);
        for (std::uint64_t i = 2; i < n; ++i) {
            if (composite[i]) continue;
            ++count;
            if (i * i < n) {
                for (std::uint64_t j = i * i; j < n; j += i) {
                    composite[j] = 1;
                }
            }
        }
    }

    std::printf("%llu\n", static_cast<unsigned long long>(count));
    return 0;
}
