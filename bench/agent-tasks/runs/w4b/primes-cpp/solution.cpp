// Counts the primes strictly below N (0 <= N <= 10000000) with a sieve of Eratosthenes.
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
    size_t len = std::strlen(s);
    if (len == 0 || len > 8) {
        std::fprintf(stderr, "N must be an integer in [0, 10000000]\n");
        return 1;
    }
    unsigned long long n = 0;
    for (size_t i = 0; i < len; ++i) {
        if (s[i] < '0' || s[i] > '9') {
            std::fprintf(stderr, "N must be an integer in [0, 10000000]\n");
            return 1;
        }
        n = n * 10 + static_cast<unsigned>(s[i] - '0');
    }
    if (n > 10000000ULL) {
        std::fprintf(stderr, "N must be an integer in [0, 10000000]\n");
        return 1;
    }

    unsigned long long count = 0;
    if (n > 2) {
        std::vector<unsigned char> composite(n, 0);
        for (unsigned long long i = 2; i < n; ++i) {
            if (composite[i]) continue;
            ++count;
            if (i * i < n) {
                for (unsigned long long j = i * i; j < n; j += i) composite[j] = 1;
            }
        }
    }

    std::printf("%llu\n", count);
    return 0;
}
