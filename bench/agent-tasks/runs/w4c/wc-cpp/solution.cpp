#include <cstdio>

int main(int argc, char** argv) {
    if (argc < 2) {
        return 1;
    }
    FILE* f = std::fopen(argv[1], "rb");
    if (!f) {
        return 1;
    }
    unsigned long long lines = 0, words = 0, bytes = 0;
    bool in_word = false;
    char buf[4096];
    size_t n;
    while ((n = std::fread(buf, 1, sizeof buf, f)) > 0) {
        for (size_t i = 0; i < n; ++i) {
            char c = buf[i];
            ++bytes;
            if (c == '\n') {
                ++lines;
            }
            if (c == ' ' || c == '\t' || c == '\n') {
                in_word = false;
            } else if (!in_word) {
                in_word = true;
                ++words;
            }
        }
    }
    if (std::ferror(f)) {
        std::fclose(f);
        return 1;
    }
    std::fclose(f);
    std::printf("%llu %llu %llu\n", lines, words, bytes);
    return 0;
}
