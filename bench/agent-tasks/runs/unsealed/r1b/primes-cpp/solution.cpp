// Prints the number of primes strictly below N (N in [0, 10000000]).
#include <cctype>
#include <cstdio>
#include <cstdlib>
#include <vector>

int main(int argc, char** argv) {
    if (argc != 2) {
        std::fprintf(stderr, "usage: %s N\n", argv[0]);
        return 1;
    }
    const char* s = argv[1];
    if (!std::isdigit(static_cast<unsigned char>(s[0]))) {
        std::fprintf(stderr, "error: N must be a non-negative decimal integer\n");
        return 1;
    }
    char* end = nullptr;
    unsigned long long parsed = std::strtoull(s, &end, 10);
    if (*end != '\0' || parsed > 10000000ULL) {
        std::fprintf(stderr, "error: N must be between 0 and 10000000\n");
        return 1;
    }
    const std::size_t n = static_cast<std::size_t>(parsed);

    // composite[i] == 1 means i is not prime; indices 0 and 1 are never counted.
    std::vector<unsigned char> composite(n, 0);
    for (std::size_t i = 2; i * i < n; ++i) {
        if (!composite[i]) {
            for (std::size_t j = i * i; j < n; j += i) {
                composite[j] = 1;
            }
        }
    }

    std::size_t count = 0;
    for (std::size_t i = 2; i < n; ++i) {
        if (!composite[i]) {
            ++count;
        }
    }

    std::printf("%zu\n", count);
    return 0;
}
