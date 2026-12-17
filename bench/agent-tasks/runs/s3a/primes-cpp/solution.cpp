// Prints the number of primes strictly below N (0 <= N <= 10000000).
// Usage: ./sol N
#include <cstdio>
#include <cstdlib>
#include <vector>

static int fail_usage(const char* prog) {
    std::fprintf(stderr, "Usage: %s N   (N is an integer from 0 to 10000000)\n", prog);
    return 1;
}

int main(int argc, char** argv) {
    if (argc != 2) return fail_usage(argv[0]);

    const char* s = argv[1];
    if (*s == '\0') return fail_usage(argv[0]);

    long long n = 0;
    for (const char* p = s; *p; ++p) {
        if (*p < '0' || *p > '9') return fail_usage(argv[0]);
        n = n * 10 + (*p - '0');
        if (n > 10000000LL) return fail_usage(argv[0]);
    }

    // Sieve of Eratosthenes over [0, n): composite[i] != 0 means i is not prime.
    std::vector<unsigned char> composite(static_cast<size_t>(n), 0);
    long long count = 0;
    for (long long i = 2; i < n; ++i) {
        if (composite[static_cast<size_t>(i)]) continue;
        ++count;
        if (i * i < n) {
            for (long long j = i * i; j < n; j += i)
                composite[static_cast<size_t>(j)] = 1;
        }
    }

    std::printf("%lld\n", count);
    return 0;
}
