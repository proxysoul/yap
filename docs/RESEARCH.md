# Why languages are built on arrays and pointers

## What is physics

- Memory is one long row of numbered bytes. Every CPU reads and writes by address. "Array" and "pointer" are simply names for "a run of addresses" and "one address".
- Distance in time is the real cost. An L1 cache hit takes about 1 ns, L2 about 4 ns, and main memory 80–100 ns: up to 200 times slower than L1 ([latency numbers](https://gist.github.com/jboner/2841832)). Mike Acton put a cache miss at about 200 cycles, more than ten square roots ([summary](https://alessandrominali.github.io/data_oriented_design_canonical_example.html)).
- Memory arrives in cache lines: 128 bytes on this Apple M5 Pro (`sysctl hw.cachelinesize`), 64 on most x86 chips. Data packed side by side is nearly free to read next; data reached by jumping between addresses is not.

## What is history

- Backus (Turing lecture, 1978): conventional languages are "high level, complex versions of the von Neumann computer", stuck in a "word-at-a-time style" ([paper](https://dl.acm.org/doi/10.1145/359576.359579)).
- C's arrays turning into pointers was inherited from B and BCPL, not designed for safety or speed.
- Null exists "simply because it was so easy to implement"; Hoare called it his billion-dollar mistake.

## What it costs

- About 70% of Microsoft's CVEs over 12 years were memory-safety bugs ([MSRC](https://www.microsoft.com/en-us/msrc/blog/2019/07/we-need-a-safer-systems-programming-language)).
- About 70% of Chromium's serious security bugs are memory-safety bugs ([Chromium](https://www.chromium.org/Home/chromium-security/memory-safety/)).

## What already beats it

- **Data-oriented design and ECS:** keep each field of many things in its own tightly packed column and run plain loops over the columns. Unity reports 10–20× for Burst-compiled simulation over managed C#. Bevy stores components as columns for this reason.
- **Handles instead of pointers:** an index plus a generation counter. A stale handle is detected instead of reading freed memory ([Weissflog](https://floooh.github.io/2018/06/17/handles-vs-pointers.html)).
- **Per-frame arenas:** temporary memory is handed out in order and wiped all at once each frame, so nothing leaks and nothing goes stale.
- **Capabilities (CHERI):** hardware pointers that cannot be forged or pushed out of range.
- **Automatic layout:** recent compilers convert one record per object into one column per field automatically ([arXiv 2405.12507](https://arxiv.org/html/2405.12507v1)).

## The opening for Yap

Physics fixes only two things: data lives at addresses, and data that sits close together is fast. Everything else (pointers, null, objects scattered around memory, call stacks, global names) is a choice. Yap already removed pointers, null, the heap and allocation. The next step is to let agents describe *things and rules* and have the writer choose the layout, so the fast form and the safe form become the only form.

## The Yap design that comes out of this

Brainstormed with Astra 6.3. Agents describe what exists and how long it matters; the writer owns the layout. Contiguous columns, vector instructions and capacity checks live in the writer, never in the agent's words.

| Model | The agent writes | The writer lays out | Bugs it rules out |
| --- | --- | --- | --- |
| **Spans**: time is data | `span spark 65536 lasts 90` · `emit spark x y dx dy` · `show spark x+age*dx y+age*dy` | Ring of birth ticks and parameters in columns; positions computed directly with NEON | Forgotten timers, dangling references, leaks, stale entries |
| **Fields**: space is data | `field glow 960 420 edge zero` · `next glow fade(max self north south east west)` | Two padded grids swapped each step, tiles in cache order | Out-of-range neighbours, update-order bugs, races |
| **Things**: ownership is data | `things enemy 4096: pos speed hp` · `move gem from bag to chest` | Fixed pools, one column per field, occupancy bits, generation-checked handles | Null, dangling handles, duplicated or lost items |

Shared by all three: names local to each part, explicit effects, and a required answer for "full" and "missing", so capacity is gameplay, not a crash.

**First test:** 65,536 rhythm-game sparks with the same seeded births, expiry, wrap-around and overflow, written in Yap spans and in C++ `-O3`. Compare exact frame hashes, p99 frame time, peak memory, agent tokens and first-pass edits. If collisions keep forcing spans to restart, or speed trails C++ by a wide margin, spans are not the foundation.

## Why spreadsheets, Elm and reactive languages lost to C++

| What sank them | Evidence | Can Yap avoid it? |
| --- | --- | --- |
| **Runtime tax**: garbage collection, interpreters, boxed values, virtual DOM | Game engines replace even `malloc` with their own memory management ([discussion](https://www.reddit.com/r/AskProgramming/comments/89t7t0/)) | Yes. Definitions become fixed-memory machine code: no collector, no interpreter, no runtime |
| **Hidden memory growth** (space and time leaks) | Called "notorious" and an open problem in reactive programming ([Krishnaswami](https://www.cl.cam.ac.uk/~nk480/simple-frp.pdf)) | Yes, if the writer refuses to build any history it cannot prove has a limit |
| **No escape hatch** | Elm 0.19 removed native code to keep its no-crash promise, and users left | Yes. Plain Yap words remain the escape hatch, inside a bounded region |
| **Invisible errors** | Spreadsheet cell error rates of 1–5%, and 11–21% of cells wrong before correction ([Panko](https://panko.com/ssr/DevelopmentExperiments.html)) | Partly. Every run is replayable, so recorded inputs become tests automatically |
| **Bookkeeping cost of incremental updates** | Query-based incremental systems store backward edges per node, which costs memory ([write-up](https://dev.to/simmypeet/optimizing-graph-traversal-in-query-based-incremental-compiler-1ipk)) | Yes, if the dependency graph is resolved once at build time instead of tracked live |
| **Humans think step by step** | Sweeney (2006): about 50% of Unreal bugs came from mutable state and similar problems, yet he still asked for functional-by-default with mutation kept local | Agents don't share that habit. They pay per token and need checkable output |

## The untapped area

Spreadsheets, Elm and reactive libraries each had two of the following four properties. Synchronous languages such as Lustre/SCADE (aircraft and train control) and NASA's Copilot already ship 1–3 together: definitions compiled to code that runs in constant memory and time.

1. Programs are definitions, not steps (spreadsheets, Elm).
2. They become plain machine code with fixed memory and no runtime (C, C++).
3. The writer proves every stored history has a limit, and refuses to build otherwise (Lustre, SCADE and Copilot do this).
4. The author is an agent that wants few tokens and checkable results, not a human who wants familiar steps (new since 2024).

Yap already has property 2 and is built around property 4. What is new is property 4 combined with 1–3 for games and general software, written straight to machine bytes with no outside toolchain, not the first three alone. The build-time dependency graph that properties 1 and 3 require also answers "what depends on this?" and "why is it this value?", which is the code intelligence asked for, without a separate language server.

## Experiment 1: piano as definitions (16 Dec 2026)

Files are in `experiments/defs/`. Reproduce with `python3 experiments/defs/measure.py` (it needs the `tiktoken` package).

**Setup:** the free-play terminal piano (15 keys, lit key fading after 15 ticks, notes-played counter, last 8 notes shown), written two ways:
- `hand.yap`: today's step-by-step Yap.
- `piano.defs`: 7 definitions. A prototype lowering script (`lower.py`, Python for now) turns them into Yap words, and `yap` writes the program.

Both share the same drawing and tone code, which is plain Yap and serves as the escape hatch.

| | Hand-written | Definitions |
| --- | --- | --- |
| Program logic | 101 lines, 617 tokens | **7 lines, 48 tokens** (13× fewer) |
| Whole program including shared drawing and sound | 187 lines, 1,089 tokens | **93 lines, 520 tokens** |
| Machine instructions in the result | 1,003 | 1,003 |
| Screen output over 19 scripted key presses and 39 frames | | **byte-identical** (3,721 bytes) |
| Instructions per frame, two runs | 12.9 M, 8.1 M | 7.7 M, 7.7 M |
| Peak memory | 6.73 MB | 6.75 MB |
| Bugs hit while writing | 1 (a name clash with the shared code's `nt`) | 0 |

**Unbounded history refused:** `everything = all of note` is rejected before any bytes are written: "keeps every note forever; memory would grow without limit. Say how many to keep."

**What this shows:** definitions cut the logic by 13× and compile to the same machine code, with no runtime cost. A memory leak becomes a build error.

**What it does not show yet:**
- The per-frame counts include the audio library's own threads and vary between runs, so they only show there's no large difference.
- The lowering covers just four rule shapes: an event, a value held for N ticks, a count, and the last N values. The memory game's timed melody playback isn't expressed yet.
- The lowering is a Python prototype; it still has to move into `yap.yap`.

**Review (Fable 5.5, 16 Dec 2026):** experiment 1 is closer to a macro than a language.
- `lower.py` hard-codes the piano's blocks, one event and two effects, and copies note data from the terminal piano.
- The matching 1,003 instructions follow by construction.
- "Proves bounded" is a pattern match on the words `all`, `every` and `each`, not a proof.

The real test is snake written as definitions with a general lowering, because the snake grows with the score.

## Physics benchmark: secondary motion

bench/physics.sh, Apple M5 Pro, nine interleaved runs after warmup. Same 2,000 x 600 steps, frozen SHA-256 trace for all implementations, timed summaries compared every run. Median elapsed ms (one / five processes): clang++ -O2 original 516.850 / 112.499, hardware sqrt 222.816 / 58.508, squared limits 122.058 / 31.963, Yap 97.416 / 24.484. Single-worker Yap range 96.833–98.829 vs squared limits 120.597–129.369. Worker counters are parent-only. Yap source 2215 tokens vs 2029 for the combined controls.

Not a compiler-only comparison. Yap uses exact floor root via binary64, squared-distance rejection, stable prefix reuse and sleeping once the braid reaches a fixed point under the stationary anchor. C++ tuned includes the first two but not the last two. Earlier before sleep: 121.182 ms Yap vs 118.864 ms tuned. No claim about general game speed. The writer merges bounds for constant initializers and all incoming less-than edges; other entries invalidate proof. See tests/ranges.sh.
