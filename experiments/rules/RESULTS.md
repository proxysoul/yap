# Rules experiment: results

Claude Haiku 5.5 made the same four kinds of change to the same simulation, at 95, 1,035 and 9,965 behaviours, three rounds each: 180 runs, all passed the checker. The simulation is written five ways: conventional C++, C++ in the rule shape, Yap rules, Yap rules with two tools that remove reading from the change, and the same with shared formulas. Setup and the way to re-run it are in [README.md](README.md).

## In short

- **Ask + instead + formulas: 0.70x the dollars of conventional C++ (p = 0.0001), 0.75x the input tokens and 0.83x the turns.** Its cost grew only 1.16x from 95 to 9,965 behaviours, against 1.83x for conventional C++.
- **Ask + instead alone: 0.71x the input tokens of conventional C++ (p = 0.0004)**; plain Yap rules: 0.87x (p = 0.03), all of it from adding new behaviour.
- **Fixing a planted bug stopped growing with the program.** With ask + instead it took 75k, 80k and 63k input tokens at the three sizes, against 81k, 115k and 116k in conventional C++.
- **Formulas closed the one loss.** Changing an expression four behaviours share cost 164k input tokens at 9,965 behaviours without formulas and 115k with them, level with conventional C++ (119k).
- **Building costs 9x to 120x less CPU and 3x to 65x less memory than clang++ -O2; running costs 1.2x to 2.1x more cycles.** Memory while running is the same. See [Machine cost](#machine-cost-build-run-memory).

![Input tokens per change](input-tokens.svg)

![Input tokens per change, by task](tasks.svg)

## The two tools

`./yap world.yap --rules city5 mood` prints every table, shared line and rule that mentions all the words, each under its file and line. The writer already knows every rule; this hands that knowledge to the agent in one call instead of a text search.

`instead` replaces a rule by saying what it does, not where it is. The agent writes it at the end of the entry file:

    instead tick farm39: pests > 35 writes pests
      pests -= 4

The writer finds the rule with that head (writes in any order), or the one named after `instead`, and runs the new body in its place. The newest `instead` wins. When nothing matches, the build lists the rules with the same time and table. Agents used `--rules` in all 36 runs and `instead` in 26 of the 27 runs that replaced a rule.

## Formulas

`formula rate3 x = x / 7 + 3` defines an expression many rules share; rules write `rate3(stock)`. The writer writes the expression out in place, so it costs nothing at run time, and changing the formula line changes every rule that uses it. A fifth arm ran with formulas plus `--rules` and `instead` (card: [card-formula.txt](card-formula.txt)), 36 runs, all passed:

- **0.75x the input tokens of conventional C++ (p = 0.002), 0.83x the turns, 0.70x the dollars (p = 0.0001).**
- **Cost barely grew with size: 97k, 102k and 113k input tokens at 95, 1,035 and 9,965 behaviours, 1.16x over a hundredfold growth** (conventional C++ 1.83x).
- **The shared-formula task tied conventional C++ at 9,965 behaviours** (115k against 119k), where the version without formulas cost 164k.
- Against ask + instead without formulas it was not better overall (1.05x, p = 0.47); it was more expensive at 95 behaviours and cheaper at 9,965.

## Every arm at every size

Means of 12 runs (4 tasks x 3 rounds). Lines changed counts added plus removed source lines against the starting folder.

| Arm | Behaviours | Passed | Input tokens | Output tokens | Turns | Dollars | Wall s | Lines changed |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Yap rules | 95 | 12/12 | 98,577 | 1,078 | 4.7 | 0.0023 | 19 | 4.2 |
| Yap rules | 1,035 | 12/12 | 113,943 | 1,244 | 5.0 | 0.0031 | 20 | 4.2 |
| Yap rules | 9,965 | 12/12 | 155,598 | 1,673 | 6.3 | 0.0046 | 28 | 4.6 |
| C++, rule-shaped | 95 | 12/12 | 113,718 | 1,443 | 5.2 | 0.0030 | 22 | 6.7 |
| C++, rule-shaped | 1,035 | 12/12 | 175,276 | 1,704 | 6.3 | 0.0049 | 26 | 6.5 |
| C++, rule-shaped | 9,965 | 12/12 | 188,671 | 2,033 | 7.0 | 0.0054 | 28 | 6.7 |
| C++, conventional | 95 | 12/12 | 113,432 | 1,318 | 5.1 | 0.0029 | 22 | 3.4 |
| C++, conventional | 1,035 | 12/12 | 148,957 | 1,476 | 5.7 | 0.0042 | 24 | 3.2 |
| C++, conventional | 9,965 | 12/12 | 207,189 | 1,972 | 6.7 | 0.0063 | 45 | 3.4 |
| Yap rules, ask + instead | 95 | 12/12 | 80,382 | 989 | 3.9 | 0.0030 | 16 | 6.3 |
| Yap rules, ask + instead | 1,035 | 12/12 | 104,293 | 1,246 | 4.6 | 0.0035 | 19 | 6.8 |
| Yap rules, ask + instead | 9,965 | 12/12 | 121,995 | 1,418 | 5.2 | 0.0032 | 25 | 6.8 |
| Yap rules, ask + instead + formulas | 95 | 12/12 | 97,316 | 962 | 4.7 | 0.0021 | 17 | 3.6 |
| Yap rules, ask + instead + formulas | 1,035 | 12/12 | 101,671 | 1,071 | 4.7 | 0.0025 | 18 | 3.8 |
| Yap rules, ask + instead + formulas | 9,965 | 12/12 | 112,718 | 1,199 | 4.8 | 0.0036 | 21 | 3.5 |

## By task

| Task | Behaviours | Yap rules | C++, rule-shaped | C++, conventional | Yap rules, ask + instead | Yap rules, ask + instead + formulas |
| --- | --- | --- | --- | --- | --- | --- |
| edit | 95 | 3/3, 88k in, 4.3 turns | 3/3, 80k in, 4.0 turns | 3/3, 80k in, 4.0 turns | 3/3, 68k in, 3.3 turns | 3/3, 82k in, 4.0 turns |
| edit | 1,035 | 3/3, 94k in, 4.3 turns | 3/3, 121k in, 5.0 turns | 3/3, 95k in, 4.3 turns | 3/3, 83k in, 4.0 turns | 3/3, 98k in, 4.7 turns |
| edit | 9,965 | 3/3, 125k in, 5.0 turns | 3/3, 100k in, 4.0 turns | 3/3, 138k in, 5.7 turns | 3/3, 104k in, 4.7 turns | 3/3, 123k in, 5.0 turns |
| add | 95 | 3/3, 137k in, 6.3 turns | 3/3, 133k in, 5.3 turns | 3/3, 185k in, 7.3 turns | 3/3, 82k in, 4.0 turns | 3/3, 94k in, 4.3 turns |
| add | 1,035 | 3/3, 152k in, 6.3 turns | 3/3, 356k in, 10.3 turns | 3/3, 283k in, 8.3 turns | 3/3, 127k in, 5.0 turns | 3/3, 129k in, 5.7 turns |
| add | 9,965 | 3/3, 206k in, 7.7 turns | 3/3, 419k in, 13.3 turns | 3/3, 455k in, 11.0 turns | 3/3, 157k in, 6.3 turns | 3/3, 134k in, 5.3 turns |
| bug | 95 | 3/3, 75k in, 3.7 turns | 3/3, 87k in, 4.0 turns | 3/3, 81k in, 4.0 turns | 3/3, 75k in, 3.7 turns | 3/3, 82k in, 4.0 turns |
| bug | 1,035 | 3/3, 119k in, 5.0 turns | 3/3, 115k in, 5.0 turns | 3/3, 115k in, 5.0 turns | 3/3, 80k in, 3.3 turns | 3/3, 75k in, 3.3 turns |
| bug | 9,965 | 3/3, 126k in, 5.7 turns | 3/3, 115k in, 5.0 turns | 3/3, 116k in, 5.3 turns | 3/3, 63k in, 3.0 turns | 3/3, 79k in, 3.7 turns |
| shared | 95 | 3/3, 94k in, 4.3 turns | 3/3, 155k in, 7.3 turns | 3/3, 108k in, 5.0 turns | 3/3, 97k in, 4.7 turns | 3/3, 131k in, 6.3 turns |
| shared | 1,035 | 3/3, 91k in, 4.3 turns | 3/3, 109k in, 5.0 turns | 3/3, 104k in, 5.0 turns | 3/3, 128k in, 6.0 turns | 3/3, 105k in, 5.0 turns |
| shared | 9,965 | 3/3, 165k in, 7.0 turns | 3/3, 120k in, 5.7 turns | 3/3, 119k in, 4.7 turns | 3/3, 164k in, 7.0 turns | 3/3, 115k in, 5.3 turns |

Each comparison pairs a run with the other arm's run of the same size, task and round and reports the geometric mean of the ratio. p is a two-sided sign-flip permutation test over those pairs (20,000 draws).

| Tasks | Yap rules / C++, conventional, input | Yap rules / C++, rule-shaped, input | Yap rules, ask + instead / C++, conventional, input | Yap rules, ask + instead / Yap rules, input | Yap rules, ask + instead + formulas / C++, conventional, input | Yap rules, ask + instead + formulas / Yap rules, ask + instead, input |
| --- | --- | --- | --- | --- | --- | --- |
| all | 0.87x (p = 0.0308) | 0.86x (p = 0.0419) | 0.71x (p = 0.0004) | 0.81x (p = 0.0052) | 0.75x (p = 0.0017) | 1.05x (p = 0.4703) |
| edit, bug, shared | 1.01x (p = 0.7365) | 0.97x (p = 0.6706) | 0.86x (p = 0.0702) | 0.84x (p = 0.045) | 0.92x (p = 0.2393) | 1.07x (p = 0.4042) |
| edit | 1.00x (p = 0.9912) | 1.03x (p = 0.8348) | 0.80x (p = 0.1427) | 0.80x (p = 0.0982) | 0.95x (p = 0.6906) | 1.19x (p = 0.1439) |
| add | 0.56x (p = 0.0038) | 0.60x (p = 0.023) | 0.41x (p = 0.0038) | 0.73x (p = 0.0534) | 0.40x (p = 0.0038) | 0.99x (p = 0.9585) |
| bug | 1.02x (p = 0.7041) | 0.99x (p = 0.7978) | 0.71x (p = 0.0486) | 0.69x (p = 0.0239) | 0.77x (p = 0.0844) | 1.08x (p = 0.4467) |
| shared | 1.02x (p = 0.8108) | 0.91x (p = 0.5198) | 1.11x (p = 0.3536) | 1.09x (p = 0.5268) | 1.05x (p = 0.6483) | 0.95x (p = 0.7814) |

| Arm | Turns, all tasks | Dollars, all tasks |
| --- | --- | --- |
| Yap rules / C++, conventional | 0.94x (p = 0.1629) | 0.86x (p = 0.0325) |
| Yap rules / C++, rule-shaped | 0.92x (p = 0.1359) | 0.81x (p = 0.0043) |
| Yap rules, ask + instead / C++, conventional | 0.79x (p = 0.0018) | 0.80x (p = 0.0293) |
| Yap rules, ask + instead / Yap rules | 0.84x (p = 0.0057) | 0.93x (p = 0.3995) |
| Yap rules, ask + instead + formulas / C++, conventional | 0.83x (p = 0.0083) | 0.70x (p = 0.0001) |
| Yap rules, ask + instead + formulas / Yap rules, ask + instead | 1.05x (p = 0.4069) | 0.88x (p = 0.1433) |


**Why adding is cheapest.** A new behaviour is a new rule with its own first line; nothing has to call it. In conventional C++ the value goes into a struct and `World`, the behaviour has to be called from the right tick function, and the report has to print it: 6 to 8 files read and 11 turns at 9,965 behaviours, against 6.3 turns with ask + instead.

**Why the bug got flat.** The symptom names a shared value, so one `--rules city5 mood` returns the few rules that write it, and the wrong amount is visible in a three-line rule. One `instead` fixes it without opening the file. The size of the rest of the program never enters the conversation.

**Why editing improved less.** The edit tasks name a table such as `farm39`; some agents asked for `farm` first, which matches only the table named exactly `farm`, and asked again.

**Why the shared formula did not improve.** The formula is written out in four rules, and the agent has to find and replace all four. In conventional C++ it is one function in one header.

## Machine cost: build, run, memory

The same simulation, built from scratch and run with more ticks (4,000 at 1,035 behaviours, 400 at 9,965) so the run is long enough to measure. Yap against clang++ -O2 on both C++ versions; all three print the same report. Apple M5 Pro; instructions, cycles and peak memory from `/usr/bin/time -l`, run time the median of 7. The machine was busy with other work (load about 10), so cycles and instructions are the reliable columns. Data: [perf-1035.json](perf-1035.json), [perf-9965.json](perf-9965.json); `python3 perf.py 1000 4000` and `python3 perf.py 10000 400` make them again.

| | Yap rules | C++ rule-shaped, -O2 | C++ conventional, -O2 |
| --- | --- | --- | --- |
| Build CPU, 1,035 / 9,965 behaviours | **0.08 s / 1.20 s** | 1.21 s / 11.1 s | 6.67 s / 144 s |
| Build peak memory | **6.4 MB / 22.5 MB** | 46.5 MB / 62.9 MB | 214 MB / 1,452 MB |
| Run, cycles | 150 M / 342 M | 111 M / 285 M | 114 M / 162 M |
| Run, instructions | 720 M / 883 M | 401 M / 393 M | 442 M / 429 M |
| Run, peak memory footprint | 1.36 MB / 1.58 MB | 1.33 MB / 1.58 MB | 1.36 MB / 1.62 MB |
| Program size | 0.33 MB / 3.5 MB | 0.29 MB / 2.5 MB | 0.29 MB / 2.5 MB |

- **Building is where Yap is far cheaper:** 9x to 15x less CPU than the same rule-shaped C++ and 83x to 120x less than conventional C++, with 3x to 65x less memory. Yap always rebuilds the whole program; it still finishes before clang finishes one pass.
- **Running is still slower:** 1.2x to 1.35x the cycles of the rule-shaped C++ and up to 2.1x the conventional C++ at 9,965 behaviours, where its one struct per entity keeps each entity's values together in cache.
- **Memory while running is the same** for all three; the system loader is most of it.

Three writer changes made today cut Yap's run cost before these numbers: rules load only the columns they use (1.59 G instructions down to 0.93 G at 1,035 behaviours), rule loops are written so the writer can prove the row index in range and drop the bounds check, and `print`'s 16 MB buffer now sits after the program's tables so their addresses are short to build (0.93 G down to 0.72 G, cycles 191 M down to 150 M). What remains: the address of a table is rebuilt for each access instead of once per loop, shared values are loaded and stored on every row, and clang turns some loops into vector code.

## Limits

- One generator wrote all three programs, so they have the same shape and the same names. Real programs are less regular.
- One model, Haiku 5.5, and three rounds: 12 runs per arm and size, 3 per task cell.
- The Yap prompt carries a 383-token reference card ([card.txt](card.txt)); the C++ prompts carry nothing extra. Every turn resends it, so it counts against Yap.
- The rule-shaped C++ arm says what each function touches in a comment that nothing checks.
- A pilot of three runs (the 95-behaviour edit task, one per arm) tested the harness and is not counted.
- Dollars are what Empryo reported for the model route used. They include prompt-cache writes, which depend on how recently the same prompt ran: the ask + instead runs came an hour after the others, wrote more to the cache per run, and at 95 behaviours cost more than plain Yap rules despite fewer tokens. Input tokens and turns are the cleaner measure.
- The ask + instead arm ran in a second session with a new prompt (the reference card plus [card-ask.txt](card-ask.txt), about 300 tokens more) and the same tasks, folders and checker.

## What it means

Reading is what agents pay for. Letting the agent ask the program what it needs, and change a rule by describing it, cut input by 29% against conventional C++ and made one kind of change, finding a bug from its symptom, as cheap at 10,000 behaviours as at 100. The cost of a change still grows with the program, mostly because agents still look around before they ask. The next gap is shared formulas: one place to change a rule that many rules use.
