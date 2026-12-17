#include <stdint.h>
#include <stdio.h>
#include <cmath>
#include <sys/wait.h>
#include <unistd.h>

typedef uint32_t u32;

static u32 px[8], py[8], ox[8], oy[8], sx[2], sy[2], svx[2], svy[2];
static const u32 offx[2] = {48, (u32)-48}, offy[2] = {(u32)-480, (u32)-200};
static u32 ax, ay, avy, land, maxerr, pen, maxv, settle, over, sum, asleep;

static u32 asr8(u32 v) { return (u32)((int32_t)v >> 8); }
static u32 sabs(u32 v) { return v >= 0x80000000u ? 0u - v : v; }
static u32 sdiv(u32 v, u32 d) { return (u32)((int32_t)v / (int32_t)d); }

static u32 isqrt(u32 q) {
#ifdef HARDWARE_ROOT
    return static_cast<u32>(std::sqrt(static_cast<double>(q)));
#endif
    u32 r = 0, b = 0x40000000u;
    while (b > q) b >>= 2;
    while (b) {
        if (q >= r + b) { q -= r + b; r = (r >> 1) + b; }
        else r >>= 1;
        b >>= 2;
    }
    return r;
}

static u32 mag(u32 dx, u32 dy) { return isqrt(dx * dx + dy * dy); }

static void init(void) {
    ax = ay = avy = land = maxerr = pen = maxv = over = sum = asleep = 0;
    settle = 240;
    for (int i = 0; i < 8; i++) {
        py[i] = oy[i] = 0u - 640 + i * 96;
        px[i] = ox[i] = 0u - 176;
    }
    for (int i = 0; i < 2; i++) { sx[i] = offx[i]; sy[i] = offy[i]; svx[i] = svy[i] = 0; }
}

static void anchor(u32 f) {
    if (f < 240) { if (f >= 120) ax -= 48; else ax += 48; }
    if (f == 180) avy -= 160;
    ay += avy;
    if (ay >= 0x80000000u) { avy += 8; return; }
    if (avy) { ay = 0; avy = 0; land = f; }
}

static void braid(void) {
    if (asleep) return;
    px[0] = ax - 176;
    py[0] = ay - 640;
    for (int i = 1; i < 8; i++) {
        u32 q = px[i]; u32 o = ox[i]; ox[i] = q; px[i] = q + asr8((q - o) * 248);
        q = py[i]; o = oy[i]; oy[i] = q; py[i] = q + asr8((q - o) * 248) + 3;
    }
    int first = 1;
    for (int j = 0; j < 4 && first < 8; j++)
        for (int i = first; i < 8; i++) {
            u32 cx = ax, cy = ay - 320, dx = px[i] - cx, dy = py[i] - cy;
            u32 sq = dx * dx + dy * dy, vx = px[i], vy = py[i];
            int moved = 0;
            if (sq < 160 * 160 && sq) { moved = 1; u32 r = isqrt(sq); vx = sdiv(dx * 160, r) + cx; vy = sdiv(dy * 160, r) + cy; }
            u32 bx = px[i - 1], by = py[i - 1];
            dx = vx - bx; dy = vy - by;
            sq = dx * dx + dy * dy;
            if (sq - 96 * 96 >= 193 && sq) { u32 r = isqrt(sq); px[i] = sdiv(dx * 96, r) + bx; py[i] = sdiv(dy * 96, r) + by; }
            else if (moved) { px[i] = vx; py[i] = vy; }
            else if (first == i) first++;
        }
}

static void soft(void) {
    for (int i = 0; i < 2; i++) {
        u32 tx = offx[i] + ax, ty = offy[i] + ay;
        u32 v = asr8((tx - sx[i]) * 40) - asr8(svx[i] * 30) + svx[i];
        svx[i] = v; sx[i] += v;
        v = asr8((ty - sy[i]) * 40) - asr8(svy[i] * 30) + svy[i];
        svy[i] = v; sy[i] += v;
    }
}

static void measure(u32 f, int trace) {
    if (f >= 240) asleep = 1;
    u32 mt = 0;
    for (int i = 0; i < 8; i++) {
        sum = sum * 31 + px[i];
        sum = sum * 31 + py[i];
        u32 t = sabs(px[i] - ox[i]) + sabs(py[i] - oy[i]);
        if (t > mt) mt = t;
    }
    if (mt) asleep = 0;
    if (mt > maxv) maxv = mt;
    for (int i = 1; i < 8; i++) {
        u32 e = sabs(mag(px[i] - px[i - 1], py[i] - py[i - 1]) - 96);
        if (e > maxerr) maxerr = e;
#ifdef SQUARED_LIMITS
        u32 dx = px[i] - ax, dy = py[i] - (ay - 320);
        if (dx * dx + dy * dy < 158 * 158) pen++;
#else
        if (mag(px[i] - ax, py[i] - (ay - 320)) < 158) pen++;
#endif
    }
    for (int i = 0; i < 2; i++) {
        sum = sum * 31 + sx[i];
        sum = sum * 31 + sy[i];
        u32 t = sabs(svx[i]) + sabs(svy[i]);
        if (t > mt) mt = t;
        if (land) {
            t = sabs(sx[i] - (offx[i] + ax)) + sabs(sy[i] - (offy[i] + ay));
            if (t > over) over = t;
        }
    }
    if (f >= 240 && mt > 16) settle = f;
    if (trace) {
        printf("%u,%u,%u", f, ax + 1000000, ay + 1000000);
        for (int i = 0; i < 8; i++) printf(",%u,%u", px[i] + 1000000, py[i] + 1000000);
        for (int i = 0; i < 2; i++) printf(",%u,%u", sx[i] + 1000000, sy[i] + 1000000);
        printf("\n");
    }
}

int main(int argc, char **argv) {
    int trace = argc > 1 && argv[1][0] == 't';
    int reps = argc > 1 && !trace ? 2000 : 1;
    int crew = argc > 1 && argv[1][0] == 'p' ? 5 : 1;
    int id = 0;
    for (int k = 1; k < crew; k++) {
        pid_t child = fork();
        if (child < 0) return 70;
        if (!child) { id = k; break; }
    }
    for (int rep = id; rep < reps; rep += crew) {
        init();
        for (u32 f = 0; f < 600; f++) { anchor(f); braid(); soft(); measure(f, trace); }
    }
    if (id) _exit(0);
    for (int k = 1; k < crew; k++) {
        int status = 0;
        if (wait(&status) < 0 || status != 0) return 70;
    }
    if (trace) return 0;
    printf("segment_error=%u penetrations=%u peak_speed=%u settle_frames=%u soft_overshoot=%u landed=%u checksum=%u\n",
           maxerr, pen, maxv, settle - 240, over, land, sum);
    return 0;
}
