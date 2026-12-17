#include <cstdio>
#include <fstream>
#include <string>

int main(int argc, char** argv) {
    long long total = 0;
    std::string best = "none";
    long long bestScore = -1;

    if (argc >= 2) {
        std::ifstream in(argv[1]);
        std::string line;
        while (std::getline(in, line)) {
            while (!line.empty() && (line.back() == '\r' || line.back() == '\n'))
                line.pop_back();
            if (line.empty())
                continue;
            std::size_t comma = line.find(',');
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
                best = name;
            }
        }
    }

    std::printf("total %lld\n", total);
    std::printf("best %s\n", best.c_str());
    return 0;
}
