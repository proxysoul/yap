#include <cstdio>
#include <fstream>
#include <iostream>
#include <string>

int main(int argc, char **argv) {
    if (argc < 2) {
        std::cerr << "usage: " << argv[0] << " FILE\n";
        return 1;
    }
    std::ifstream in(argv[1]);
    if (!in) {
        std::cerr << "cannot open " << argv[1] << "\n";
        return 1;
    }

    long long total = 0;
    long long best_score = -1;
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
        long long score = std::stoll(line.substr(comma + 1));
        total += score;
        if (score > best_score) {
            best_score = score;
            best_name = name;
        }
    }

    std::printf("total %lld\n", total);
    if (best_score < 0) {
        std::printf("best none\n");
    } else {
        std::printf("best %s\n", best_name.c_str());
    }
    return 0;
}
