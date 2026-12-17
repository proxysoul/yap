#include <cstdio>

int main(int argc, char** argv) {
    if (argc < 2) {
        std::fprintf(stderr, "usage: %s FILE\n", argv[0]);
        return 1;
    }
    FILE* f = std::fopen(argv[1], "rb");
    if (!f) {
        std::fprintf(stderr, "cannot open %s\n", argv[1]);
        return 1;
    }

    unsigned long long lines = 0, words = 0, bytes = 0;
    bool in_word = false;
    unsigned char buf[4096];
    size_t n;
    while ((n = std::fread(buf, 1, sizeof buf, f)) > 0) {
        for (size_t i = 0; i < n; ++i) {
            unsigned char c = buf[i];
            ++bytes;
            if (c == '\n') ++lines;
            bool sep = (c == ' ' || c == '\t' || c == '\n');
            if (sep) {
                in_word = false;
            } else if (!in_word) {
                in_word = true;
                ++words;
            }
        }
    }
    bool failed = std::ferror(f) != 0;
    std::fclose(f);
    if (failed) {
        std::fprintf(stderr, "cannot read %s\n", argv[1]);
        return 1;
    }

    std::printf("%llu %llu %llu\n", lines, words, bytes);
    return 0;
}
