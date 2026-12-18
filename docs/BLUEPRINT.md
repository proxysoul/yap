# Yap blueprint

Each Yap word becomes a fixed run of Apple Silicon (ARM64) instruction bytes. `yap` writes those bytes, the memory map and the code signature into a finished macOS executable in one pass. It uses no assembler, linker, LLVM, WebAssembly, syntax tree or intermediate code.

`yap` is itself written in Yap (`yap.yap`, about 3.3k lines) and builds itself byte for byte. The `yap` binary in this folder is that self-built output. No Rust, C or other language is needed to build or rebuild it.

    ./yap snake.yap snake && ./snake        build and play
    ./yap yap.yap yap.new && cmp yap yap.new   rebuild the writer; identical bytes
    ./prove.sh                               run every check below

## Memory

All memory is fixed before the program starts. There is no heap, no allocation and no pointers in the language.

| Region | Address | Access | Contents |
| --- | --- | --- | --- |
| `__PAGEZERO` | `0` – `0x100000000` | none | Catches null accesses |
| `__TEXT` | `0x100000000` | read, execute | Header, then instructions from `0x100000400`, then text bytes |
| `__DATA` | right after `__TEXT` | read, write | Zero-filled at start. Register `x28` holds its address for the whole run. |
| `__LINKEDIT` | after `__DATA` | read | SHA-256 code signature |

Inside `__DATA`:

| Offset | Size | Use |
| --- | --- | --- |
| 0 | 4 | Random number state |
| 4 | 4 | Raw-terminal flag |
| 8 | 72 | Saved terminal settings |
| 80 | 72 | Raw terminal settings |
| 152 | 8 | Program arguments pointer |
| 160 | 4 | Argument count |
| 164 | 4 | Return-stack depth for `do` |
| 168 | 512 | Return stack, 64 entries |
| 688 | 4 each | `stash` slots in declaration order |
| next 16-byte boundary | as declared | `row` (4-byte cells) and `tape` (1-byte cells) blocks |

Every `row` and `tape` access is checked against its declared size. An out-of-bounds access, a return stack deeper than 64 or a `done` with nothing to return to restores the terminal, prints `yap: out of bounds, see the line with ./yap app.yap --debug out` and exits with code 70. All numbers are unsigned 32-bit and wrap.

## Words

A value can be a number (`42`, `0xFF`), a character (`'q`) or a `stash` name. A line starting with `--` is a comment.

