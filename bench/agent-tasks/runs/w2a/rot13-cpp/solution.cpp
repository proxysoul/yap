// ROT13 filter: PROG IN OUT. Letters a-z/A-Z rotate by 13; other bytes copied unchanged.
#include <cstdio>
#include <fstream>
#include <iterator>
#include <string>

int main(int argc, char** argv) {
    if (argc != 3) {
        return 1;
    }

    std::ifstream in(argv[1], std::ios::binary);
    if (!in) {
        return 1;
    }
    std::string data((std::istreambuf_iterator<char>(in)), std::istreambuf_iterator<char>());
    in.close();

    for (char& c : data) {
        if (c >= 'a' && c <= 'z') {
            c = static_cast<char>('a' + (c - 'a' + 13) % 26);
        } else if (c >= 'A' && c <= 'Z') {
            c = static_cast<char>('A' + (c - 'A' + 13) % 26);
        }
    }

    std::ofstream out(argv[2], std::ios::binary | std::ios::trunc);
    if (!out) {
        return 1;
    }
    out.write(data.data(), static_cast<std::streamsize>(data.size()));
    out.close();
    return out.fail() ? 1 : 0;
}
