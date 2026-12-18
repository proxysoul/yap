# Game slice: a 262,144-unit battle in Yap rules and in C++

The same battle written five ways prints the same checksum (`alive 131072 131072 sum 2318883765`) after 300 ticks: Yap rules, hand-written C++ structure-of-arrays with a thread pool, C++ with EnTT (plain views and a full-owning group), and C++ with flecs and its own worker threads.

Every tick: clear a 64x64 grid, count each side's units per cell (a scatter, so it runs on one core in every version), damage units outnumbered in their cell, steer toward the enemy side, move, and respawn the dead. Units, grid and rules: [games/battle/units.yap](../../games/battle/units.yap). C++: [soa.cpp](soa.cpp), [entt.cpp](entt.cpp), [entt_group.cpp](entt_group.cpp), [flecs.cpp](flecs.cpp), sharing [common.hpp](common.hpp).

## Machine

AMD Ryzen 7 7800X3D 8-Core Processor, 16 hardware threads, Ubuntu 26.04 on WSL2 (kernel 6.6.87.2-microsoft-standard-WSL2), otherwise idle. Median of 7 runs. CPU is user plus system time of the program and every worker it waited for. Peak memory is the main process; Yap's workers share its tables. Data: [results.json](results.json).

| Program | Cores | Wall ms | CPU ms | Peak memory MB | Program bytes |
| --- | --- | --- | --- | --- | --- |
| Yap rules | 1 | 1,633 | 1,633 | 6.0 | 6,772 |
| Yap rules | 8 | 576 | 4,559 | 6.0 | 6,772 |
| Yap rules | 16 | 673 | 10,698 | 6.0 | 6,772 |
| C++ SoA, g++ -O2 | 1 | 552 | 552 | 10.2 | 22,632 |
| C++ SoA, g++ -O2 | 8 | 192 | 1,509 | 10.2 | 22,632 |
| C++ SoA, g++ -O2 | 16 | 276 | 4,264 | 10.4 | 22,632 |
| C++ SoA, clang++ -O2 | 1 | 658 | 658 | 10.2 | 22,728 |
| C++ SoA, clang++ -O2 | 8 | 202 | 1,596 | 10.4 | 22,728 |
| C++ SoA, clang++ -O2 | 16 | 288 | 4,455 | 10.4 | 22,728 |
| C++ EnTT views, g++ -O2 | 1 | 5,827 | 5,827 | 23.9 | 145,960 |
| C++ EnTT group, g++ -O2 | 1 | 1,756 | 1,756 | 23.9 | 155,648 |
| C++ flecs, g++ -O2 | 1 | 816 | 816 | 32.6 | 2,397,040 |
| C++ flecs, g++ -O2 | 8 | 407 | 950 | 32.8 | 2,397,040 |
| C++ flecs, g++ -O2 | 16 | 436 | 1,231 | 32.9 | 2,397,040 |

| Build on the same machine | Seconds |
| --- | --- |
| Yap rules (`yap-linux`) | 0.002 |
| C++ SoA, g++ -O2 | 0.572 |
| C++ SoA, clang++ -O2 | 0.616 |
| C++ EnTT, g++ -O2 | 3.073 |
| C++ flecs, g++ -O2 | 20.937 for the library, then 1.367 for the program |

## What it shows

- **The same answer everywhere.** Fourteen runs on 1, 8 and 16 cores, five codebases, one checksum.
- **Yap rules on all cores work.** One line, `cores 8`, took Yap from 1,633 ms to 576 ms (2.8x). The scatter rule stays on one core, so no version scales linearly.
- **Against ECS libraries Yap is mid-pack.** On one core it beats EnTT with plain views (3.6x) and matches EnTT with a full-owning group (0.93x). flecs is 2.0x faster on one core and 1.4x faster on 8.
- **Against hand-written C++ Yap is far behind on run time.** Hand-tuned C++ arrays with a thread pool are 3.0x faster on one core and on 8. Yap's x86-64 writer keeps every value in memory, while its Apple Silicon writer keeps the busiest values in registers. On the Mac the same kind of program ran within 1.2 to 1.35x of clang.
- **Everything else goes Yap's way.** It builds in 2 ms against 0.6 s for the smallest C++ version and 22 s for flecs. The program is 6.8 KB against 23 KB to 2.4 MB, and it peaks at 6 MB of memory against 10 to 33 MB.
- **16 threads were slower than 8 for every version but flecs.** The machine has 8 cores, and spinning workers on the second hardware thread of a core slow the main thread down.

## What to fix next

- Keep values in registers on x86-64, as the Apple Silicon writer already does.
- Drop bounds checks in the split loops: each worker's row range is known, but the loop proof only accepts fixed limits.
- Count with per-worker grids and add them up, so the scatter rule can use every core too.

## Make it again

    YAP_SSH_OPTS="-i ~/.ssh/key" sh experiments/battle/run.sh you@windows-pc

It builds the Linux writer here, copies the Yap and C++ sources (EnTT and flecs fetched from GitHub) to the Windows machine, builds and runs everything in WSL there, and writes results.json.
