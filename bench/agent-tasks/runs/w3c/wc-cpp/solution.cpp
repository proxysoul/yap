#include <cstdio>

int main(int argc, char** argv) {
    if (argc < 2) return 1;
    FILE* f = std::fopen(argv[1], "rb");
    if (!f) return 1;

    unsigned long long lines = 0, words = 0, bytes = 0;
    bool inWord = false;
    int c;
    while ((c = std::fgetc(f)) != EOF) {
        ++bytes;
        if (c == '\n') ++lines;
        if (c == ' ' || c == '\t' || c == '\n') {
            inWord = false;
        } else if (!inWord) {
            inWord = true;
            ++words;
        }
    }
    bool bad = std::ferror(f);
    std::fclose(f);
    if (bad) return 1;

    std::printf("%llu %llu %llu\n", lines, words, bytes);
    return 0;
}
