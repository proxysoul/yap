// Parses FILE with lines "name,score" and prints the total score and the best scorer.
#include <cstdio>
#include <fstream>
#include <string>

int main(int argc, char** argv) {
    std::ifstream in(argc > 1 ? argv[1] : "");
    long long total = 0;
    long long bestScore = -1;
    std::string bestName;
    std::string line;

    while (std::getline(in, line)) {
        if (!line.empty() && line.back() == '\r') line.pop_back();
        std::size_t comma = line.find(',');
        if (comma == std::string::npos) continue;

        std::string name = line.substr(0, comma);
        long long score = 0;
        for (std::size_t i = comma + 1; i < line.size(); ++i) {
            char c = line[i];
            if (c >= '0' && c <= '9') score = score * 10 + (c - '0');
        }

        total += score;
        if (score > bestScore) {
            bestScore = score;
            bestName = name;
        }
    }

    std::printf("total %lld\n", total);
    if (bestScore < 0) {
        std::printf("best none\n");
    } else {
        std::printf("best %s\n", bestName.c_str());
    }
    return 0;
}
