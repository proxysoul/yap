#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>

// Counts primes strictly below N using a bit-packed-free odd-only sieve.
static uint64_t count_primes_below(uint64_t n) {
    if (n <= 2) return 0;
    // Index i represents the odd number 2*i+1; composite flags for odd numbers < n.
    uint64_t half = n / 2;  // odd numbers 1,3,...,< n correspond to i < n/2 (for n even: i<n/2; odd n: i<=(n-1)/2)
    if (n % 2 == 0) half = n / 2;  // i in [0, n/2) covers odds up to n-1
    else half = (n - 1) / 2;       // i in [0, (n-1)/2) covers odds up to n-2
    std::vector<unsigned char> comp(half, 0);
    uint64_t count = 1;  // prime 2
    for (uint64_t i = 1; i < half; ++i) {
        if (comp[i]) continue;
        uint64_t p = 2 * i + 1;
        ++count;
        if (p * p >= n) continue;
        for (uint64_t j = (p * p) / 2; j < half; j += p) comp[j] = 1;
    }
    return count;
}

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
    uint64_t n = 0;
    for (const char* p = s; *p; ++p) {
        if (*p < '0' || *p > '9') {
            std::fprintf(stderr, "error: N must be a decimal number\n");
            return 1;
        }
        n = n * 10 + static_cast<uint64_t>(*p - '0');
    }
    if (n > 10000000ULL) {
        std::fprintf(stderr, "error: N must be between 0 and 10000000\n");
        return 1;
    }
    std::printf("%llu\n", static_cast<unsigned long long>(count_primes_below(n)));
    return 0;
}
