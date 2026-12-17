#include <array>
#include <cstdint>
#include <string>

#include <fcntl.h>
#include <poll.h>
#include <termios.h>
#include <unistd.h>

namespace {

constexpr int Width = 24;
constexpr int Height = 16;
constexpr int Cells = Width * Height;
constexpr int Ring = 512;
const std::string Border = "+" + std::string(Width * 2, '-') + "+\n";

std::uint32_t rng = 0;
termios saved{};

std::uint32_t roll(std::uint32_t range) {
    rng = rng * 1664525u + 1013904223u;
    return (rng >> 8) % range;
}

void out(const std::string& text) { write(1, text.data(), text.size()); }

int finish(const std::string& text) {
    out(text);
    tcsetattr(0, TCSANOW, &saved);
    return 0;
}

}

int main() {
#ifndef FIXED_SEED
    int fd = open("/dev/urandom", O_RDONLY);
    if (fd >= 0) {
        read(fd, &rng, sizeof rng);
        close(fd);
    }
#endif
    tcgetattr(0, &saved);
    termios raw = saved;
    raw.c_lflag &= ~(ECHO | ICANON | ISIG);
    raw.c_cc[VMIN] = 0;
    raw.c_cc[VTIME] = 0;
    tcsetattr(0, TCSANOW, &raw);
    out("\x1b[2J\x1b[?25l\n");

    std::array<std::uint32_t, Ring> body{};
    std::array<std::uint8_t, Cells> grid{};
    for (std::uint32_t i = 0; i < 3; ++i) {
        body[i] = 8 * Width + 10 + i;
        grid[body[i]] = 1;
    }
    std::uint32_t head = 2, tail = 0, len = 3, score = 0;
    std::uint32_t x = 12, y = 8, dir = 1, next = 1;
    std::string screen;
    screen.reserve(8192);
    bool place = true;

    for (;;) {
        if (place) {
            std::uint32_t food;
            do food = roll(Cells); while (grid[food] != 0);
            grid[food] = 2;
            place = false;
        }
        std::uint32_t headCell = body[head];
        screen = "\x1b[H\x1b[1msnake\x1b[0m  score " + std::to_string(score) + "  wasd or arrows, q quits\x1b[K\n" + Border;
        for (std::uint32_t cell = 0; cell < Cells; ++cell) {
            if (cell % Width == 0) screen += '|';
            if (cell == headCell) screen += "\x1b[1;92m[]\x1b[0m";
            else if (grid[cell] == 1) screen += "\x1b[32m[]\x1b[0m";
            else if (grid[cell] == 2) screen += "\x1b[91m<>\x1b[0m";
            else screen += "  ";
            if (cell % Width == Width - 1) screen += "|\n";
        }
        screen += Border;
        out(screen);

        poll(nullptr, 0, 120);
        char keys[16];
        ssize_t got = read(0, keys, sizeof keys);
        for (ssize_t i = 0; i < got; ++i) {
            switch (keys[i]) {
            case 'q': case 3: return finish("\x1b[20;1H\x1b[?25hlater\n");
            case 'w': case 'A': if (dir != 2) next = 0; break;
            case 'd': case 'C': if (dir != 3) next = 1; break;
            case 's': case 'B': if (dir != 0) next = 2; break;
            case 'a': case 'D': if (dir != 1) next = 3; break;
            }
        }
        dir = next;
        if (dir == 0) --y;
        else if (dir == 1) ++x;
        else if (dir == 2) ++y;
        else --x;
        if (x >= Width || y >= Height) break;
        std::uint32_t cell = y * Width + x;
        if (grid[cell] == 2) {
            ++score;
            ++len;
            head = (head + 1) % Ring;
            body[head] = cell;
            grid[cell] = 1;
            if (len == Cells) break;
            place = true;
            continue;
        }
        grid[body[tail]] = 0;
        tail = (tail + 1) % Ring;
        if (grid[cell] == 1) break;
        head = (head + 1) % Ring;
        body[head] = cell;
        grid[cell] = 1;
    }
    return finish("\x1b[20;1H\x1b[?25hgame over, score " + std::to_string(score) + "\n");
}
