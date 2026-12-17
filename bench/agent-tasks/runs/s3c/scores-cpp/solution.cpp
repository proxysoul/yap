#include <fstream>
#include <iostream>
#include <string>

int main(int argc, char *argv[]) {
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
    long long bestScore = -1;
    std::string bestName;

    std::string line;
    while (std::getline(in, line)) {
        if (!line.empty() && line.back() == '\r') {
            line.pop_back();
        }
        if (line.empty()) {
            continue;
        }

        std::size_t comma = line.find(',');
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
        if (score > bestScore) {
            bestScore = score;
            bestName = name;
        }
    }

    std::cout << "total " << total << "\n";
    if (bestScore < 0) {
        std::cout << "best none\n";
    } else {
        std::cout << "best " << bestName << "\n";
    }
    return 0;
}
