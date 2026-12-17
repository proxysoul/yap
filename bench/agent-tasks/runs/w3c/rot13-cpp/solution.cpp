#include <fstream>
#include <iterator>
#include <string>

int main(int argc, char** argv) {
    if (argc != 3) return 0;

    std::ifstream in(argv[1], std::ios::binary);
    if (!in) return 0;
    std::string data((std::istreambuf_iterator<char>(in)), std::istreambuf_iterator<char>());
    in.close();

    for (char& ch : data) {
        unsigned char c = static_cast<unsigned char>(ch);
        if (c >= 'a' && c <= 'z') {
            ch = static_cast<char>('a' + (c - 'a' + 13) % 26);
        } else if (c >= 'A' && c <= 'Z') {
            ch = static_cast<char>('A' + (c - 'A' + 13) % 26);
        }
    }

    std::ofstream out(argv[2], std::ios::binary | std::ios::trunc);
    if (!out) return 0;
    out.write(data.data(), static_cast<std::streamsize>(data.size()));
    return 0;
}
