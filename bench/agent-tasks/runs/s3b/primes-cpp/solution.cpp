// Counts the primes strictly below N (0 <= N <= 10000000) using a sieve of Eratosthenes.
#include <cerrno>
#include <cstdio>
#include <cstdlib>
#include <vector>

int main(int argc, char** argv) {
    if (argc != 2) {
        std::fprintf(stderr, "usage: %s N\n", argv[0]);
        return 1;
    }

    char* end = nullptr;
    errno = 0;
    long long n = std::strtoll(argv[1], &end, 10);
    if (errno != 0 || end == argv[1] || *end != '\0' || n < 0 || n > 10000000) {
        std::fprintf(stderr, "N must be an integer in [0, 10000000]\n");
        return 1;
    }

    if (n <= 2) {
        std::printf("0\n");
        return 0;
    }

    const std::size_t limit = static_cast<std::size_t>(n);
    std::vector<char> composite(limit, 0);
    composite[0] = composite[1] = 1;

    for (std::size_t i = 2; i * i < limit; ++i) {
        if (!composite[i]) {
            for (std::size_t j = i * i; j < limit; j += i) {
                composite[j] = 1;
            }
        }
    }

    std::size_t count = 0;
    for (std::size_t i = 2; i < limit; ++i) {
        count += !composite[i];
    }

    std::printf("%zu\n", count);
    return 0;
}
