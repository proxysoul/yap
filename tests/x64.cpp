#include <cstdio>

static unsigned r[8];
static unsigned n, a, b, at;

static void twice() { a *= 2; }

int main() {
    n = 0;
    do { n += 1; r[n] = n; } while (n < 7);
    a = 0;
    b = 0;
    do { at = r[b]; a += at; b += 1; } while (b < 8);
    twice();
    std::printf("sum=%u\n", a);
    b = 100;
    b /= 7;
    b *= 3;
    b ^= 5;
    std::printf("calc=%u\n", b);
    std::puts("ayo");
    return 3;
}
