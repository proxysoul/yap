#include <cerrno>
#include <cctype>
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
    const char* s = argv[1];
    if (*s == '\0' || !std::isdigit(static_cast<unsigned char>(*s))) {
        std::fprintf(stderr, "error: N must be a decimal number in [0, 10000000]\n");
        return 1;
    }
    errno = 0;
    char* end = nullptr;
    unsigned long long n = std::strtoull(s, &end, 10);
    if (errno != 0 || *end != '\0' || n > 10000000ULL) {
        std::fprintf(stderr, "error: N must be a decimal number in [0, 10000000]\n");
        return 1;
    }

    if (n < 3) {
        std::printf("0\n");
        return 0;
    }

    // Sieve of Eratosthenes over [0, n-1]: count primes strictly below n.
    const std::size_t limit = static_cast<std::size_t>(n - 1);
    std::vector<std::uint8_t> composite(limit + 1, 0);
    composite[0] = 1;
    composite[1] = 1;
    for (std::size_t i = 2; i * i <= limit; ++i) {
        if (composite[i]) continue;
        for (std::size_t j = i * i; j <= limit; j += i) composite[j] = 1;
    }

    unsigned long long count = 0;
    for (std::size_t i = 2; i <= limit; ++i) {
        if (!composite[i]) ++count;
    }

    std::printf("%llu\n", count);
    return 0;
}
