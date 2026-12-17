#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <string>

int main(int argc, char** argv) {
    if (argc < 2) {
        std::fprintf(stderr, "usage: PROG FILE\n");
        return 1;
    }
    std::ifstream in(argv[1]);
    if (!in) {
        std::fprintf(stderr, "cannot open %s\n", argv[1]);
        return 1;
    }

    long long total = 0;
    long long bestScore = 0;
    std::string bestName;
    bool found = false;
    std::string line;

    while (std::getline(in, line)) {
        if (!line.empty() && line.back() == '\r') line.pop_back();
        std::size_t comma = line.rfind(',');
        if (comma == std::string::npos) continue;

        std::string name = line.substr(0, comma);
        long long score = std::strtoll(line.c_str() + comma + 1, nullptr, 10);

        total += score;
        if (!found || score > bestScore) {
            found = true;
            bestScore = score;
            bestName = name;
        }
    }

    std::printf("total %lld\n", total);
    if (found) {
        std::printf("best %s\n", bestName.c_str());
    } else {
        std::printf("best none\n");
    }
    return 0;
}
