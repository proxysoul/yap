#include <charconv>
#include <cstdio>
#include <fstream>
#include <string>

int main(int argc, char **argv) {
    if (argc < 2) {
        std::fprintf(stderr, "usage: %s FILE\n", argv[0]);
        return 1;
    }
    std::ifstream in(argv[1]);
    long long total = 0;
    long long best = -1;
    std::string bestName;
    std::string line;
    while (std::getline(in, line)) {
        if (!line.empty() && line.back() == '\r')
            line.pop_back();
        auto comma = line.find(',');
        if (comma == std::string::npos)
            continue;
        std::string name = line.substr(0, comma);
        const char *first = line.data() + comma + 1;
        const char *last = line.data() + line.size();
        long long score = 0;
        auto [ptr, ec] = std::from_chars(first, last, score);
        if (ec != std::errc()) {
            continue;
        }
        total += score;
        if (score > best) {
            best = score;
            bestName = name;
        }
    }
    std::printf("total %lld\n", total);
    if (best < 0)
        std::printf("best none\n");
    else
        std::printf("best %s\n", bestName.c_str());
    return 0;
}
