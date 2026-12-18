#include <atomic>
#include <thread>
#include <vector>
#include "common.hpp"

static inline void relax() {
#if defined(__x86_64__)
    __builtin_ia32_pause();
#elif defined(__aarch64__)
    __asm__ volatile("yield");
#endif
}

static u32 X[N], Y[N], VX[N], VY[N], HP[N], SIDE[N], A[CELLS], B[CELLS];
static u32 now_tick;

struct Pool {
    unsigned n;
    std::vector<std::thread> threads;
    std::atomic<unsigned> gen{0}, done{0};
    std::atomic<bool> quit{false};
    void (*job)(u32, u32) = nullptr;
    explicit Pool(unsigned count) : n(count) {
        for (unsigned w = 1; w < n; w++)
            threads.emplace_back([this, w] {
                unsigned seen = 0;
                for (;;) {
                    unsigned g;
                    while ((g = gen.load(std::memory_order_acquire)) == seen)
                        if (quit.load(std::memory_order_relaxed)) return;
                        else relax();
                    seen = g;
                    slice(w);
                    done.fetch_add(1, std::memory_order_acq_rel);
                }
            });
    }
    void slice(unsigned w) { job(N * w / n, N * (w + 1) / n); }
    void run(void (*f)(u32, u32)) {
        job = f;
        done.store(0, std::memory_order_relaxed);
        gen.fetch_add(1, std::memory_order_acq_rel);
        slice(0);
        while (done.load(std::memory_order_acquire) != n - 1) relax();
    }
    ~Pool() {
        quit = true;
        for (auto& t : threads) t.join();
    }
};

static void spawn(u32 lo, u32 hi) {
    for (u32 id = lo; id < hi; id++) {
        SIDE[id] = id & 1;
        spawn_at(id, SIDE[id], hash(id), X[id], Y[id], VX[id], VY[id], HP[id]);
    }
}
static void fight(u32 lo, u32 hi) {
    for (u32 id = lo; id < hi; id++)
        if (HP[id] > 0) fight_one(SIDE[id], X[id], Y[id], HP[id], A, B);
}
static void steer(u32 lo, u32 hi) {
    for (u32 id = lo; id < hi; id++)
        if (HP[id] > 0) steer_one(id, SIDE[id], X[id], Y[id], VX[id], VY[id]);
}
static void move(u32 lo, u32 hi) {
    for (u32 id = lo; id < hi; id++)
        if (HP[id] > 0) move_one(X[id], Y[id], VX[id], VY[id]);
}
static void respawn(u32 lo, u32 hi) {
    for (u32 id = lo; id < hi; id++)
        if (HP[id] == 0) spawn_at(id, SIDE[id], hash(id + now_tick * 40503), X[id], Y[id], VX[id], VY[id], HP[id]);
}

int main(int argc, char** argv) {
    unsigned cores = argc > 1 ? (unsigned)atoi(argv[1]) : 1;
    u32 ticks = argc > 2 ? (u32)atoi(argv[2]) : 300;
    Pool pool(cores);
    pool.run(spawn);
    for (now_tick = 0; now_tick < ticks; now_tick++) {
        for (u32 c = 0; c < CELLS; c++) A[c] = B[c] = 0;
        for (u32 id = 0; id < N; id++)
            if (HP[id] > 0) {
                u32 k = (Y[id] >> 10) * 64 + (X[id] >> 10);
                if (SIDE[id] == 0) A[k]++; else B[k]++;
            }
        pool.run(fight);
        pool.run(steer);
        pool.run(move);
        pool.run(respawn);
    }
    u32 zero = 0, one = 0, sum = 0;
    for (u32 id = 0; id < N; id++) {
        sum = sum * 31 + X[id] + Y[id] * 3 + VX[id] * 5 + VY[id] * 7 + HP[id] * 11;
        if (HP[id] > 0) (SIDE[id] == 0 ? zero : one)++;
    }
    printf("alive %u %u sum %u\n", zero, one, sum);
}
