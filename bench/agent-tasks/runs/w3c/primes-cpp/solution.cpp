// Usage: ./sol N
// Prints the number of primes strictly below N, followed by a newline.
#include <cctype>
#include <cstdio>
#include <cstdlib>
#include <vector>

int main(int argc, char** argv) {
    if (argc != 2 || argv[1][0] == '\0' || !std::isdigit(static_cast<unsigned char>(argv[1][0]))) {
        std::fprintf(stderr, "usage: %s N\n", argv[0]);
        return 1;
    }

    char* end = nullptr;
    unsigned long long parsed = std::strtoull(argv[1], &end, 10);
    if (*end != '\0') {
        std::fprintf(stderr, "error: N must be a decimal number\n");
        return 1;
    }

    const std::size_t n = static_cast<std::size_t>(parsed);

    // composite[i] == 1 means i is known not to be prime; indices cover [0, n).
    std::vector<unsigned char> composite(n, 0);

    std::size_t count = 0;
    for (std::size_t i = 2; i < n; ++i) {
        if (composite[i]) continue;
        ++count;
        if (i <= n / i) {  // i * i < n without overflow concerns
            for (std::size_t j = i * i; j < n; j += i) composite[j] = 1;
        }
    }

    std::printf("%zu\n", count);
    return 0;
}
