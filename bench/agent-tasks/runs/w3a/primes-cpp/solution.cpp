// Count primes strictly below N (0 <= N <= 10000000) with an odd-only sieve.
// Usage: ./sol N
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>

int main(int argc, char** argv) {
    if (argc != 2) {
        std::fprintf(stderr, "Usage: %s N\n", argc > 0 ? argv[0] : "sol");
        return 1;
    }

    char* end = nullptr;
    long long n = std::strtoll(argv[1], &end, 10);
    if (end == argv[1] || *end != '\0' || n < 0 || n > 10000000LL) {
        std::fprintf(stderr, "N must be a decimal integer in [0, 10000000]\n");
        return 1;
    }

    if (n <= 2) {
        std::printf("0\n");
        return 0;
    }

    // composite[i] == 1 means the odd number 2*i+1 is composite.
    // Index 0 (the number 1) is marked composite; index i covers 2i+1 < n.
    const std::size_t half = static_cast<std::size_t>(n / 2) + 1;
    std::vector<unsigned char> composite(half, 0);
    composite[0] = 1;

    for (std::size_t i = 1; ; ++i) {
        const std::size_t p = 2 * i + 1;
        if (p * p >= static_cast<std::size_t>(n)) break;
        if (composite[i]) continue;
        for (std::size_t j = (p * p) / 2; j < half; j += p) {
            composite[j] = 1;
        }
    }

    long long count = 1;  // the prime 2 (n > 2 here)
    for (std::size_t i = 1; i < half; ++i) {
        const long long v = 2 * static_cast<long long>(i) + 1;
        if (v >= n) break;
        if (!composite[i]) ++count;
    }

    std::printf("%lld\n", count);
    return 0;
}
