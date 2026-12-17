// ROT13 file filter: ./sol IN OUT writes ROT13(IN) to OUT. Prints nothing.
#include <cstdio>
#include <fstream>
#include <iterator>
#include <string>

static char rot13(char c) {
    if (c >= 'a' && c <= 'z') return static_cast<char>('a' + (c - 'a' + 13) % 26);
    if (c >= 'A' && c <= 'Z') return static_cast<char>('A' + (c - 'A' + 13) % 26);
    return c;
}

int main(int argc, char* argv[]) {
    if (argc != 3) return 1;

    std::ifstream in(argv[1], std::ios::binary);
    if (!in) return 1;
    std::string data((std::istreambuf_iterator<char>(in)), std::istreambuf_iterator<char>());
    in.close();

    for (char& c : data) c = rot13(c);

    std::ofstream out(argv[2], std::ios::binary | std::ios::trunc);
    if (!out) return 1;
    out.write(data.data(), static_cast<std::streamsize>(data.size()));
    out.close();
    if (!out) return 1;

    return 0;
}
