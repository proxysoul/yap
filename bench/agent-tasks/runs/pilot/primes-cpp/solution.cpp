// Counts primes strictly below N using a sieve of Eratosthenes.
// Usage: ./sol N   (0 <= N <= 10000000)
#include <cstdio>
#include <cstdlib>
#include <vector>

int main(int argc, char** argv) {
    if (argc != 2) {
        std::fprintf(stderr, "usage: %s N\n", argv[0]);
        return 1;
    }

    char* end = nullptr;
    unsigned long long parsed = std::strtoull(argv[1], &end, 10);
    if (end == argv[1] || *end != '\0') {
        std::fprintf(stderr, "error: N must be a decimal integer\n");
        return 1;
    }
    if (parsed > 10000000ULL) {
        std::fprintf(stderr, "error: N must be at most 10000000\n");
        return 1;
    }

    const std::size_t n = static_cast<std::size_t>(parsed);
    unsigned long long count = 0;

    // composite[i] == 1 means i is not prime; only indices < n are tracked.
    std::vector<unsigned char> composite(n, 0);

    for (std::size_t i = 2; i < n; ++i) {
        if (composite[i]) {
            continue;
        }
        ++count;
        if (i * i < n) {
            for (std::size_t j = i * i; j < n; j += i) {
                composite[j] = 1;
            }
        }
    }

    std::printf("%llu\n", count);
    return 0;
}
