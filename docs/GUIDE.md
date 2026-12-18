# Yap guide

`yap` builds Yap straight to machine code. Each word is a fixed run of instruction bytes, and the `yap` writer lays them into a finished Mac, Linux or Windows program by itself and signs the Mac one. No compiler, assembler, linker, IR or runtime sits in between; the only boundary is the operating system's own libraries and GPU drivers. `yap` is written in Yap and ships as four native writers; each one rebuilds itself and the other three byte for byte.

## Commands

```
./yap help                                 what Yap is and every command
./yap words                                every word, one line each
./yap word slurp                           one word
./yap example > count.yap                  a whole program to copy

./yap app.yap app                          Mac, Apple Silicon, signed
./yap app.yap app.exe windows              Windows x86-64
./yap app.yap app.elf linux                Linux x86-64, static
./yap app.yap app linux-arm64              Linux arm64, static

./yap app.yap --lowered                    the plain words a program becomes
./yap app.yap --map                        parts, blocks and calls with byte costs
./yap app.yap --symbols                    every value, block and part with its line
./yap app.yap --uses name                  where a name is declared, written and read
./yap app.yap --writes name                every line that writes name
./yap app.yap --brief name                 one line: definition, reads, writes, calls
./yap app.yap --color                      the source with colours
./yap app.yap --spans                      line, start, size and kind of every token
./yap app.yap out mac lines                which bytes each source line became
./yap app.yap --debug out                  a build that names the source line when a check fails
```

Run the writer that matches your machine: `yap` on a Mac with Apple Silicon, `yap-linux` on Linux x86-64, `yap-linux-arm64` on Linux arm64, `yap.exe` on Windows x86-64. Every one of them can write programs for all four targets.

## The language

```
-- rot13.yap: ./yap rot13.yap rot13, then ./rot13 in.txt out.txt
slurp data 1 n
for i in 0..n {
  c = data[i]
  if c >= 'a' && c <= 'z' { data[i] = (c - 'a' + 13) % 26 + 'a' }
  if c >= 'A' && c <= 'Z' { data[i] = (c - 'A' + 13) % 26 + 'A' }
}
dump data n 2
print n, "bytes"
```

Expressions, `if`/`else`/`while`/`for`/`loop` blocks, `print`, ready parts for files and arguments, and names made the first time they get a value. The writer first turns these lines into its plain words, one per line (`--lowered` shows them), then writes machine code from the words. Underneath are 58 words (`./yap words`): numbers (`stash`), rows of numbers (`row`), byte tapes (`tape`), four-lane vector squads (`squad`), parts (`vibe` … `done`, called with `do`), files, windows, sound, threads and calls into OS libraries. Every row and tape access is bounds-checked; a bad index stops the program with a message instead of touching memory. [BLUEPRINT.md](BLUEPRINT.md) lists every word, the memory map and the limits.

A program can also be written as tables and rules:

```
ticks 40
table mill 16 heat stock
shared market ore

rule cool tick mill: heat > 40 writes heat market.ore
  heat -= 2
  market.ore += 2
```

Each rule says when it runs, which table's rows it runs on, and what it changes; the writer refuses a rule that changes anything its `writes` do not list. To change one, ask `./yap world.yap --rules mill heat` for the rules that mention both words, then write `instead` with the rule's head and a new body at the end of the entry file; it replaces the rule in place. The [blueprint](BLUEPRINT.md#rules) has the details.

## Talking to the OS

The plug words are how Yap uses an OS library. `plug` loads a library (dlopen on the Mac, LoadLibrary on Windows), `hook` finds a function, `ring` calls it, `poke` calls a COM method by slot and `aim` stores a 64-bit value in a struct. That is enough for DirectX 12, Vulkan, WIC, Metal, AVFoundation, Core Text and the Security framework from plain Yap. The window, sound and SceneKit words do the common jobs directly.

## What has been built with it

| Program | What it shows |
| --- | --- |
| `apps/chat.yap` | Chat over TLS 1.2 through the Security framework; Yap makes the P-256 key and writes its own X.509 certificate |
| `apps/term.yap` | A terminal emulator: zsh on a real PTY, ANSI colours, Core Text glyphs |
| `apps/orbit.yap` | A 3D marble game on Metal with shaders compiled by the OS |
| `apps/call.yap` | A call app: camera and microphone through AVFoundation, sent over TCP |
| `apps/studio.yap` | An image editor: layers, brush and eraser, JPEG and PNG through ImageIO |
| `fw/rv.yap`, `fw/console.yap` | A second writer for bare-metal RISC-V, and firmware that boots in QEMU |
| `gpu/dx12.yap`, `gpu/vulkan.yap`, `gpu/stones.yap` | DirectX 12 and Vulkan scenes and a DirectX 12 game; `gpu/spirv.yap` writes the SPIR-V shaders |
| `games/sparks/` | Sparks, a live particle program written only in tables, shared values, formulas and rules |
| `games/hood/` | Hood Raider, a third-person game on SceneKit with spring bones and capsule contacts |
| `games/` | A shooter, a piano with a memory game, snake and a landscape painter |

## Proof

Every claim has a file and a command that makes it again: [proof/INDEX.md](../proof/INDEX.md).

| What | Result |
| --- | --- |
| One writer, every OS | macOS arm64, Linux arm64, Linux x86-64 (Rosetta and a real CPU) and Windows x86-64 each run their own `yap`, rebuild it and write all four writers with the same SHA-256 |
| Speed | The same physics algorithm on one core, median of 9: Yap 68.9 ms, clang++ -O2 76.8 ms, -O3 74.7 ms; fewer cycles and fewer instructions than both |
| Memory safety | `tests/bytecheck.py` proves from the bytes alone that every load and store stays inside the program's memory; `tests/fuzz.py` and `tests/differential.py` mutate programs |
| Agent tokens | An agent writing and changing the same six programs ships 0.56x the tokens of C++ and 0.90x those of JS |

## Repository layout

| Path | What |
| --- | --- |
| `yap.yap`, `apple.yap`, `debug.yap` | The writer, its SceneKit words and its debugging queries |
| `yap`, `yap-linux`, `yap-linux-arm64`, `yap.exe` | The four writers, each built by `yap.yap` |
| `hello.yap` | The first program |
| `apps/`, `games/`, `gpu/`, `fw/` | Programs written in Yap |
| `tests/` | Checks, replays, the byte checker and the fuzzer |
| `bench/` | Benchmarks against C++ and the agent token benchmark |
| `assets/` | Art scripts, the Kite model and [credits](../assets/CREDITS.md) |
| `experiments/` | Language experiments, the rules experiment in [`experiments/rules/`](../experiments/rules/RESULTS.md) and the game slice against C++ ECS libraries in [`experiments/battle/`](../experiments/battle/RESULTS.md) |
| `proof/` | Recordings, frames, logs and [the index](../proof/INDEX.md) |
| `docs/` | This guide, the [blueprint](BLUEPRINT.md), the [research notes](RESEARCH.md) and [snake against C++](snake-vs-cpp.md) |

## Building the writer

Yap is written in Yap, so the four committed writers are the seed. Check that they match their source:

```
./prove.sh                                  every writer claim, on Mac or Linux
powershell -NoProfile -ExecutionPolicy Bypass -File prove.ps1   the same checks on Windows
```

After changing `yap.yap`, run `sh tests/bootstrap.sh`. It builds the new writer three times, checks that the second and third builds are identical, and replaces all four writers. See [CONTRIBUTING.md](../CONTRIBUTING.md).