| Word | Does |
| --- | --- |
| `stash n` · `row n size` · `tape n size` | Reserve a slot, a block of numbers or a block of bytes |
| `set a v` · `add` · `sub` · `mul` · `div` · `mod` | `a = v`, `a += v` and so on |
| `and` · `or` · `xor` · `shl` · `shr` · `ror` · `swap a` | Bit operations; `swap` reverses byte order |
| `add t a b` (any maths word with three parts) | `t = a + b` and so on, in one instruction when the values live in registers |
| `sar a n` · `abs a` · `sdiv a b` | Signed shift right, absolute value and signed divide, reading values as two's complement |
| `root a x` | Floor of the unsigned square root, via exact conversion to binary64 on ARM64 |
| `pick a x b op c` | `a = x` when `b op c` holds, without a jump |
| `team n id` · `meet` | Split into `n` workers on separate cores, each with its own copy of memory and `id` 0..n-1; `meet` ends the workers and waits for them. Only worker 0 continues |
| `grab a block i` · `drop block i v` | `a = block[i]` · `block[i] = v`, both bounds-checked |
| `push block at v` · `pack tape at v` | Append `v` (one cell, or 4 little-endian bytes) at `at`, then advance `at` |
| `vibe name` · `slide name` | Mark a place · jump to it |
| `do name` · `done` | Run the part starting at `vibe name` until `done`, then come back. Up to 64 deep. |
| `if a op b name` | Jump when the comparison holds: `=`, `!=`, `<`, `>=`, `>`, `<=` |
| `yap text` | Print a line |
| `ink tape at text` · `num tape at v` | Write text or a decimal number into a tape at slot `at`, then advance `at` |
| `copy tape at from start n` | Copy `n` bytes from another tape, then advance `at` |
| `spill tape n` | Write the first `n` bytes of a tape to the screen |
| `peep tape n got` | Read up to `n` waiting key bytes without blocking; the count goes into `got` |
| `nap ms` | Sleep |
| `raw` | Raw keyboard: no echo, no line buffering, Ctrl-C arrives as byte 3 |
| `seed` · `roll a n` | Seed from `/dev/urandom` · `a` = random number below `n` |
| `arg tape i got` | Copy argument `i` into a tape with a trailing zero byte; `got` is its length, or 0 when missing |
| `slurp tape name got` | Read the file named in tape `name`; `got` is the size, or 0xFFFFFFFF when it cannot be read |
| `dump tape n name ok` | Write the first `n` bytes to the file named in `name` (mode 755); `ok` is 1 or 0 |
| `amp` | Plug into the speakers: 22,050 Hz, 16-bit mono |
| `bump tape n` | Play the first `n` bytes of a tape as sound, cutting off whatever was playing (at most 32,768 bytes) |
| `window w h title` | Open a Mac window of `w`×`h` pixels with a title |
| `paint tape` | Show a tape as the window's pixels (4 bytes each: red, green, blue, unused); the tape must hold `w`×`h`×4 bytes |
| `feel ev a b` | Read one window event: `ev` 0 none, 1 key (`a` = character), 2 mouse down, 3 mouse up (`a`,`b` = x,y from the top left), 5 other, 9 window closed |
| `dip [code]` | Restore the terminal and exit |
| `yell tape n` | Like `spill`, but to stderr |
| `unpack a tape at` | `a` = the 4 little-endian bytes at `tape[at]` |
| `use file.yap` | Append another file once, relative to the entry file |
| `plug lib name.dll` | Windows: load a library; its handle goes in the 8-byte tape `lib` |
| `hook fn lib Name` | Windows: look up `Name` in `lib`, store the function in tape `fn` |
| `ring fn ret args…` | Windows: call `fn` with up to 13 arguments; `ret` gets the result (a stash gets 32 bits, a tape 64) |
| `poke obj slot ret args…` | Windows: call COM method number `slot` on the object held in tape `obj` |
| `aim tape.off value` | Windows: store a 64-bit value in a tape |

Arguments of `ring`, `poke` and `aim`: `42` or a stash name is a number, a tape name is its address, `tape.16` is that address plus 16, `*tape` is the 8-byte value stored in it, `%0x3F800000` passes float bits in a float register.

Text escapes are `\\e` (escape), `\\n` (newline), `\\s` (space), `\\0` and `\\\\`.

Every word writes the same instruction shapes each time; only the slot offsets, numbers and jump distances change.

## Rules

A program can also be tables, shared values and rules. The writer turns them into plain words before anything else, so they cost nothing at run time that the same words would not.

| Line | Does |
| --- | --- |
| `ticks n` | Run the tick rules n times |
| `table name rows col col ...` | A table: every column becomes a row of numbers `name_col` |
| `shared group value value ...` | Shared values, written `group.value` in rules |
| `rule name start\|tick\|end [table[: condition]] [writes names]` | A rule; its indented lines are its body |

A rule with a table runs once for every row of that table: the columns of the row are plain names, `id` is the row number and `now` the tick number. The condition after the colon decides which rows run the body. `writes` lists every column and shared value the rule changes, and the writer refuses a rule that changes anything else, so the first line of a rule is a complete account of what it touches. Rules of the same kind run in the order they appear. `tests/rules.yap` is a small example.

A rule is changed by saying what it does, not where it is. `instead` followed by a rule's head (everything after its name, writes in any order) and a new body replaces that rule in its place in the run order; `instead name head` replaces it by name. The newest `instead` wins, so a change can be written at the end of the entry file without opening the file that holds the rule. When nothing matches, the build lists the rules with the same time and table. `tests/instead.yap` replaces two rules of `tests/rules.yap` this way.

