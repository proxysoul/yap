#include <cstdio>

// Prints "LINES WORDS BYTES" for the file given as argv[1].
// Lines: number of '\n' bytes. Words: maximal runs of bytes that are not
// ' ', '\t' or '\n'. Bytes: total file size. Exit 1 if the file cannot be read.
int main(int argc, char** argv) {
    if (argc != 2) {
        return 1;
    }

    std::FILE* f = std::fopen(argv[1], "rb");
    if (!f) {
        return 1;
    }

    unsigned long long lines = 0, words = 0, bytes = 0;
    bool inWord = false;
    char buf[65536];

    std::size_t n;
    while ((n = std::fread(buf, 1, sizeof buf, f)) > 0) {
        for (std::size_t i = 0; i < n; ++i) {
            char c = buf[i];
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

    bool failed = std::ferror(f) != 0;
    std::fclose(f);
    if (failed) {
        return 1;
    }

    std::printf("%llu %llu %llu\n", lines, words, bytes);
    return 0;
}
