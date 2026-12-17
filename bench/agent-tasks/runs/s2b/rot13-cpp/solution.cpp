#include <fstream>
#include <iterator>
#include <string>

// Usage: PROG IN OUT
// Writes the ROT13 of IN to OUT. Letters move 13 places; other bytes are copied unchanged.
int main(int argc, char** argv) {
    if (argc != 3) {
        return 1;
    }

    std::ifstream in(argv[1], std::ios::binary);
    if (!in) {
        return 1;
    }
    std::string data((std::istreambuf_iterator<char>(in)), std::istreambuf_iterator<char>());

    for (char& c : data) {
        if (c >= 'a' && c <= 'z') {
            c = static_cast<char>('a' + (c - 'a' + 13) % 26);
        } else if (c >= 'A' && c <= 'Z') {
            c = static_cast<char>('A' + (c - 'A' + 13) % 26);
        }
    }

    std::ofstream out(argv[2], std::ios::binary);
    if (!out) {
        return 1;
    }
    out.write(data.data(), static_cast<std::streamsize>(data.size()));
    out.close();
    return out ? 0 : 1;
}
