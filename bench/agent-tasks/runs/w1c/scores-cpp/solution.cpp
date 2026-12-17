#include <cstdio>
#include <fstream>
#include <iostream>
#include <string>

int main(int argc, char **argv) {
    if (argc < 2) {
        std::fprintf(stderr, "usage: %s FILE\n", argv[0]);
        return 1;
    }
    std::ifstream in(argv[1]);
    if (!in) {
        std::fprintf(stderr, "cannot open %s\n", argv[1]);
        return 1;
    }

    long long total = 0;
    long long bestScore = -1;
    std::string bestName;
    std::string line;
    while (std::getline(in, line)) {
        if (!line.empty() && line.back() == '\r')
            line.pop_back();
        if (line.empty())
            continue;
        std::size_t comma = line.rfind(',');
        if (comma == std::string::npos)
            continue;
        std::string name = line.substr(0, comma);
        long long score = 0;
        for (std::size_t i = comma + 1; i < line.size(); ++i) {
            char c = line[i];
            if (c >= '0' && c <= '9')
                score = score * 10 + (c - '0');
        }
        total += score;
        if (score > bestScore) {
            bestScore = score;
            bestName = name;
        }
    }

    if (bestScore < 0) {
        std::printf("total 0\nbest none\n");
    } else {
        std::printf("total %lld\nbest %s\n", total, bestName.c_str());
    }
    return 0;
}
