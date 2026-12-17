#include <fstream>
#include <iterator>
#include <string>

// Usage: sol IN OUT — writes ROT13(IN) to OUT. Prints nothing.
int main(int argc, char** argv) {
    if (argc < 3) return 0;

    std::ifstream in(argv[1], std::ios::binary);
    std::string data;
    if (in) {
        data.assign(std::istreambuf_iterator<char>(in), std::istreambuf_iterator<char>());
    }

    for (char& c : data) {
        if (c >= 'a' && c <= 'z') {
            c = static_cast<char>('a' + (c - 'a' + 13) % 26);
        } else if (c >= 'A' && c <= 'Z') {
            c = static_cast<char>('A' + (c - 'A' + 13) % 26);
        }
    }

    std::ofstream out(argv[2], std::ios::binary);
    if (out) {
        out.write(data.data(), static_cast<std::streamsize>(data.size()));
    }
    return 0;
}
