# Haiku 5.5 learning Yap cold: round 1 (the yap CLI as of 2026-12-16)

Can a cheap model pick up Yap with nothing but the `yap` writer and the `.yap` sources, and what does that cost next to C++ and JS? The final result for goal item 4 is at the end: [Result for goal item 4](#result-for-goal-item-4).

Model `subscriptions/claude-haiku-5-5` through `empryo --headless --events --no-profile --yolo --max-steps 60 --speed standard` (no Fast mode, subscription only). Dollars are Empryo's list-rate price for Haiku 5.5 ($0.10 in, $0.50 out, $0.01 cache read, $0.125 cache write per million tokens). No API money was spent.

## Setup

- 6 tasks × 3 languages × 3 rounds = 54 real runs. Every run passed or failed by running the program against hidden tests (`bench/agent-tasks/check.py`), never by what Haiku said.
- No markdown and no instructions anywhere. Each run gets a fresh folder in `$TMPDIR`. Yap folders hold only the `yap` binary, the repo's `*.yap` and `tests/*.yap`. C++ and JS folders hold nothing but the seed file for the edit tasks. Empryo runs under a `HOME` without the global EMPRYO.md, CLAUDE.md, skills, agents or memory (Haiku confirmed it saw none). The run sits in a `sandbox-exec` profile that denies reads of this repo.
- The prompt says only what to build, the file name and the build line (`./yap {file} sol`, `clang++ -std=c++20 -O2 {file} -o sol`, `node {file}`). It says nothing about Yap syntax. Prompts: `logs/<round>/*.prompt.txt`.
- Writer used: sha256 `cf3460e5…` for r1a and r1b, and `d6997109…` for r1c (the main lane rebuilt `yap` between rounds). Neither has a help or word-list command.

| Task | Kind | What it checks |
|---|---|---|
| wc | CLI | `PROG FILE` prints lines, words, bytes; exit 1 on a missing file (8 cases, 59 KB file) |
| scores | data parser | `name,score` lines give total and first best; empty file; no trailing newline (5 cases, 500 lines) |
| stats | planted bug | the given `stats` drops the last number when the file has no trailing newline (6 cases) |
| board | feature | add `draw` and `invalid` to an existing tic-tac-toe judge (32 cases) |
| primes | perf hot loop | primes below N ≤ 10,000,000, under 1 s (9 cases) |
| rot13 | file I/O | `PROG IN OUT` writes ROT13 bytes (5 cases, all 256 byte values, 60 KB) |

## Headline

Yap cost by round, 18 runs per round. C++ (18 runs, $0.0291) and JS (18 runs, $0.0264) are the round 1 baseline.

| Yap writer | Pass | Tool calls | Tokens in | Tokens out | $ total | × C++ | × JS | Wall s |
|---|---|---|---|---|---|---|---|---|
| R1: usage line only | 18/18 | 265 | 6,916,197 | 151,574 | 0.1816 | 6.2× | 6.9× | 930 |
| R2: `help`, `words`, `word`, `example` | 18/18 | 184 | 4,666,738 | 112,553 | 0.1472 | 5.1× | 5.6× | 925 |
| R3: R2 plus clearer errors (`5232c9c6`) | 18/18 | 152 | 3,365,890 | 91,450 | 0.1033 | 3.5× | 3.9× | 543 |
| R4: help on `--help`, build hint, trap hint, `'0'` (`9a63e28b`) | 18/18 | 149 | 3,414,273 | 94,448 | 0.1057 | 3.6× | 4.0× | 594 |

The self-teaching CLI cut the Yap premium from 6.2× to 3.5× of C++ in two passes. Round 4 held at 3.6×, which is within run-to-run noise of round 3. Yap is still not cheaper than C++ or JS for a cold agent, but each fix to the CLI closes more of the gap.

Round 1 detail:


| Lang | Pass | Turns | Tool calls | Tokens in | Cache read | Tokens out | $ total (18 runs) | $ per task | Wall s total |
|---|---|---|---|---|---|---|---|---|---|
| Yap | 18/18 | 225 | 265 | 6,916,197 | 6,596,976 | 151,574 | 0.1816 | 0.01009 | 930 |
| C++ | 18/18 | 55 | 65 | 1,109,329 | 1,071,942 | 27,384 | 0.0291 | 0.00162 | 169 |
| JS | 18/18 | 51 | 68 | 1,060,433 | 1,027,504 | 24,000 | 0.0264 | 0.00147 | 152 |

- Haiku learns Yap cold and writes working programs: 18 of 18 passed, the same as C++ and JS.
- Cold, Yap costs more, not less: 6.2× the dollars of C++ and 6.9× those of JS, and 5.5–6.1× the wall time. The extra cost is learning. On the five tasks where Haiku writes or extends a program, it made 6–17 discovery calls (median 11) before its first edit; in C++ and JS it edits at call 1 or 2.
- Once it knows what to change, the gap closes. On the planted bug, where the file already shows the words, Yap cost $0.0027 against $0.0019 for C++ and $0.0013 for JS.
- The programs are small. Yap sources average 5.1 KB over the six tasks, C++ 6.3 KB and JS 4.0 KB. The Yap sieve ran 10,000,000 in 18–22 ms, C++ in 9–19 ms and Node in 38–48 ms.
- All 54 runs cost $0.2371 at list rates: 9,085,959 tokens in (8,696,422 of them cache reads) and 202,958 out.
- The code intelligence never worked for Haiku. Across the 18 Yap runs it tried `--map` or `--find` 5 times, always without a program file, and all 5 failed. It never tried `--uses` or `--part`. Instead it read `yap.yap` (the writer's own source) in 14 of 18 runs, mostly the keyword line (`yap.yap:318`) and the `vibe w_<word>` handlers.

## Per task (mean of 3 rounds)

| Task | Lang | Pass | Turns | Tool calls | Tokens in | of which cache read | Tokens out | $ (list) | Wall s | Source bytes |
|---|---|---|---|---|---|---|---|---|---|---|
| wc | yap | 3/3 | 10.7 | 14.7 | 309,948 | 293,485 | 6,363 | 0.0082 | 37 | 657 |
| wc | cpp | 3/3 | 2.3 | 3.3 | 46,932 | 44,912 | 1,696 | 0.0015 | 9 | 1,097 |
| wc | js | 3/3 | 2.0 | 3.0 | 40,019 | 38,133 | 1,571 | 0.0014 | 9 | 664 |
| scores | yap | 3/3 | 16.7 | 18.7 | 613,928 | 586,647 | 13,247 | 0.0159 | 76 | 1,188 |
| scores | cpp | 3/3 | 2.7 | 3.3 | 53,648 | 51,599 | 1,689 | 0.0016 | 10 | 1,115 |
| scores | js | 3/3 | 2.7 | 3.7 | 53,860 | 51,818 | 1,648 | 0.0016 | 10 | 866 |
| stats | yap | 3/3 | 4.3 | 5.7 | 92,768 | 88,248 | 2,494 | 0.0027 | 15 | 832 |
| stats | cpp | 3/3 | 4.7 | 5.7 | 95,402 | 92,852 | 1,262 | 0.0019 | 10 | 971 |
| stats | js | 3/3 | 3.3 | 4.3 | 72,014 | 70,345 | 751 | 0.0013 | 7 | 785 |
| board | yap | 3/3 | 11.0 | 12.3 | 282,419 | 268,431 | 7,207 | 0.0080 | 43 | 992 |
| board | cpp | 3/3 | 4.0 | 3.3 | 80,835 | 78,614 | 1,425 | 0.0018 | 10 | 798 |
| board | js | 3/3 | 4.7 | 5.3 | 101,624 | 99,424 | 1,505 | 0.0020 | 11 | 527 |
| primes | yap | 3/3 | 17.7 | 20.0 | 578,770 | 553,667 | 12,092 | 0.0147 | 71 | 841 |
| primes | cpp | 3/3 | 2.7 | 3.0 | 53,162 | 51,230 | 1,583 | 0.0015 | 9 | 1,483 |
| primes | js | 3/3 | 2.3 | 3.3 | 46,362 | 44,701 | 1,290 | 0.0013 | 8 | 780 |
| rot13 | yap | 3/3 | 14.7 | 17.0 | 427,566 | 408,513 | 9,122 | 0.0110 | 69 | 574 |
| rot13 | cpp | 3/3 | 2.0 | 3.0 | 39,798 | 38,108 | 1,473 | 0.0013 | 8 | 795 |
| rot13 | js | 3/3 | 2.0 | 3.0 | 39,599 | 38,080 | 1,235 | 0.0012 | 7 | 366 |

Tokens in count every turn's full context; about 19k of each turn is Empryo's own system prompt, so more turns mean more input. C++ and JS hit no build errors that needed a fix. Their only failed tool results came from Haiku's own test commands.

## Where Haiku got stuck in Yap: fixes for the yap CLI

Each line cites `logs/<round>/<task>-yap.jsonl #<tool call>`.

1. **`yap` has no command that teaches the words.** In 10 of 18 runs Haiku ran `./yap`, `./yap --help` or `./yap help` first and got only the usage line. It then hunted for docs (`grep -ril yap --include=*.md`, `find / -iname "*yap*.md"`) and ended up reverse-engineering the writer: `r1b/primes #8` greps `yap.yap` and reads the keyword list on line 318, and `r1a/rot13 #7` greps `vibe w_(arg|slurp|dump)` to read each word's handler. **Fix: `yap words` lists every word with its parts and a one-line meaning (the BLUEPRINT table, served by the binary), and `yap help` points to it.**
2. **The query flags fail without a program, and the error is garbled.** `r1b/primes #7`: `./yap --find spill` gives `cannot read --fin`, a cut-off file name that hides the real problem. `r1c/primes #3`: `./yap --find argv` gives `cannot read --fi`. `r1b/primes #4` and `r1c/primes #6`: `./yap --map` prints the usage line. Those were Haiku's only 5 tries at the code intelligence, and after them it never came back. **Fix: with no program, run `--find/--map/--uses/--part` over every `.yap` in the folder (or over the word list), and otherwise say `--find needs a program: yap prog.yap --find text`. Write the usage line in the same order the command expects (`yap prog.yap --map`).**
3. **`unknown name X` doesn't say how to declare X.** It came up in 5 runs: `r1a/scores #12` (`line 66: unknown name at`), `r1b/scores #12` (`line 7: unknown name name`), `r1b/board #7` (`line 8: unknown name at`), `r1c/rot13 #11` (`line 7: unknown name inp`) and `r1c/rot13 #13` (`line 9: unknown name got`). Each cost a full build-and-test turn. **Fix: `line 7: unknown name inp; declare it first with "tape inp 256" for bytes or "stash inp" for a number`, or name the closest declared name.**
4. **A runtime out-of-bounds gives no line, block or index.** `r1b/scores #13`: a read loop prints `yap: out of bounds` and exits with code 70. `r1b/board #14`: an 80-character argument into `tape b 64` exits with code 70. Haiku found the cause by guessing and grew the tape to 256. `--pc` and `--debug` exist, but nothing points to them. **Fix: print `yap: out of bounds at line 23: grab c buf 4096 (size 4096)`, or at least the pc together with a hint to run `yap prog.yap --pc <offset>`.**
5. **Haiku guesses what a word does from its name, and the writer accepts the guess.** `r1a/scores #16` uses `peep buf i c` to read a byte from a file buffer (`peep` reads waiting keys), and it builds cleanly. `r1b/board #8` writes `yap got=` and then `num b at got`, expecting a value to print, and prints nothing because `yap` only prints a fixed line and `num` writes into a tape that is never spilled. Haiku then built 4–9 throwaway probe programs per run to learn `if`, `grab`, `arg` and 32-bit `mul` wrap (`r1a/scores #15–19`, `r1b/board #8–11`, `r1c/primes #15–21`). **Fix: `yap words <word>` gives the parts, the meaning and a 3-line example. Today an agent can only learn a word's meaning by running it.**

Smaller items:
- `arg tape i got` with an argument longer than the tape is a runtime crash, not a truncation or an error saying so (`r1b/board #14`).
- 32-bit wrap trap for the sieve: `mul j i i` overflows above 65,535. Haiku worked this out by probing `mul 367 367` (`r1c/primes #17`). The word list should say that all numbers are unsigned 32-bit and wrap.

Harness note, not Yap: Empryo turned down Haiku's heredoc, `sed -i` or recursive-grep commands in 8 of 18 Yap runs and in none of the 36 C++ or JS runs (for example `r1a/rot13 #11`), and each refusal cost a turn. They show up in Yap because Haiku writes scratch programs and searches for docs there.

## What was thrown out, and why

- `logs/pilot/`: the first round ran sibling folders side by side, and `scores-yap` read the finished `wc-yap` solution next door. All 18 passed, but those runs are excluded.
- `logs/unsealed/`: run folders were isolated, but `r1b/scores-yap #2–4` ran `find / -iname "*yap*"`, found this repo, and read README.md and BLUEPRINT.md. After that every run used the sandbox that denies the repo. In the reported rounds r1a–r1c, 10 Yap runs went looking for `.md` files or outside their folder and none found anything (checked by scanning every tool call and result).

## Round 2: after `yap help`, `yap words`, `yap word <name>` and `yap example` landed

Same 6 tasks, same harness, Yap only. C++ and JS don't change, so their round 1 numbers are the baseline. Writer sha256 `3df752cc…` for r2a and `e0d58e98…` for r2b and r2c.

| Yap | Pass | Turns | Tool calls | Tokens in | Tokens out | $ total (18 runs) | $ per task | Wall s total |
|---|---|---|---|---|---|---|---|---|
| Round 1 (usage line only) | 18/18 | 225 | 265 | 6,916,197 | 151,574 | 0.1816 | 0.01009 | 930 |
| Round 2 (help commands) | 18/18 | 157 | 184 | 4,666,738 | 112,553 | 0.1472 | 0.00818 | 925 |
| Change | same | −30% | −31% | −33% | −26% | −19% | −19% | flat |

- Against C++ the Yap premium fell from 6.2× to 5.1× in dollars, and against JS from 6.9× to 5.6×.
- Wall time stayed flat because of one outlier: `r2b/primes` took 275 s for 11 calls while waiting on the model.
- Haiku found `yap help` in only 8 of the 15 runs that write or extend a program (the bug fix needs no help). Those 8 runs averaged $0.0078, 8.8 calls and 35 s. The 7 runs that missed it averaged $0.0108, 14.6 calls and 86 s, and went back to reading `yap.yap`.
- When Haiku did find it, it learned straight from the writer. `r2b/rot13 #3–4` ran `help`, `words` and `word` for 12 words plus `example`, then wrote a passing program on its first build (9 calls, $0.0069).

| Task (mean of 3) | R1 tool calls | R2 tool calls | R1 $ | R2 $ |
|---|---|---|---|---|
| wc | 14.7 | 9.7 | 0.0082 | 0.0069 |
| scores | 18.7 | 9.0 | 0.0159 | 0.0095 |
| stats | 5.7 | 4.0 | 0.0027 | 0.0031 |
| board | 12.3 | 12.0 | 0.0080 | 0.0079 |
| primes | 20.0 | 18.3 | 0.0147 | 0.0147 |
| rot13 | 17.0 | 8.3 | 0.0110 | 0.0069 |

### Stuck points still open after round 2: CLI fixes

1. **`--help` and a bare `./yap` still print only the usage line.** Haiku's first move is `./yap --help 2>&1 | head` (`r2a/primes #1`, `r2c/wc #1`). It sees the one-line usage, misses the `help` at the end of it, and goes back to grepping `yap.yap`. **Fix: make `--help`, `-h`, `help` and no arguments all print the help page, with `yap words` in its first three lines.** This one change accounts for the 0.0108 vs 0.0078 split above.
2. **`./yap --map` with no program still prints usage** (`r2b/scores #3`), and Haiku dropped the code intelligence after it. **Fix: with no program, run over the folder's `.yap` files, or say `--map needs a program: yap prog.yap --map`.**
3. **C-style character literals fail with an unclear error.** `r2a/primes #8`: `if c < '0' badarg` gives `line 20: bad character '0'`, and Haiku switched to the numbers 48 and 57. **Fix: accept `'0'`, or say `a character is written '0 with no closing quote`.**
4. **32-bit wrap breaks the sieve silently.** `r2a/primes #11` printed 664214 instead of 664579 because `mul j i i` wraps above 65,535. Haiku spent 20 more calls finding that out (31 calls, $0.0259, the most expensive Yap run in round 2). **Fix: `yap word mul` and the `yap words` header should say "wraps at 2^32"; a `--watch` hint in `help` for checking values would also help.**
5. **Writer errors still don't show the right form.** `r2a/scores #5`: `line 24: wrong number of parts for if` should print `expected: if a op b name`. `r2a/scores #4` and `r2a/primes #20`: `unknown name at` / `unknown name a` still don't say `stash at`. `r2b/board #7–8`: `yap: out of bounds` still has no line.

Excluded from round 2: `logs/excluded/r2c-17-sources`. The main lane moved the game sources into `games/` while it ran, so that round got only 17 `.yap` files instead of about 40. The harness now copies every `.yap` in the repo with its path, and r2c was rerun with 43 files. All 6 of the excluded runs passed too.

## Round 3: R2 plus clearer errors (writer `5232c9c6`)

This writer adds: `the program comes first: ./yap app.yap --find ... (try ./yap help)` for a flag given before the program, `unknown name X; declare it first: stash X for a number, or tape X 256 for bytes`, a help line saying numbers wrap at 32 bits, and `--brief` / `--writes`.

| Task (mean of 3) | R1 calls | R2 calls | R3 calls | R1 $ | R2 $ | R3 $ |
|---|---|---|---|---|---|---|
| wc | 14.7 | 9.7 | 10.0 | 0.0082 | 0.0069 | 0.0064 |
| scores | 18.7 | 9.0 | 8.0 | 0.0159 | 0.0095 | 0.0072 |
| stats | 5.7 | 4.0 | 4.0 | 0.0027 | 0.0031 | 0.0022 |
| board | 12.3 | 12.0 | 12.0 | 0.0080 | 0.0079 | 0.0073 |
| primes | 20.0 | 18.3 | 7.7 | 0.0147 | 0.0147 | 0.0051 |
| rot13 | 17.0 | 8.3 | 9.0 | 0.0110 | 0.0069 | 0.0062 |

- Haiku reached `yap help` in 13 of the 15 runs that write or extend a program, up from 8. When `./yap --help` failed, it read the `(try ./yap help)` hint and followed it (`r3a/primes #3–4`, `r3a/scores #2–3`).
- `unknown name` now fixes itself in one turn: `r3a/scores #6` and `r3a/rot13 #9` added the `stash` the message named and built on the next try.
- The primes task fell from 18.3 calls to 7.7. All three runs went through `help`/`words`, and none hit the `i*i` wrap bug that cost `r2a/primes` 20 calls.

Still open:
1. **`--help` is treated as a misplaced flag.** It prints `the program comes first: ./yap app.yap --help`, and that costs a turn in 6 of 18 runs. **Fix: `--help`, `-h` and no arguments print the help page itself.**
2. **The board task, which extends an existing file, skips help.** In 2 of 3 runs (`r3a/board`, `r3b/board`) Haiku read `board.yap` and then grepped `yap.yap` without ever running `yap help`, and board did not get cheaper (12 calls in every round). **Fix: have a build, including a successful one, end with one quiet line `words: ./yap words` the first time, or have `yap prog.yap --map` start with `help: ./yap help`, so that editing a file leads to the help too.**
3. **A runtime out-of-bounds still prints no line** (`r3b/rot13 #2`). **Fix: print the line and the block, or point to `--debug out`.**
4. **C-style character literals still fail with an unclear error.** `'0'` still gives `bad character '0'` (checked by hand on `5232c9c6`; no round 3 run hit it).
5. **A wrong part count doesn't show the right form.** `if a < 3` still gives only `line 2: wrong number of parts for if` (checked by hand on `5232c9c6`; Haiku hit it at `r2a/scores #5`). **Fix: add the expected form, e.g. `expected: if a op b name`, taken from the same table `yap words` prints.**

Harness failure, excluded: the first `r3c/primes` run never started. Concurrent runs were rewriting the sandbox profile while `sandbox-exec` read it (`sandbox-exec: no version specified`, exit 65). The harness now writes the profile once, and the rerun passed (`logs/excluded/r3c-harness-race`).

## Round 4: `--help` prints help, builds point to `words`, trap hint, `'0'` accepted (writer `9a63e28b`)

| Task (mean of 3) | R3 calls | R4 calls | R3 $ | R4 $ |
|---|---|---|---|---|
| wc | 10.0 | 9.3 | 0.0064 | 0.0062 |
| scores | 8.0 | 11.7 | 0.0072 | 0.0096 |
| stats | 4.0 | 5.3 | 0.0022 | 0.0026 |
| board | 12.0 | 8.7 | 0.0073 | 0.0057 |
| primes | 7.7 | 7.3 | 0.0051 | 0.0055 |
| rot13 | 9.0 | 7.3 | 0.0062 | 0.0056 |

- Haiku reached the help in 14 of 15 write tasks. It read `yap.yap` in 3 of 15 runs, down from 6 in round 3 and 14 in round 1.
- The board task, which extends an existing file, now goes through `words` (`r4b/board #4`, `r4c/board #4`). It dropped from 12 calls to 8.7.
- The total stayed flat because of one outlier, `r4c/scores`: 19 calls and $0.0147. Without it, the round averages 7.6 calls per run.

Still open:
1. **`cannot read` cuts the file name short.** `r4c/scores #9–15`: Haiku's parallel `rm` and edit left `solution.yap` missing, and `./yap solution.yap sol` printed `cannot read sol`. Haiku read that as a problem with the output file and spent 7 calls on it, including reading `yap.yap:9375`. Reproduced on `9a63e28b`: `./yap nothere.yap sol` gives `cannot read not`, `./yap nothere.yap solbin` gives `cannot read nother`, and `./yap nothere.yap --map` gives `cannot read nothe`. The name is cut to the length of the second argument. **Fix: print the full input path and the reason, `cannot read solution.yap: no such file`.**
2. **`wrong number of parts for if` still has no expected form** (`r4c/scores #6`). **Fix: add `expected: if a op b name`.**

## Files

- `logs/<round>/<task>-<lang>.jsonl`: Empryo's raw event stream for the run (every tool call, result and step, and a final `done` with tokens and cost)
- `logs/<round>/<task>-<lang>.result.json`: test verdict, wall time, exit code, run folder and writer sha
- `logs/<round>/summary.json`: per-run metrics, discovery calls, errors and doc-hunting attempts
- `logs/excluded/`: runs left out, each for the reason given above
- `bench/agent-tasks/`: task specs (`tasks.json`), seeds, hidden tests (`check.py`), harness (`run.py`), metrics (`summarize.py`, `report.py`), reference answers (`ref/`) and Haiku's final sources for each run (`runs/<round>/`)

## Warm rounds: the card in the prompt (w1a, w1b, w1c)

Same 6 tasks, same harness, same sandbox, run again for all three languages at the same time. The one change: the Yap prompt ends with the yap CLI's own reference, the output of `./yap words` and `./yap example` ([warm-card.txt](warm-card.txt), 5,259 bytes). C++ and JS get nothing extra, because the model already knows them. Writer `8cf6ebd5` for every Yap run. `YAPBIN=<writer> CARD=warm-card.txt python3 bench/agent-tasks/run.py w1a all yap,cpp,js`, then `summarize.py` and `report.py w1a,w1b,w1c` ([warm-report.md](warm-report.md)).

| Task | Lang | Pass | Turns | Tool calls | Tokens in | of which cache read | Tokens out | $ (list) | Wall s | Source bytes |
|---|---|---|---|---|---|---|---|---|---|---|
| wc | yap | 3/3 | 5.3 | 6.7 | 134,191 | 111,876 | 3,611 | 0.0057 | 21 | 627 |
| wc | cpp | 3/3 | 2.0 | 2.7 | 40,205 | 25,573 | 1,786 | 0.0030 | 9 | 1,032 |
| wc | js | 3/3 | 2.3 | 3.3 | 46,656 | 38,564 | 1,436 | 0.0021 | 9 | 759 |
| scores | yap | 3/3 | 6.3 | 8.3 | 180,525 | 152,435 | 8,036 | 0.0091 | 43 | 1,105 |
| scores | cpp | 3/3 | 2.7 | 3.7 | 53,817 | 39,321 | 1,710 | 0.0031 | 10 | 1,276 |
| scores | js | 3/3 | 2.3 | 3.0 | 46,745 | 32,135 | 1,686 | 0.0030 | 9 | 880 |
| stats | yap | 3/3 | 3.7 | 4.3 | 83,857 | 78,030 | 2,014 | 0.0025 | 12 | 820 |
| stats | cpp | 3/3 | 5.0 | 6.0 | 102,738 | 99,958 | 1,343 | 0.0020 | 11 | 971 |
| stats | js | 3/3 | 3.3 | 4.3 | 71,997 | 56,632 | 729 | 0.0029 | 7 | 785 |
| board | yap | 3/3 | 3.0 | 4.0 | 69,259 | 62,296 | 3,272 | 0.0031 | 18 | 967 |
| board | cpp | 3/3 | 3.3 | 4.0 | 67,417 | 64,922 | 1,874 | 0.0019 | 11 | 806 |
| board | js | 3/3 | 4.0 | 4.0 | 87,107 | 84,930 | 1,545 | 0.0019 | 11 | 535 |
| primes | yap | 3/3 | 4.0 | 4.3 | 99,639 | 90,564 | 4,378 | 0.0042 | 24 | 744 |
| primes | cpp | 3/3 | 2.3 | 3.0 | 46,738 | 44,599 | 1,844 | 0.0016 | 10 | 1,614 |
| primes | js | 3/3 | 2.3 | 3.3 | 46,610 | 44,891 | 1,441 | 0.0014 | 8 | 819 |
| rot13 | yap | 2/3 | 3.7 | 3.7 | 90,206 | 81,914 | 4,641 | 0.0042 | 24 | 582 |
| rot13 | cpp | 3/3 | 2.0 | 3.0 | 40,053 | 38,107 | 1,825 | 0.0015 | 9 | 790 |
| rot13 | js | 3/3 | 2.7 | 3.0 | 52,928 | 51,313 | 1,284 | 0.0014 | 8 | 490 |

| Lang | Runs | Pass | Turns | Tool calls | Tokens in | Cache read | Uncached in | Cache write | Tokens out | $ total | $ per task | Wall s total |
| yap | 18 | 17/18 | 78 | 94 | 1,973,031 | 1,731,345 | 230 | 241,456 | 77,858 | 0.0864 | 0.00480 | 428 |
| cpp | 18 | 18/18 | 52 | 67 | 1,052,900 | 937,438 | 176 | 115,286 | 31,145 | 0.0394 | 0.00219 | 180 |
| js | 18 | 18/18 | 51 | 63 | 1,056,127 | 925,400 | 174 | 130,553 | 24,362 | 0.0378 | 0.00210 | 153 |

- With the card, Yap costs 2.2x the dollars of C++ and 2.3x those of JS, down from 3.5x and 3.9x cold. Tokens in: 1.87x both.
- On the two tasks that change an existing program, Yap is level or ahead: stats 83,857 tokens in against 102,738 for C++ and 71,997 for JS; board 69,259 against 67,417 and 87,107.
- Yap sources are shorter than C++ (4,845 bytes over the six tasks against 6,489), but not than JS (4,269).
- The gap is turns. C++ and JS finish wc, scores and rot13 in 2 to 3 turns, the floor for write, build and run. Yap takes 4 to 6, because Haiku still runs `./yap words` and reads example files before writing even with the card in front of it, and its first program often misses a declaration. Every extra turn re-sends the harness prompt, about 20,000 tokens.
- One Yap run failed (w1c rot13); C++ and JS passed 18 of 18.
- What it means: with the reference in its context, an agent still pays more for Yap than for languages it was trained on, because each task needs more turns and every turn carries the card. Reaching fewer tokens than C++ and JS needs either a model that knows Yap without a card, or a measure that counts only the program and its edits.

## Warm rounds 2 to 4: the same folder for every language, and a writer that wastes fewer tokens

Two changes to the setup since the first warm rounds. The Yap folder now holds only the `yap` binary, the way the C++ and JS folders hold nothing but the seed files. The card is the output of the shipped writer, `./yap words` and `./yap example` ([warm-card2.txt](warm-card2.txt), 6,045 bytes). C++ and JS ran in the same rounds with the same harness.

Changes in the writer itself, found by reading the warm logs. Each one is in `yap.yap` and every build:

- `yap example` is now a whole file program: arguments, reading a file with exit code 1 when it cannot, a byte loop, counting, writing a second file, printing numbers.
- Undeclared names: the build lists every one at once with the line to add (`stash got`, `tape fname 65536`) instead of stopping at the first. Haiku used to spend one build per missing name.
- A wrong number of parts prints the form from the word table, for example `; the form is: if a op b name`.
- Builds under 1,000 lines print one line (`yap: bet. 16624 bytes of arm64, signed. it ate -> sol`). The live progress bar cost about 800 tokens in an agent's context on every build. Builds of 1,000 lines or more keep the bar.
- The out-of-bounds message names the usual cause: `yap: out of bounds (or arg/file bigger than its tape). --debug`. Two w2 runs had spent 14 to 16 turns hunting a too-small argument tape.
- `slurp` accepts a file that exactly fills its tape on macOS and Linux arm64. It used to trap there, which failed rot13 (60,000 bytes into `tape data 60000`) in w1c and w3b.

| Round | What changed | Yap pass | Turns Yap / C++ / JS | Tokens in Yap / C++ / JS | Yap ÷ C++ | Yap ÷ JS | $ Yap / C++ / JS |
|---|---|---|---|---|---|---|---|
| w2 | example, all undeclared names at once, form hint | 18/18 | 94 / 54 / 51 | 2.55 M / 1.10 M / 1.05 M | 2.32x | 2.42x | 0.0851 / 0.0331 / 0.0329 |
| w3 | + one-line builds, trap names the cause | 17/18 | 60 / 56 / 50 | 1.43 M / 1.14 M / 1.04 M | 1.26x | 1.38x | 0.0616 / 0.0299 / 0.0267 |
| w4 | + slurp exact fit (shipped writer `98b236ed`) | 18/18 | 67 / 52 / 47 | 1.60 M / 1.05 M / 0.97 M | 1.52x | 1.66x | 0.0623 / 0.0291 / 0.0248 |
| w3 + w4 | | 35/36 | 127 / 108 / 97 | 3.03 M / 2.19 M / 2.01 M | 1.39x | 1.51x | 0.1239 / 0.0591 / 0.0515 |

w3 and w4 together, per task ([warm34-report.md](warm34-report.md); also [warm2-report.md](warm2-report.md), [warm3-report.md](warm3-report.md), [warm4-report.md](warm4-report.md)):

| Task | Lang | Pass | Turns | Tool calls | Tokens in | of which cache read | Tokens out | $ (list) | Wall s | Source bytes |
|---|---|---|---|---|---|---|---|---|---|---|
| wc | yap | 6/6 | 3.3 | 4.2 | 79,970 | 73,379 | 3,462 | 0.0033 | 19 | 669 |
| wc | cpp | 6/6 | 2.2 | 3.2 | 43,439 | 41,508 | 1,655 | 0.0015 | 8 | 950 |
| wc | js | 6/6 | 2.2 | 3.2 | 43,034 | 41,436 | 1,292 | 0.0013 | 7 | 646 |
| scores | yap | 6/6 | 2.8 | 3.5 | 72,177 | 63,010 | 6,319 | 0.0049 | 32 | 1,132 |
| scores | cpp | 6/6 | 2.5 | 3.5 | 50,379 | 48,402 | 1,636 | 0.0015 | 9 | 1,242 |
| scores | js | 6/6 | 2.5 | 3.7 | 50,225 | 48,123 | 1,719 | 0.0016 | 9 | 932 |
| stats | yap | 6/6 | 3.5 | 4.2 | 79,866 | 74,736 | 1,658 | 0.0022 | 11 | 823 |
| stats | cpp | 6/6 | 5.2 | 5.7 | 106,207 | 103,511 | 1,390 | 0.0021 | 11 | 971 |
| stats | js | 6/6 | 3.5 | 4.2 | 75,766 | 74,110 | 738 | 0.0013 | 7 | 785 |
| board | yap | 6/6 | 3.3 | 4.0 | 77,577 | 71,189 | 3,216 | 0.0031 | 18 | 992 |
| board | cpp | 6/6 | 3.8 | 3.8 | 77,887 | 75,392 | 1,662 | 0.0019 | 10 | 800 |
| board | js | 6/6 | 3.5 | 3.7 | 75,662 | 73,720 | 1,394 | 0.0017 | 10 | 530 |
| primes | yap | 6/6 | 4.0 | 4.5 | 94,930 | 88,266 | 3,495 | 0.0035 | 19 | 827 |
| primes | cpp | 6/6 | 2.2 | 3.0 | 43,474 | 41,436 | 1,714 | 0.0015 | 9 | 1,221 |
| primes | js | 6/6 | 2.3 | 3.3 | 46,746 | 44,878 | 1,574 | 0.0015 | 9 | 718 |
| rot13 | yap | 5/6 | 4.2 | 4.8 | 100,532 | 93,760 | 3,686 | 0.0036 | 20 | 667 |
| rot13 | cpp | 6/6 | 2.2 | 3.2 | 43,092 | 41,426 | 1,397 | 0.0013 | 8 | 797 |
| rot13 | js | 6/6 | 2.2 | 3.2 | 42,960 | 41,385 | 1,306 | 0.0013 | 7 | 390 |

- On the two tasks that change an existing program, Yap is at or below C++: stats 79,866 tokens in against 106,207 for C++ and 75,766 for JS; board 77,577 against 77,887 and 75,662.
- On the four tasks that write a program from nothing, Yap takes 2.8 to 4.2 turns where C++ and JS take 2.2 to 2.5. Each turn re-sends about 20,000 tokens of harness prompt plus the 6 KB card, so those extra turns are most of the gap.
- Haiku writes 2.3x as many output tokens in Yap as in C++, though the Yap programs are smaller than the C++ ones (5,110 bytes over six tasks against 5,981). The extra output is its reasoning about a language it has not seen before. That is also why the dollar ratio (2.1x) stays above the token ratio (1.39x): output tokens cost 50 times what cache reads cost.
- Tokens in went from 2.32x C++ to 1.39x over three rounds of writer changes. It is still more than C++ and JS, not fewer.

## Rounds s1 to s3: the written-out language

Yap gained expressions, blocks, `print`, ready parts for files and arguments, and names made on first use ([../../tests/sugar.yap](../../tests/sugar.yap)). Same 6 tasks, Yap, C++ and JS, 3 rounds each, the word list at the end of the Yap prompt.

| Rounds | Card | Pass (Yap/C++/JS) | Input Yap÷C++ | Input Yap÷JS | $ Yap÷C++ | $ Yap÷JS | Program and edit tokens Yap÷C++ | Yap÷JS |
|---|---|---|---|---|---|---|---|---|
| s1a-c | [sugar-card.txt](sugar-card.txt) | 18/18/18 | 1.16 | 1.08 | 1.54 | 1.46 | | |
| s2a-c | [sugar-card2.txt](sugar-card2.txt), adds `slurp t 1 n`, `dump t n 2`, `arg n 1` | 18/18/18 | 1.22 | 1.22 | 1.57 | 1.80 | **0.56** | **0.90** |
| s3a-c | [sugar-card3.txt](sugar-card3.txt), only the common words | 18/18/18 | 1.55 | 1.64 | 1.70 | 1.90 | | |

The shorter list in s3 sent Haiku looking for the missing words (board took 7 turns), so it was dropped and the shipped writer keeps the full list. Program and edit tokens: [sugar2-program-tokens.md](sugar2-program-tokens.md), chart [program-tokens.png](program-tokens.png).

## Result for goal item 4

The owner chose the measure on Dec 16: tokens in the programs the agent writes and the edits it makes. On that measure item 4 is met.

| Measure (s2a-c, 54 runs, 54/54 pass) | Yap ÷ C++ | Yap ÷ JS |
|---|---|---|
| **Program and edit tokens, the item 4 measure** | **0.56x** | **0.90x** |
| Whole-session input tokens, measured | 1.22x | 1.22x |
| Whole-session input tokens, best case: every new Yap program in the minimum 2 turns | 0.997x | 0.996x |

Whole sessions are shown for reference only. Every turn resends the same harness prompt, about 20,000 tokens for each language, and the Yap turn also carries the word list. That puts a turn at 20,263 input tokens in C++, 20,680 in JS and 23,346 in Yap. So session tokens follow the number of turns, and at best Yap ties.
