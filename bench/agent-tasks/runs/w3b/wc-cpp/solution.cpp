#include <cstdio>
#include <cstddef>

int main(int argc, char** argv) {
    if (argc < 2) {
        return 1;
    }
    FILE* f = std::fopen(argv[1], "rb");
    if (!f) {
        return 1;
    }

    unsigned long long lines = 0, words = 0, bytes = 0;
    bool inWord = false;
    unsigned char buf[65536];
    std::size_t n;
    while ((n = std::fread(buf, 1, sizeof buf, f)) > 0) {
        for (std::size_t i = 0; i < n; ++i) {
            unsigned char c = buf[i];
            if (c == '\n') {
                ++lines;
            }
            bool sep = (c == ' ' || c == '\t' || c == '\n');
            if (sep) {
                inWord = false;
            } else if (!inWord) {
                inWord = true;
                ++words;
            }
        }
        bytes += n;
    }
    bool bad = std::ferror(f) != 0;
    std::fclose(f);
    if (bad) {
        return 1;
    }

    std::printf("%llu %llu %llu\n", lines, words, bytes);
    return 0;
}
