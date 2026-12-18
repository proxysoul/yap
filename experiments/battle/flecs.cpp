#include "flecs.h"
#include "common.hpp"

struct Pos { u32 x, y; };
struct Vel { u32 vx, vy; };
struct Health { u32 hp; };
struct Side { u32 side; };
struct Id { u32 id; };

static u32 A[CELLS], B[CELLS];
static u32 now_tick;

int main(int argc, char** argv) {
    unsigned cores = argc > 1 ? (unsigned)atoi(argv[1]) : 1;
    u32 ticks = argc > 2 ? (u32)atoi(argv[2]) : 300;
    flecs::world ecs;
    if (cores > 1) ecs.set_threads((int)cores);
    std::vector<flecs::entity> ents;
    ents.reserve(N);
    for (u32 id = 0; id < N; id++) {
        u32 side = id & 1;
        Pos p; Vel v; Health h;
        spawn_at(id, side, hash(id), p.x, p.y, v.vx, v.vy, h.hp);
        ents.push_back(ecs.entity().set<Pos>(p).set<Vel>(v).set<Health>(h).set<Side>({side}).set<Id>({id}));
    }
    ecs.system("Clear").run([](flecs::iter&) {
        for (u32 c = 0; c < CELLS; c++) A[c] = B[c] = 0;
    });
    ecs.system<const Pos, const Health, const Side>("Census").each([](const Pos& p, const Health& h, const Side& s) {
        if (h.hp > 0) {
            u32 k = (p.y >> 10) * 64 + (p.x >> 10);
            if (s.side == 0) A[k]++; else B[k]++;
        }
    });
    ecs.system<const Pos, Health, const Side>("Fight").multi_threaded().each([](const Pos& p, Health& h, const Side& s) {
        if (h.hp > 0) fight_one(s.side, p.x, p.y, h.hp, A, B);
    });
    ecs.system<const Pos, Vel, const Health, const Side, const Id>("Steer").multi_threaded().each([](const Pos& p, Vel& v, const Health& h, const Side& s, const Id& i) {
        if (h.hp > 0) steer_one(i.id, s.side, p.x, p.y, v.vx, v.vy);
    });
    ecs.system<Pos, const Vel, const Health>("Move").multi_threaded().each([](Pos& p, const Vel& v, const Health& h) {
        if (h.hp > 0) move_one(p.x, p.y, v.vx, v.vy);
    });
    ecs.system<Pos, Vel, Health, const Side, const Id>("Respawn").multi_threaded().each([](Pos& p, Vel& v, Health& h, const Side& s, const Id& i) {
        if (h.hp == 0) spawn_at(i.id, s.side, hash(i.id + now_tick * 40503), p.x, p.y, v.vx, v.vy, h.hp);
    });
    for (now_tick = 0; now_tick < ticks; now_tick++) ecs.progress();
    u32 zero = 0, one = 0, sum = 0;
    for (u32 id = 0; id < N; id++) {
        const Pos* p = ents[id].try_get<Pos>();
        const Vel* v = ents[id].try_get<Vel>();
        u32 hp = ents[id].try_get<Health>()->hp;
        sum = sum * 31 + p->x + p->y * 3 + v->vx * 5 + v->vy * 7 + hp * 11;
        if (hp > 0) (ents[id].try_get<Side>()->side == 0 ? zero : one)++;
    }
    printf("alive %u %u sum %u\n", zero, one, sum);
}
