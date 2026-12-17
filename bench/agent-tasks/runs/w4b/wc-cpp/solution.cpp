#include <cstdio>

int main(int argc, char** argv) {
    if (argc != 2) {
        std::fprintf(stderr, "usage: %s FILE\n", argv[0]);
        return 1;
    }

    std::FILE* f = std::fopen(argv[1], "rb");
    if (!f) {
        std::fprintf(stderr, "%s: cannot open file\n", argv[1]);
        return 1;
    }

    unsigned long long lines = 0, words = 0, bytes = 0;
    bool inWord = false;
    unsigned char buf[65536];
    std::size_t n;

    while ((n = std::fread(buf, 1, sizeof buf, f)) > 0) {
        for (std::size_t i = 0; i < n; ++i) {
            unsigned char c = buf[i];
            ++bytes;
            if (c == '\n') ++lines;
            bool sep = (c == ' ' || c == '\t' || c == '\n');
            if (sep) {
                inWord = false;
            } else if (!inWord) {
                inWord = true;
                ++words;
            }
        }
    }

    bool failed = std::ferror(f) != 0;
    std::fclose(f);
    if (failed) {
        std::fprintf(stderr, "%s: read error\n", argv[1]);
        return 1;
    }

    std::printf("%llu %llu %llu\n", lines, words, bytes);
    return 0;
}
