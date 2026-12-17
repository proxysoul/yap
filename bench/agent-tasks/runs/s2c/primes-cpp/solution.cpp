// Usage: sol N
// Prints the number of primes strictly below N (0 <= N <= 10000000), then a newline.
#include <cstdio>
#include <cstdlib>
#include <vector>

int main(int argc, char** argv) {
    if (argc != 2) {
        std::fprintf(stderr, "usage: %s N\n", argv[0]);
        return 1;
    }

    char* end = nullptr;
    long long n = std::strtoll(argv[1], &end, 10);
    if (end == argv[1] || *end != '\0' || n < 0 || n > 10000000LL) {
        std::fprintf(stderr, "error: N must be an integer in [0, 10000000]\n");
        return 1;
    }

    // Sieve of Eratosthenes over [0, n): composite[i] != 0 means i is not prime.
    std::vector<unsigned char> composite(static_cast<size_t>(n), 0);
    long long count = 0;
    for (long long i = 2; i < n; ++i) {
        if (composite[static_cast<size_t>(i)]) continue;
        ++count;
        for (long long j = i * i; j < n; j += i) {
            composite[static_cast<size_t>(j)] = 1;
        }
    }

    std::printf("%lld\n", count);
    return 0;
}
