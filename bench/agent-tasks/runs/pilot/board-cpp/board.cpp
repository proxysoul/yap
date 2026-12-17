#include <cstdio>
#include <cstring>

static const int kLines[8][3] = {
  {0, 1, 2}, {3, 4, 5}, {6, 7, 8},
  {0, 3, 6}, {1, 4, 7}, {2, 5, 8},
  {0, 4, 8}, {2, 4, 6},
};

int main(int argc, char** argv) {
  if (argc < 2 || std::strlen(argv[1]) != 9) {
    std::puts("invalid");
    return 0;
  }
  char b[10] = {0};
  std::memcpy(b, argv[1], 9);
  for (int i = 0; i < 9; ++i) {
    if (b[i] != 'X' && b[i] != 'O' && b[i] != '.') {
      std::puts("invalid");
      return 0;
    }
  }
  for (const auto& l : kLines) {
    char p = b[l[0]];
    if (p == '.') continue;
    if (p != b[l[1]] || p != b[l[2]]) continue;
    std::puts(p == 'X' ? "X wins" : "O wins");
    return 0;
  }
  bool empty = false;
  for (int i = 0; i < 9; ++i) {
    if (b[i] == '.') empty = true;
  }
  std::puts(empty ? "none" : "draw");
  return 0;
}