A rule can read and write any row of any table by number, as `cell.heat[i]`; such a column goes in `writes` when the rule changes it. `paint` takes a table column as the screen, one pixel per row, so a table of `width x height` rows is a framebuffer (`games/sparks/screen.yap`). `tests/tables.yap` shows row access.

`cores N` runs the program on N cores on macOS (Apple Silicon) and on Linux (x86-64 and arm64); Windows refuses it for now. The writer starts N-1 worker processes once; tables, shared values and the tick counter live in memory all of them share, and everything else stays private to each process. A table rule whose `writes` lists only its own columns, and whose body does no input, output or calls, is split by rows across the workers, so it gives the same result as on one core. Every other rule runs on the main process. The words behind it are `bond`/`unbond` (the shared region), `fence` and `parent`.

`formula name x y = expression` defines an expression that rules use as `name(a, b)`; the writer writes it out in place, so a formula costs nothing at run time and changing its line changes every rule that uses it. Formulas may use other formulas and shared values; `tests/formula.yap` shows both.

An `instead` also removes the rule it replaces from the program, so replacing a rule never leaves dead code behind.

`./yap program.yap --rules word word ...` prints every table, shared line and rule that mentions all the words, each under its `file:line`. Words match whole names, `value` also matches `group.value`, and a word with spaces matches that exact text.

Written out, a rule is a part with a loop over its rows: load the row's columns, test the condition, run the body, store the columns it writes. A driver at the top runs the start rules, the tick rules `ticks` times and then the end rules.

## The plug

A few words plug Yap into the operating system's own libraries, for things no program can do alone. Today that's sound (`amp`, `bump` through AudioToolbox) and a window (`window`, `paint`, `feel` through AppKit and CoreGraphics). The writer adds each library and its imported functions to the program file only when a word that needs it appears, so other programs stay byte-for-byte the same.

Programs never see a library pointer. The plug words hold the queue and buffers in a hidden part of memory, and `bump` checks its length against both the tape and the 32 KB buffer before copying. Calls keep Yap's memory register (`x28`) safe, because the system's calling rules make libraries preserve it.

## Linux on x86-64

`./yap snake.yap snake.elf linux` writes a static x86-64 ELF. Integer operations, branches, rows, tapes, calls, output, terminal input, raw mode, seed, roll and sleep support Snake on Ubuntu WSL. Graphics and the Mac-only extensions are not available.

## Windows on x86-64

`./yap app.yap app.exe windows` writes a PE file whose code calls kernel32, user32, gdi32 and winmm through its import table, plus `LoadLibraryA` and `GetProcAddress` for the plug words. `gpu/dx12.yap` and `gpu/vulkan.yap` drive DirectX 12 and Vulkan 1.3 this way.

## Limits

- The Mac target is the most complete. Windows and Linux cover the core words; Windows adds the plug words.
- The program makes system calls directly, and Apple does not promise those numbers stay fixed between macOS versions.
- macOS insists on its own loader (`dyld`) and `libSystem` to start a program, even though Yap code never calls them.
- No functions, signed numbers or floating point yet. The first 18 `stash` values live in CPU registers on the Mac; the rest stay in memory.
- A program can be up to 16 MB of source. Names and places are found through hash tables, so a program of 10,000 rules (45,000 lines in 106 files) builds in about 1.3 s on an M5 Pro.
- Past 384 KB of source, text addresses and bounds checks use a two-instruction long form that reaches the whole program; jumps that still cannot reach are refused when building.

## Proof

`prove.sh` checks the claim on any Apple Silicon Mac without trusting this folder's tools:

- `yap` rebuilds itself inside a macOS sandbox that forbids starting any other program, with an empty `PATH`. An assembler or linker could not run.
- The rebuilt writer is byte-identical to the shipped one, and rebuilds itself identically again.
- `hello`, `snake` and both test programs build to the same bytes every time and carry a valid signature. Apple's `otool` decodes every instruction.
- `hello` runs correctly, and an out-of-bounds write is caught.

## Where the first bytes came from

The self-hosted Mac writer SHA-256 is `9a63e28bee60c6ec3cfb1de07d11d71a538ad26ee03429310771ad71be62703e`. Run `./prove.sh` to verify the fixed point.
