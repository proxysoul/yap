#include <charconv>
#include <cstdint>
#include <cstdio>
#include <string_view>
#include <vector>

int main(int argc, char** argv) {
    if (argc != 2) {
        std::fprintf(stderr, "usage: %s N\n", argv[0]);
        return 1;
    }
    std::string_view arg(argv[1]);
    std::uint64_t n = 0;
    auto [ptr, ec] = std::from_chars(arg.data(), arg.data() + arg.size(), n, 10);
    if (ec != std::errc() || ptr != arg.data() + arg.size() || n > 10000000ULL) {
        std::fprintf(stderr, "N must be a decimal integer in [0, 10000000]\n");
        return 1;
    }

    // Count primes strictly below n with a sieve of Eratosthenes.
    std::uint64_t count = 0;
    if (n > 2) {
        std::vector<std::uint8_t> composite(n, 0);
        for (std::uint64_t i = 2; i * i < n; ++i) {
            if (!composite[i]) {
                for (std::uint64_t j = i * i; j < n; j += i) {
                    composite[j] = 1;
                }
            }
        }
        for (std::uint64_t i = 2; i < n; ++i) {
            if (!composite[i]) {
                ++count;
            }
        }
    }

    std::printf("%llu\n", static_cast<unsigned long long>(count));
    return 0;
}
