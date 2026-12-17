#include <cstdio>
#include <string>

static char rot13(char c) {
    if (c >= 'a' && c <= 'z') return static_cast<char>('a' + (c - 'a' + 13) % 26);
    if (c >= 'A' && c <= 'Z') return static_cast<char>('A' + (c - 'A' + 13) % 26);
    return c;
}

int main(int argc, char** argv) {
    if (argc != 3) return 1;

    FILE* in = std::fopen(argv[1], "rb");
    if (!in) return 1;

    std::string data;
    char buf[4096];
    size_t n;
    while ((n = std::fread(buf, 1, sizeof buf, in)) > 0) data.append(buf, n);
    std::fclose(in);

    for (char& c : data) c = rot13(c);

    FILE* out = std::fopen(argv[2], "wb");
    if (!out) return 1;
    std::fwrite(data.data(), 1, data.size(), out);
    std::fclose(out);
    return 0;
}
