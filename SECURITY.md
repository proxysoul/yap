# Security

Yap writes machine code, so a bug in the writer can become a bug in every program it builds. Reports are welcome and taken seriously.

## What counts

- A program built by `yap` reads or writes memory outside its own rows, tapes and stack, and `tests/bytecheck.py` does not catch it.
- A source file makes the writer crash, hang, or write a program that does something the source does not say.
- The writers in the repository do not match what `yap.yap` builds (`./prove.sh` or `sh tests/bootstrap.sh` shows a difference).
- Anything in the proof, test or benchmark scripts that could run untrusted input with more rights than it needs.

## How to report

Use GitHub's private reporting form: the **Security** tab of this repository, then **Report a vulnerability**. Please include the smallest `.yap` file that shows the problem, the target (`mac`, `linux`, `linux-arm64` or `windows`), the writer's SHA-256 (`shasum -a 256 yap`) and what you expected.

Please do not open a public issue for a security problem. You will get an answer in the advisory thread, and the fix will credit you unless you ask otherwise.

## Supported versions

Only the writers on the `main` branch are supported. Every fix lands there with a new byte baseline in `tests/bytes.txt`.
