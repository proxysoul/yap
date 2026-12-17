#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>

// Counts primes strictly below N using an odd-only sieve of Eratosthenes.
static std::uint64_t count_primes_below(std::uint64_t n) {
    if (n <= 2) return 0;
    // composite[i] represents the odd number 2*i + 1; index 0 (value 1) is not prime.
    const std::uint64_t half = n / 2;  // odd values v < n map to i < n/2 when n is even or odd
    std::vector<unsigned char> composite(half + 1, 0);
    composite[0] = 1;
    for (std::uint64_t i = 1; ; ++i) {
        std::uint64_t p = 2 * i + 1;
        if (p * p >= n) break;
        if (composite[i]) continue;
        for (std::uint64_t j = (p * p) / 2; j <= half && j < composite.size(); j += p)
            composite[j] = 1;
    }
    std::uint64_t count = 1;  // the prime 2
    for (std::uint64_t i = 1; 2 * i + 1 < n && i < composite.size(); ++i)
        if (!composite[i]) ++count;
    return count;
}

int main(int argc, char** argv) {
    if (argc != 2) {
        std::fprintf(stderr, "usage: %s N\n", argv[0]);
        return 1;
    }
    char* end = nullptr;
    unsigned long long n = std::strtoull(argv[1], &end, 10);
    if (end == argv[1] || *end != '\0' || n > 10000000ULL) {
        std::fprintf(stderr, "N must be a decimal integer in [0, 10000000]\n");
        return 1;
    }
    std::printf("%llu\n", static_cast<unsigned long long>(count_primes_below(n)));
    return 0;
}
