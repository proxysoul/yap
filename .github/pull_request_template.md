## What changes

## How it was checked

- [ ] `./prove.sh` passes (or `prove.ps1` on Windows)
- [ ] `sh tests/bytes.sh | diff tests/bytes.txt -` is empty, or `tests/bytes.txt` is updated and the reason is above
- [ ] writer changes: `sh tests/bootstrap.sh` reached a fixed point and the four writers are rebuilt
- [ ] no compiler, assembler, linker or runtime is added anywhere in the path
- [ ] new art, sound or data is original, CC0 or CC BY and credited in `assets/CREDITS.md`
