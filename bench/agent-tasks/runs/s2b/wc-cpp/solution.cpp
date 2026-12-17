#include <cstdio>

// Prints "LINES WORDS BYTES" for the file given as argv[1].
// Lines = newline bytes; words = maximal runs of bytes that are not
// space, tab or newline; bytes = file size. Exit 0 on success, 1 on error.
int main(int argc, char** argv) {
    if (argc != 2) {
        std::fprintf(stderr, "usage: %s FILE\n", argc > 0 ? argv[0] : "prog");
        return 1;
    }

    FILE* f = std::fopen(argv[1], "rb");
    if (!f) {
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

    bool failed = std::ferror(f) != 0;
    std::fclose(f);
    if (failed) {
        return 1;
    }

    std::printf("%llu %llu %llu\n", lines, words, bytes);
    return 0;
}
