// Counts the primes strictly below N using an odd-only Sieve of Eratosthenes.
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
    if (end == argv[1] || *end != '\0' || argv[1][0] == '-') {
        std::fprintf(stderr, "error: N must be a non-negative decimal integer\n");
        return 1;
    }
    if (parsed > 10000000ULL) {
        std::fprintf(stderr, "error: N must be at most 10000000\n");
        return 1;
    }

    const std::size_t n = static_cast<std::size_t>(parsed);
    if (n <= 2) {
        std::printf("0\n");
        return 0;
    }

    // composite[i] represents the odd number 2*i + 1.
    // Covers every odd value up to n - 1 (index (n-2)/2 at most).
    const std::size_t size = n / 2 + 1;
    std::vector<unsigned char> composite(size, 0);

    for (std::size_t i = 1; ; ++i) {
        const std::size_t p = 2 * i + 1;
        if (p * p >= n) break;
        if (composite[i]) continue;
        // Start at p*p (index (p*p - 1) / 2) and step by p in index space (value step 2p).
        for (std::size_t j = (p * p) / 2; j < size; j += p) {
            composite[j] = 1;
        }
    }

    // Prime 2 is below N (since N > 2); count odd primes below N.
    std::size_t count = 1;
    for (std::size_t i = 1; 2 * i + 1 < n; ++i) {
        if (!composite[i]) ++count;
    }

    std::printf("%zu\n", count);
    return 0;
}
