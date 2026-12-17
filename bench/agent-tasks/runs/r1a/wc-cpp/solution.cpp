#include <cstdio>
#include <cstddef>
#include <vector>

int main(int argc, char **argv) {
    if (argc != 2) {
        std::fprintf(stderr, "usage: %s FILE\n", argv[0]);
        return 1;
    }
    FILE *f = std::fopen(argv[1], "rb");
    if (!f) {
        std::fprintf(stderr, "cannot open %s\n", argv[1]);
        return 1;
    }
    std::vector<unsigned char> buf;
    unsigned char chunk[4096];
    size_t n;
    while ((n = std::fread(chunk, 1, sizeof chunk, f)) > 0)
        buf.insert(buf.end(), chunk, chunk + n);
    bool err = std::ferror(f) != 0;
    std::fclose(f);
    if (err) {
        std::fprintf(stderr, "cannot read %s\n", argv[1]);
        return 1;
    }

    size_t lines = 0, words = 0, bytes = buf.size();
    bool inWord = false;
    for (unsigned char c : buf) {
        if (c == '\n')
            ++lines;
        bool sep = (c == ' ' || c == '\t' || c == '\n');
        if (sep) {
            inWord = false;
        } else {
            if (!inWord)
                ++words;
            inWord = true;
        }
    }
    std::printf("%zu %zu %zu\n", lines, words, bytes);
    return 0;
}
