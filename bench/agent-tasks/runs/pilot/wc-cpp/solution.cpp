#include <cstdio>
#include <cstddef>

static bool is_sep(unsigned char c) {
    return c == ' ' || c == '\t' || c == '\n';
}

int main(int argc, char** argv) {
    if (argc != 2) {
        std::fprintf(stderr, "usage: %s FILE\n", argc > 0 ? argv[0] : "sol");
        return 1;
    }

    std::FILE* f = std::fopen(argv[1], "rb");
    if (!f) {
        std::fprintf(stderr, "error: cannot open %s\n", argv[1]);
        return 1;
    }

    std::size_t lines = 0, words = 0, bytes = 0;
    bool in_word = false;
    unsigned char buf[4096];
    std::size_t n;
    while ((n = std::fread(buf, 1, sizeof buf, f)) > 0) {
        for (std::size_t i = 0; i < n; ++i) {
            unsigned char c = buf[i];
            if (c == '\n') ++lines;
            if (is_sep(c)) {
                in_word = false;
            } else {
                if (!in_word) ++words;
                in_word = true;
            }
        }
        bytes += n;
    }

    if (std::ferror(f)) {
        std::fprintf(stderr, "error: cannot read %s\n", argv[1]);
        std::fclose(f);
        return 1;
    }
    std::fclose(f);

    std::printf("%zu %zu %zu\n", lines, words, bytes);
    return 0;
}
