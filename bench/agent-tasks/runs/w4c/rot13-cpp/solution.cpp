// ROT13 of file IN written to file OUT. Usage: sol IN OUT
#include <fstream>
#include <iterator>
#include <string>

namespace {

char rot13(char c) {
    if (c >= 'a' && c <= 'z') return static_cast<char>('a' + (c - 'a' + 13) % 26);
    if (c >= 'A' && c <= 'Z') return static_cast<char>('A' + (c - 'A' + 13) % 26);
    return c;
}

}  // namespace

int main(int argc, char** argv) {
    if (argc != 3) return 1;

    std::ifstream in(argv[1], std::ios::binary);
    if (!in) return 1;
    std::string data((std::istreambuf_iterator<char>(in)), std::istreambuf_iterator<char>());
    if (in.bad()) return 1;

    for (char& c : data) c = rot13(c);

    std::ofstream out(argv[2], std::ios::binary | std::ios::trunc);
    if (!out) return 1;
    out.write(data.data(), static_cast<std::streamsize>(data.size()));
    out.close();
    if (!out) return 1;

    return 0;
}
