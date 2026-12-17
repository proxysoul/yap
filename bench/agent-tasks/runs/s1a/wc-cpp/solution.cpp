#include <cstdio>

// Prints "LINES WORDS BYTES" for FILE, like wc.
// Lines = count of '\n' bytes. Words = maximal runs of bytes that are not
// ' ', '\t' or '\n'. Bytes = total byte count.
// Exit 0 on success; exit 1 if FILE is missing or cannot be read.
int main(int argc, char **argv) {
    if (argc != 2) {
        return 1;
    }

    FILE *f = std::fopen(argv[1], "rb");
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
        return 1;
    }

    std::printf("%llu %llu %llu\n", lines, words, bytes);
    return 0;
}
