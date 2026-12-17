// Prints "lines words bytes" for FILE (lines = newline count,
// words = maximal runs of bytes other than space, tab and newline).
#include <cstdio>

int main(int argc, char **argv) {
    if (argc != 2) {
        std::fprintf(stderr, "usage: %s FILE\n", argc > 0 ? argv[0] : "sol");
        return 1;
    }

    FILE *f = std::fopen(argv[1], "rb");
    if (!f) {
        std::fprintf(stderr, "error: cannot open %s\n", argv[1]);
        return 1;
    }

    unsigned long long lines = 0, words = 0, bytes = 0;
    bool inWord = false;
    unsigned char buf[4096];
    size_t n;

    while ((n = std::fread(buf, 1, sizeof buf, f)) > 0) {
        for (size_t i = 0; i < n; ++i) {
            unsigned char c = buf[i];
            ++bytes;
            if (c == '\n') ++lines;
            bool sep = (c == ' ' || c == '\t' || c == '\n');
            if (sep) {
                inWord = false;
            } else {
                if (!inWord) ++words;
                inWord = true;
            }
        }
    }

    if (std::ferror(f)) {
        std::fprintf(stderr, "error: cannot read %s\n", argv[1]);
        std::fclose(f);
        return 1;
    }
    std::fclose(f);

    std::printf("%llu %llu %llu\n", lines, words, bytes);
    return 0;
}
