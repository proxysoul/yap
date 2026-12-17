// Parses FILE with lines "name,score" and prints the total and the best scorer.
#include <cstdio>
#include <fstream>
#include <string>

int main(int argc, char** argv) {
    long long total = 0;
    long long best = -1;
    std::string bestName;
    bool haveBest = false;

    if (argc >= 2) {
        std::ifstream in(argv[1]);
        std::string line;
        while (std::getline(in, line)) {
            if (!line.empty() && line.back() == '\r') line.pop_back();
            std::size_t comma = line.rfind(',');
            if (comma == std::string::npos) continue;
            std::string name = line.substr(0, comma);
            std::string digits = line.substr(comma + 1);
            if (name.empty() || digits.empty()) continue;

            long long score = 0;
            bool ok = true;
            for (char c : digits) {
                if (c < '0' || c > '9') { ok = false; break; }
                score = score * 10 + (c - '0');
            }
            if (!ok) continue;

            total += score;
            if (!haveBest || score > best) {
                best = score;
                bestName = name;
                haveBest = true;
            }
        }
    }

    std::printf("total %lld\n", total);
    if (haveBest) std::printf("best %s\n", bestName.c_str());
    else std::printf("best none\n");
    return 0;
}
