#include <cstdio>
#include <cstdint>
#include <fstream>
#include <iterator>
#include <string>

struct Stats {
  uint32_t count = 0, lo = UINT32_MAX, hi = 0, sum = 0;
  void add(uint32_t n) {
    count++;
    sum += n;
    if (n < lo) lo = n;
    if (n > hi) hi = n;
  }
};

int main(int argc, char** argv) {
  if (argc < 2) { std::puts("usage: stats FILE"); return 1; }
  std::ifstream in(argv[1], std::ios::binary);
  if (!in) { std::puts("usage: stats FILE"); return 1; }
  std::string buf((std::istreambuf_iterator<char>(in)), std::istreambuf_iterator<char>());
  Stats s;
  uint32_t n = 0;
  bool have = false;
  for (char ch : buf) {
    if (ch == '\n') {
      if (have) { s.add(n); n = 0; have = false; }
      continue;
    }
    if (ch < '0' || ch > '9') continue;
    n = n * 10 + (ch - '0');
    have = true;
  }
  if (have) s.add(n);
  if (s.count == 0) s.lo = 0;
  std::printf("count %u\nmin %u\nmax %u\nsum %u\n", s.count, s.lo, s.hi, s.sum);
  return 0;
}
