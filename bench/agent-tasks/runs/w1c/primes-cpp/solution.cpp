// Counts primes below N with an odd-only Sieve of Eratosthenes.
// Usage: ./sol N   (0 <= N <= 10000000)

#include <cerrno>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>

int main(int argc, char** argv) {
    if (argc != 2) {
        std::fprintf(stderr, "usage: %s N\n", argv[0]);
        return 1;
    }

    const char* arg = argv[1];
    if (arg[0] == '\0' || arg[0] == '-' || arg[0] == '+') {
        std::fprintf(stderr, "error: N must be a decimal number in [0, 10000000]\n");
        return 1;
    }

    char* end = nullptr;
    errno = 0;
    unsigned long long parsed = std::strtoull(arg, &end, 10);
    if (errno != 0 || *end != '\0' || parsed > 10000000ULL) {
        std::fprintf(stderr, "error: N must be a decimal number in [0, 10000000]\n");
        return 1;
    }

    const uint64_t n = parsed;
    if (n <= 2) {
        std::printf("0\n");
        return 0;
    }

    // comp[i] represents the odd number 2*i+1; odd numbers below n are 1..n-1.
    const uint64_t m = n / 2;
    std::vector<uint8_t> comp(m, 0);
    comp[0] = 1;  // 1 is not prime

    for (uint64_t i = 1; (2 * i + 1) * (2 * i + 1) < n; ++i) {
        if (comp[i]) continue;
        const uint64_t p = 2 * i + 1;
        // Odd multiples of p starting at p*p: index of p*p is (p*p-1)/2,
        // and stepping by 2p in value means stepping by p in index.
        for (uint64_t idx = (p * p) / 2; idx < m; idx += p) {
            comp[idx] = 1;
        }
    }

    uint64_t count = 1;  // the prime 2
    for (uint64_t i = 1; i < m; ++i) {
        if (!comp[i]) ++count;
    }

    std::printf("%llu\n", static_cast<unsigned long long>(count));
    return 0;
}
