// ROT13 file transformer: PROG IN OUT
// Letters a-z and A-Z are rotated by 13; all other bytes are copied unchanged.
#include <cstdio>
#include <vector>

static unsigned char rot13(unsigned char c) {
    if (c >= 'a' && c <= 'z') return static_cast<unsigned char>('a' + (c - 'a' + 13) % 26);
    if (c >= 'A' && c <= 'Z') return static_cast<unsigned char>('A' + (c - 'A' + 13) % 26);
    return c;
}

int main(int argc, char** argv) {
    if (argc != 3) return 1;

    FILE* in = std::fopen(argv[1], "rb");
    if (!in) return 1;

    std::vector<unsigned char> buf;
    unsigned char chunk[4096];
    size_t n;
    while ((n = std::fread(chunk, 1, sizeof chunk, in)) > 0) {
        buf.insert(buf.end(), chunk, chunk + n);
    }
    bool readErr = std::ferror(in) != 0;
    std::fclose(in);
    if (readErr) return 1;

    for (auto& c : buf) c = rot13(c);

    FILE* out = std::fopen(argv[2], "wb");
    if (!out) return 1;
    if (!buf.empty() && std::fwrite(buf.data(), 1, buf.size(), out) != buf.size()) {
        std::fclose(out);
        return 1;
    }
    if (std::fclose(out) != 0) return 1;

    return 0;
}
