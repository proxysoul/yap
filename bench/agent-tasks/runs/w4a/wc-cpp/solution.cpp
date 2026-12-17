// Usage: ./sol FILE
// Prints "<lines> <words> <bytes>" for FILE.
// lines = number of '\n' bytes; words = maximal runs of bytes that are not
// space, tab or newline; bytes = file size. Exit 0 on success, 1 if FILE
// is missing or cannot be read.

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
            unsigned char c = static_cast<unsigned char>(buf[i]);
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
        return 1;
    }

    std::printf("%llu %llu %llu\n", lines, words, bytes);
    return 0;
}
