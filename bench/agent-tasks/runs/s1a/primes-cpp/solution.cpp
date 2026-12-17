// Prints the number of primes strictly below N (0 <= N <= 10000000).
// Usage: ./sol N
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>

int main(int argc, char** argv) {
    if (argc != 2) {
        std::fprintf(stderr, "usage: %s N\n", argv[0]);
        return 1;
    }

    const char* s = argv[1];
    char* end = nullptr;
    unsigned long long n = std::strtoull(s, &end, 10);
    if (end == s || *end != '\0' || s[0] == '-' || n > 10000000ULL) {
        std::fprintf(stderr, "error: N must be a decimal integer in [0, 10000000]\n");
        return 1;
    }

    if (n <= 2) {
        std::printf("0\n");
        return 0;
    }

    // composite[i] == 1 means i is not prime; covers indices [0, n).
    const std::size_t limit = static_cast<std::size_t>(n);
    std::vector<unsigned char> composite(limit, 0);
    composite[0] = 1;
    composite[1] = 1;

    for (std::size_t i = 2; i * i < limit; ++i) {
        if (!composite[i]) {
            for (std::size_t j = i * i; j < limit; j += i) {
                composite[j] = 1;
            }
        }
    }

    unsigned long long count = 0;
    for (std::size_t i = 2; i < limit; ++i) {
        if (!composite[i]) ++count;
    }

    std::printf("%llu\n", count);
    return 0;
}
