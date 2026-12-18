# Changelog

## 0.0.2 · 18 December 2026

**Programs as tables and rules**

- `table`, `shared`, `ticks` and `rule name start|tick|end [table[: condition]] [writes ...]`. A rule's `writes` lists everything it changes, and the writer refuses a rule that changes anything else. Rules are written out as plain words before machine code, so they cost nothing the same words would not.
- `./yap app.yap --rules word word` prints every table, shared line and rule that mentions all the words, under its `file:line`.
- `instead` replaces a rule by its head or its name, from the end of the program. The replaced rule is not built.
- `formula name x y = expression` is shared by many rules and written out in place.
- Rules read and write any row of any table (`cell.heat[i]`), and `paint` takes a table column as the screen.
- `cores N` starts N-1 worker processes once. Tables and shared values live in shared memory, and a table rule that writes only its own columns is split by rows. Works on macOS arm64, Linux x86-64 and Linux arm64; Windows refuses it for now.

**Bigger programs**

- Up to 16 MB of source. Names are found through hash tables, and text addresses and bounds checks switch to a long form past 384 KB. A 10,000-rule program (45,000 lines in 106 files) builds in about 1.3 s on an M5 Pro.

**Built and measured**

- `games/sparks/`: 16,384 live particles in a Mac window, written only in tables, rules and formulas. Recorded with an agent changing it three times through `--rules` and `instead` ([proof/sparks/](proof/sparks/)).
- [Rules experiment](experiments/rules/RESULTS.md): 180 Claude Haiku runs over the same simulation at 95, 1,035 and 9,965 rules.
  - With `--rules`, `instead` and formulas, agents spent 0.70x the dollars of conventional C++ (p = 0.0001).
  - Their cost grew 1.16x over a hundredfold growth in rules, against 1.83x for conventional C++.
- [Game slice](experiments/battle/RESULTS.md): a 262,144-unit battle as Yap rules and as C++ (hand-written arrays, EnTT, flecs), with the same checksum everywhere.
  - Run time: Yap is 3.0x behind hand-written C++. It beats EnTT views by 3.6x and ties an EnTT group; flecs is 2.0x faster.
  - Yap builds in 2 ms into a 6.8 KB program.

**Checks**

- `prove.sh` and `prove.ps1` cover rules, `instead`, formulas, row access, `cores` and `--rules`, plus the refusals for unlisted writes. `tests/bytes.txt` has a new byte baseline.

## 0.0.1 · 17 December 2026

- The yap writer (`yap.yap`) and four seed writers for macOS arm64, Linux x86-64, Linux arm64 and Windows x86-64.
- Apps, games, GPU scenes and RISC-V firmware written in Yap.
- Animated README, `docs/GUIDE.md`, `CONTRIBUTING.md`, code of conduct and security policy.
- `proof/` with recordings, logs and `INDEX.md`.
- CI runs `prove.sh` and the byte check on macOS, Linux and Windows.
- MIT license. Third-party art is credited in `assets/CREDITS.md`.
