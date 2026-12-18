#pragma once
#include <cstdint>
#include <cstdio>
#include <cstdlib>

using u32 = uint32_t;
constexpr u32 N = 262144;
constexpr u32 CELLS = 4096;

static inline u32 hash(u32 i) { return i * 2654435761u; }

static inline void spawn_at(u32 id, u32 side, u32 h, u32& x, u32& y, u32& vx, u32& vy, u32& hp) {
    x = side == 0 ? 16384 + (h >> 8) % 8192 : 40960 + (h >> 8) % 8192;
    y = 4096 + (h >> 4) % 57344;
    vx = 1024;
    vy = 1024;
    hp = 100;
    (void)id;
}

static inline void fight_one(u32 side, u32 x, u32 y, u32& hp, const u32* a, const u32* b) {
    u32 k = (y >> 10) * 64 + (x >> 10);
    u32 foe = side == 0 ? b[k] : a[k];
    u32 own = side == 0 ? a[k] : b[k];
    if (foe > own) {
        u32 d = (foe - own) / 2 + 1;
        hp = d >= hp ? 0 : hp - d;
    }
}

static inline void steer_one(u32 id, u32 side, u32 x, u32 y, u32& vx, u32& vy) {
    u32 tx = side == 0 ? 61440 : 4096;
    u32 ty = 8192 + (hash(id) >> 16) % 49152;
    vx = tx > x ? vx + 12 : vx - 12;
    vy = ty > y ? vy + 8 : vy - 8;
    if (vx > 1280) vx = 1280;
    if (vx < 768) vx = 768;
    if (vy > 1280) vy = 1280;
    if (vy < 768) vy = 768;
}

static inline void move_one(u32& x, u32& y, u32 vx, u32 vy) {
    u32 nx = x + vx;
    if (nx < 1024) nx = 1024;
    if (nx > 66559) nx = 66559;
    x = nx - 1024;
    u32 ny = y + vy;
    if (ny < 1024) ny = 1024;
    if (ny > 66559) ny = 66559;
    y = ny - 1024;
}
