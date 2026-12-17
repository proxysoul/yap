#include <cstdint>
#include <cstdio>
#include <string>
#include <vector>

int main(int argc, char** argv) {
    if (argc != 2) {
        std::fprintf(stderr, "usage: %s N\n", argv[0]);
        return 1;
    }

    const std::string arg = argv[1];
    if (arg.empty() || arg.size() > 8) {
        std::fprintf(stderr, "error: N must be a decimal number from 0 to 10000000\n");
        return 1;
    }

    std::uint64_t n = 0;
    for (char c : arg) {
        if (c < '0' || c > '9') {
            std::fprintf(stderr, "error: N must be a decimal number from 0 to 10000000\n");
            return 1;
        }
        n = n * 10 + static_cast<std::uint64_t>(c - '0');
    }
    if (n > 10000000ULL) {
        std::fprintf(stderr, "error: N must be a decimal number from 0 to 10000000\n");
        return 1;
    }

    if (n <= 2) {
        std::printf("0\n");
        return 0;
    }

    // Sieve of Eratosthenes over [0, n): composite[i] != 0 means i is not prime.
    const std::size_t limit = static_cast<std::size_t>(n);
    std::vector<std::uint8_t> composite(limit, 0);
    composite[0] = 1;
    composite[1] = 1;

    for (std::size_t i = 2; i * i < limit; ++i) {
        if (composite[i]) continue;
        for (std::size_t j = i * i; j < limit; j += i) {
            composite[j] = 1;
        }
    }

    std::uint64_t count = 0;
    for (std::size_t i = 2; i < limit; ++i) {
        if (!composite[i]) ++count;
    }

    std::printf("%llu\n", static_cast<unsigned long long>(count));
    return 0;
}
