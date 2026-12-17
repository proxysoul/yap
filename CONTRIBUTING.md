# Contributing

Yap has one rule: every byte of a program is written by `yap`. No compiler, assembler, linker, LLVM, engine or runtime in the path; the operating system's own libraries and GPU drivers are the only boundary. Changes that keep that rule and keep the proofs green are welcome.

Everyone taking part follows the [code of conduct](CODE_OF_CONDUCT.md). Security problems go through private reporting, never a public issue: see [SECURITY.md](SECURITY.md).

## How a change gets in

1. Open an issue first for anything bigger than a fix, so the direction is agreed before the work.
2. Fork, branch from `main`, and keep one topic per pull request.
3. Fill in the pull request checklist. CI runs `prove.sh` and the byte check on macOS, Linux x86-64 and Linux arm64, and `prove.ps1` on Windows; all of them must pass.
4. A maintainer reviews it. `main` only moves through reviewed pull requests with green checks, and merges are squashed so history stays one commit per change.

## Getting set up

You need a Mac with Apple Silicon, a Linux machine (x86-64 or arm64) or Windows x86-64. Nothing else is needed to build programs. The proof scripts use `python3`, `uv`, `ffmpeg` and, for firmware, `qemu-system-riscv32`.

```
./prove.sh                                    the writer claims on Mac or Linux
sh tests/bytes.sh | diff tests/bytes.txt -    every program, every target, same bytes as before
```

## Changing the writer

The writer is `yap.yap` (with `apple.yap` and `debug.yap`). It builds itself, so a change that alters emitted bytes needs three builds before it replaces the shipped writers:

1. Edit `yap.yap`.
2. `sh tests/bootstrap.sh` builds it three times, checks that builds two and three are identical, and replaces `yap`, `yap-linux`, `yap-linux-arm64` and `yap.exe`.
3. `./prove.sh` must pass.
4. `sh tests/bytes.sh | diff tests/bytes.txt -` shows which programs changed bytes. If a change is meant to alter output, update `tests/bytes.txt` in the same commit and say why.
5. For memory safety: `python3 tests/bytecheck.py <built Mac programs>` and `python3 tests/fuzz.py 11 400`.

`tests/hosts.sh` runs the proof on every machine you have: this Mac, Linux arm64 and x86-64 through Apple's `container`, and a Windows PC over ssh when `YAP_WIN` (like `you@pc`) and `YAP_WIN_HOME` (like `C:/Users/you`) are set. `YAP_SSH_OPTS` passes extra ssh options such as `-i key`.

## Adding programs

Programs live in `apps/`, `games/`, `gpu/` and `fw/`, one `.yap` file each, sharing modules with `use`. Add a line for each new one to `tests/bytes.txt` by rerunning `tests/bytes.sh`.

## Proof

Every claim in the docs points to a file in `proof/` and the command that makes it again, listed in [proof/INDEX.md](proof/INDEX.md). Recordings capture only the program's own window (`tests/record.py`). Agent benchmark logs pass through `bench/agent-tasks/scrub.py`, which removes local paths and user names.

## README visuals

The animated panels in `docs/readme/` are drawn from real data by `python3 docs/readme/make.py` (it builds `hello.yap` and `rot13.yap` and reads the proof files). The shot loops come from the proof videos: `uv run --with pillow python3 docs/readme/shots.py` (needs `ffmpeg` and `img2webp`).

## Assets

Only original work, CC0 or CC BY material goes into the repository, credited in [assets/CREDITS.md](assets/CREDITS.md). Anything else stays in `.play/`, which git ignores.

## License

By contributing you agree that your work is released under the [MIT license](LICENSE).
