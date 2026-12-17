#include <cstdio>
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
    long long best = -1;
    std::string best_name;
    std::string line;

    while (std::getline(in, line)) {
        if (!line.empty() && line.back() == '\r') line.pop_back();
        if (line.empty()) continue;
        std::size_t comma = line.rfind(',');
        if (comma == std::string::npos || comma + 1 >= line.size()) continue;
        std::string name = line.substr(0, comma);
        long long score = std::stoll(line.substr(comma + 1));
        total += score;
        if (score > best) {
            best = score;
            best_name = name;
        }
    }

    if (best < 0) {
        std::printf("total 0\nbest none\n");
    } else {
        std::printf("total %lld\nbest %s\n", total, best_name.c_str());
    }
    return 0;
}
