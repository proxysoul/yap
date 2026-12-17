# Snake: Yap vs C++

Measured on an Apple M5 Pro running macOS 27.0.1. Raw numbers are in [bench/results.json](../bench/results.json). To reproduce, run `uv run --with tiktoken python3 bench/evaluate.py` from the repository root. These numbers were measured with an earlier writer; the current `yap` writes the same game logic with three extra start-up instructions.

Both games use the same rules, board, random number formula and screen bytes. C++ is built with `clang++ -std=c++20 -O2`.

## Same game

With the same fixed random seed, an automatic player drove both programs through a pseudo-terminal. The full screen output was byte-for-byte identical in all three cases:

| Case | Frames | Bytes of screen output | Ending |
| --- | --- | --- | --- |
| Automatic player, 400 frames | 400 | 465,119 | score 28, quit |
| Run into the wall | 12 | 12,393 | game over, score 0 |
| Quit after 5 frames | 5 | 5,177 | quit |

## Numbers

| | Yap | C++ `-O2` |
| --- | --- | --- |
| Source tokens (o200k_base) | 928 | 1,188 |
| Source lines | 168 | 121 |
| Program file | 16,629 bytes | 35,592 bytes |
| Machine code (`__text`) | 3,032 bytes | 5,604 bytes |
| Build time (median) | 9 ms (10 runs) | 743 ms (5 runs) |
| Time to first frame (median of 15) | 3.7 ms | 6.7 ms |
| Peak memory footprint after 200 frames | 1.38 MB | 1.52 MB |
| Instructions, start plus first frame | 10.8 M | 13.3 M |
| Instructions per later frame | 102 k | 107 k |

## What the numbers mean

- **Startup and memory** are mostly macOS's loader and system library, which both programs carry. The differences are real but small.
- **Instructions per frame** count the whole process, kernel work included. The terminal's handling of about 1.1 KB of output per frame dominates, so these say little about the quality of the game code itself.
- **The C++ version** builds its frame with `std::string`, the standard C++ way. A C version that writes into a fixed buffer would be smaller and faster.
- **Yap keeps every value in memory** and reloads it for each word. For heavy computation, `clang -O2` would win clearly; this game does too little work per frame to show that.
- **Yap needs more lines** (one word per line) but fewer tokens.
