# Rules experiment

Question: when a program grows from 100 to 10,000 behaviours, does the cost of one correct change grow, and does the shape of the program change that?

Hypothesis, written before the runs: in Yap rules the cost of a change stays about flat as the program grows, because every rule's first line says what it reads and changes. In conventional C++ it grows, because the agent has to read more of the program to find where things connect.

## Setup

- `world.py` makes one seeded simulation (tables of entities, shared values, behaviours that run every tick) and writes it three ways that print identical output: Yap rules (`yap`), C++ with one function per behaviour and a header comment saying what it touches (`flat`), and C++ the usual way, with a struct per entity, methods, systems and a shared formulas header (`conv`). `model()` runs the same simulation in Python and is the reference.
- Sizes: 95, 1,035 and 9,965 behaviours, in 1, 11 and 106 files.
- `tasks.py` makes four change requests per size, the same for every arm: change one behaviour (`edit`), add a shared value and a behaviour and report it (`add`), find a planted bug from its symptom (`bug`), and change a formula that four behaviours share (`shared`). The shared-formula task favours conventional C++, where the formula is one function.
- The checker builds the agent's folder with `sh run.sh` and compares the sorted report with the Python model's report for the requested change. Before any run, every task was checked on every arm: the starting folder fails and the model's own answer passes.
- `run.py` runs Claude Haiku 5.5 through Empryo in headless mode, sandboxed away from this repository, with no project instructions, at most 60 steps. The Yap arm gets `card.txt` in its prompt and the ask arm also gets `card-ask.txt`; the C++ arms get nothing extra.

## Reproduce

    python3 tasks.py /tmp/yap-rules/prep ../../yap        prepare every size, task and arm
    python3 run.py r1 all all                             one round: 3 sizes x 4 tasks x every arm
    python3 report.py r1,r2,r3                            tables, results.json and the charts
    python3 perf.py 1000 4000                             build and run cost against clang++ -O2

Results are in [RESULTS.md](RESULTS.md). In short: Yap rules with `--rules` and `instead` used 0.71x the input tokens of conventional C++ across 144 runs; the cost of a change still grew with the program in every arm.
