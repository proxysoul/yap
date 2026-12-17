#include <cstdio>

int main(int argc, char** argv) {
    if (argc != 2) {
        fprintf(stderr, "usage: %s FILE\n", argv[0]);
        return 1;
    }
    FILE* f = fopen(argv[1], "rb");
    if (!f) {
        return 1;
    }
    unsigned long long lines = 0, words = 0, bytes = 0;
    bool inWord = false;
    char buf[4096];
    size_t n;
    while ((n = fread(buf, 1, sizeof buf, f)) > 0) {
        for (size_t i = 0; i < n; i++) {
            unsigned char c = static_cast<unsigned char>(buf[i]);
            if (c == '\n') lines++;
            bool sep = (c == ' ' || c == '\t' || c == '\n');
            if (sep) {
                inWord = false;
            } else if (!inWord) {
                words++;
                inWord = true;
            }
        }
        bytes += n;
    }
    if (ferror(f)) {
        fclose(f);
        return 1;
    }
    fclose(f);
    printf("%llu %llu %llu\n", lines, words, bytes);
    return 0;
}
