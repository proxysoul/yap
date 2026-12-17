#include <cstdio>

// Prints "lines words bytes" for the file named in argv[1].
// Lines = number of '\n' bytes; words = maximal runs of bytes that are
// not ' ', '\t' or '\n'; bytes = total size. Exit 1 if unreadable.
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
    unsigned char buf[4096];
    size_t n;
    while ((n = std::fread(buf, 1, sizeof buf, f)) > 0) {
        for (size_t i = 0; i < n; ++i) {
            unsigned char c = buf[i];
            ++bytes;
            if (c == '\n') {
                ++lines;
            }
            if (c == ' ' || c == '\t' || c == '\n') {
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
        return 1;
    }

    std::printf("%llu %llu %llu\n", lines, words, bytes);
    return 0;
}
