// Prints the number of primes strictly below N (N given as argv[1]).
// Usage: ./sol N
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>

int main(int argc, char** argv) {
    if (argc != 2) {
        std::fprintf(stderr, "usage: %s N\n", argc > 0 ? argv[0] : "sol");
        return 1;
    }

    char* end = nullptr;
    unsigned long long n = std::strtoull(argv[1], &end, 10);
    if (end == argv[1] || *end != '\0') {
        std::fprintf(stderr, "error: N must be a decimal integer\n");
        return 1;
    }

    if (n < 3) {
        std::printf("0\n");
        return 0;
    }

    // composite[i] == 1 means i is not prime; indices 0..n-1.
    std::vector<unsigned char> composite(n, 0);
    unsigned long long count = 0;

    for (unsigned long long i = 2; i < n; ++i) {
        if (composite[i]) continue;
        ++count;
        if (i * i < n) {
            for (unsigned long long j = i * i; j < n; j += i) {
                composite[j] = 1;
            }
        }
    }

    std::printf("%llu\n", count);
    return 0;
}
