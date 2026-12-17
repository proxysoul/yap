#include <fstream>
#include <iostream>
#include <string>

int main(int argc, char** argv) {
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
    long long best = -1;
    std::string bestName;
    std::string line;

    while (std::getline(in, line)) {
        if (!line.empty() && line.back() == '\r') line.pop_back();
        std::size_t comma = line.find(',');
        if (comma == std::string::npos) continue;

        std::string name = line.substr(0, comma);
        std::string num = line.substr(comma + 1);
        if (num.empty()) continue;

        long long score = 0;
        bool ok = true;
        for (char ch : num) {
            if (ch < '0' || ch > '9') { ok = false; break; }
            score = score * 10 + (ch - '0');
        }
        if (!ok) continue;

        total += score;
        if (score > best) {
            best = score;
            bestName = name;
        }
    }

    std::cout << "total " << total << "\n";
    if (best < 0) {
        std::cout << "best none\n";
    } else {
        std::cout << "best " << bestName << "\n";
    }
    return 0;
}
