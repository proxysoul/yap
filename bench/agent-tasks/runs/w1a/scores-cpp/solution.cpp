#include <cstdio>
#include <fstream>
#include <iostream>
#include <string>

int main(int argc, char** argv) {
    if (argc != 2) {
        std::fprintf(stderr, "usage: %s FILE\n", argv[0]);
        return 1;
    }

    std::ifstream in(argv[1]);
    if (!in) {
        std::fprintf(stderr, "error: cannot open %s\n", argv[1]);
        return 1;
    }

    long long total = 0;
    bool have_best = false;
    long long best_score = 0;
    std::string best_name;

    std::string line;
    while (std::getline(in, line)) {
        if (!line.empty() && line.back() == '\r') {
            line.pop_back();
        }
        std::size_t comma = line.rfind(',');
        if (comma == std::string::npos) {
            continue;
        }
        std::string name = line.substr(0, comma);
        long long score = 0;
        for (std::size_t i = comma + 1; i < line.size(); ++i) {
            char c = line[i];
            if (c >= '0' && c <= '9') {
                score = score * 10 + (c - '0');
            }
        }
        total += score;
        if (!have_best || score > best_score) {
            have_best = true;
            best_score = score;
            best_name = name;
        }
    }

    std::printf("total %lld\n", total);
    if (have_best) {
        std::printf("best %s\n", best_name.c_str());
    } else {
        std::printf("best none\n");
    }
    return 0;
}
