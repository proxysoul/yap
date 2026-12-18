#include <entt/entt.hpp>
#include "common.hpp"

struct Pos { u32 x, y; };
struct Vel { u32 vx, vy; };
struct Health { u32 hp; };
struct Side { u32 side; };
struct Id { u32 id; };

int main(int argc, char** argv) {
    u32 ticks = argc > 2 ? (u32)atoi(argv[2]) : 300;
    entt::registry reg;
    static u32 A[CELLS], B[CELLS];
    for (u32 id = 0; id < N; id++) {
        auto e = reg.create();
        u32 side = id & 1;
        Pos p; Vel v; Health h;
        spawn_at(id, side, hash(id), p.x, p.y, v.vx, v.vy, h.hp);
        reg.emplace<Pos>(e, p);
        reg.emplace<Vel>(e, v);
        reg.emplace<Health>(e, h);
        reg.emplace<Side>(e, Side{side});
        reg.emplace<Id>(e, Id{id});
    }
    for (u32 now = 0; now < ticks; now++) {
        for (u32 c = 0; c < CELLS; c++) A[c] = B[c] = 0;
        reg.view<const Pos, const Health, const Side>().each([](const Pos& p, const Health& h, const Side& s) {
            if (h.hp > 0) {
                u32 k = (p.y >> 10) * 64 + (p.x >> 10);
                if (s.side == 0) A[k]++; else B[k]++;
            }
        });
        reg.view<const Pos, Health, const Side>().each([](const Pos& p, Health& h, const Side& s) {
            if (h.hp > 0) fight_one(s.side, p.x, p.y, h.hp, A, B);
        });
        reg.view<const Pos, Vel, const Health, const Side, const Id>().each([](const Pos& p, Vel& v, const Health& h, const Side& s, const Id& i) {
            if (h.hp > 0) steer_one(i.id, s.side, p.x, p.y, v.vx, v.vy);
        });
        reg.view<Pos, const Vel, const Health>().each([](Pos& p, const Vel& v, const Health& h) {
            if (h.hp > 0) move_one(p.x, p.y, v.vx, v.vy);
        });
        reg.view<Pos, Vel, Health, const Side, const Id>().each([now](Pos& p, Vel& v, Health& h, const Side& s, const Id& i) {
            if (h.hp == 0) spawn_at(i.id, s.side, hash(i.id + now * 40503), p.x, p.y, v.vx, v.vy, h.hp);
        });
    }
    std::vector<u32> order(N);
    u32 zero = 0, one = 0, sum = 0;
    for (u32 id = 0; id < N; id++) {
        auto e = entt::entity(id);
        const auto& p = reg.get<Pos>(e);
        const auto& v = reg.get<Vel>(e);
        u32 hp = reg.get<Health>(e).hp;
        sum = sum * 31 + p.x + p.y * 3 + v.vx * 5 + v.vy * 7 + hp * 11;
        if (hp > 0) (reg.get<Side>(e).side == 0 ? zero : one)++;
    }
    printf("alive %u %u sum %u\n", zero, one, sum);
}
