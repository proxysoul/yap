<p align="center"><img src="docs/readme/hero.svg" width="100%" alt="yap: words in, machine code out. No compiler, no assembler, no linker, no runtime."></p>

<img src="docs/readme/title-rules.svg" width="100%" alt="new in 0.0.2: programs as tables and rules">

```
table spark 16384 x y vx vy life
shared world gravity floor

rule bounce tick spark: life > 0 && y >= world.floor * 256 && vy < 0x80000000 writes y vy
  y = world.floor * 256
  vy = 0 - vy * 5 / 8
```

```sh
./yap sparks.yap --rules spark bounce     # ask the program: every rule that mentions both words, with file:line
```

```
instead tick spark: life > 0 && y >= world.floor * 256 && vy < 0x80000000 writes y vy
  y = world.floor * 256
  vy = 0 - vy * 3 / 4
```

A rule says when it runs, which rows it runs on and everything it changes; the writer refuses a rule that changes anything else. `instead` replaces a rule by what it does, from the end of the program, without opening the file that holds it. `formula` shares an expression between rules, and `cores 8` splits each table rule that writes only its own rows across cores. All of it is written out as plain words, then machine code.

<table>
<tr>
<td width="50%"><a href="proof/sparks/sparks.mp4"><img src="docs/readme/shots/sparks.webp" width="100%" alt="Sparks: 16,384 particles written only in tables, rules and formulas"></a></td>
<td width="50%"><a href="proof/sparks/agents.mp4"><img src="docs/readme/shots/agents.webp" width="100%" alt="An agent changes Sparks three times with --rules and instead"></a></td>
</tr>
</table>

<p align="center"><img src="docs/readme/rules.svg" width="100%" alt="Agents change a 9,965-rule Yap program for less than the same program in C++; on a 262,144-unit battle Yap is 3x behind hand-written C++ on run time but builds in 2 ms into a 6.8 KB program"></p>

<p align="center"><sub><a href="experiments/rules/RESULTS.md">rules experiment, 180 agent runs</a> · <a href="experiments/battle/RESULTS.md">battle against C++, EnTT and flecs</a> · <a href="CHANGELOG.md">changelog</a></sub></p>

<img src="docs/readme/title-how.svg" width="100%" alt="how it works">
<p align="center"><img src="docs/readme/flow.svg" width="100%" alt="Each line of hello.yap becomes a fixed run of arm64 instructions, and the program runs"></p>

<img src="docs/readme/title-example.svg" width="100%" alt="a real program">
<p align="center"><img src="docs/readme/code.svg" width="100%" alt="rot13.yap is written, built into a 16 KB arm64 program and run"></p>

<img src="docs/readme/title-built.svg" width="100%" alt="built with yap">
<table>
<tr>
<td width="50%"><a href="proof/apps/orbit.mp4"><img src="docs/readme/shots/orbit.webp" width="100%" alt="A 3D marble game on Metal"></a></td>
<td width="50%"><a href="proof/windows/stones-dx12-window.mp4"><img src="docs/readme/shots/stones.webp" width="100%" alt="A DirectX 12 game on Windows"></a></td>
</tr>
<tr>
<td width="50%"><a href="proof/mac/hood-route.mp4"><img src="docs/readme/shots/hood.webp" width="100%" alt="Hood Raider, a third-person game on SceneKit"></a></td>
<td width="50%"><a href="proof/mac/fps.mp4"><img src="docs/readme/shots/fps.webp" width="100%" alt="A shooter"></a></td>
</tr>
<tr>
<td width="50%"><a href="proof/apps/term.mp4"><img src="docs/readme/shots/term.webp" width="100%" alt="A terminal emulator on a real PTY"></a></td>
<td width="50%"><a href="proof/apps/chat.mp4"><img src="docs/readme/shots/chat.webp" width="100%" alt="Chat over TLS"></a></td>
</tr>
<tr>
<td width="50%"><a href="proof/apps/studio.mp4"><img src="docs/readme/shots/studio.webp" width="100%" alt="An image editor with layers"></a></td>
<td width="50%"><a href="proof/firmware/console.mp4"><img src="docs/readme/shots/firmware.webp" width="100%" alt="RISC-V firmware booted in QEMU"></a></td>
</tr>
<tr>
<td width="50%"><a href="proof/mac/piano.mp4"><img src="docs/readme/shots/piano.webp" width="100%" alt="A piano with sound"></a></td>
<td width="50%"><a href="proof/gpu/dx12-flythrough.mp4"><img src="docs/readme/shots/flythrough.webp" width="100%" alt="A DirectX 12 scene of scanned rocks"></a></td>
</tr>
</table>

<img src="docs/readme/title-self.svg" width="100%" alt="it builds itself">
<p align="center"><img src="docs/readme/self.svg" width="100%" alt="Each of the four writers rebuilds itself and the other three, byte for byte"></p>

<img src="docs/readme/title-numbers.svg" width="100%" alt="measured">
<p align="center"><img src="docs/readme/numbers.svg" width="100%" alt="Yap beats clang -O2 and -O3 on the same physics on one core, and agents write fewer tokens in Yap than in C++ or JavaScript"></p>

<img src="docs/readme/title-start.svg" width="100%" alt="get started">

```sh
git clone https://github.com/proxysoul/yap.git && cd yap

./yap hello.yap hello && ./hello                 # macOS, Apple Silicon
./yap-linux hello.yap hello linux && ./hello     # Linux x86-64
./yap-linux-arm64 hello.yap hello linux-arm64    # Linux arm64
.\yap.exe hello.yap hello.exe windows             # Windows x86-64

./yap words                                      # every word, one line each
./yap example > count.yap                        # a whole program to copy
./play hood                                      # Hood Raider on the Mac
./prove.sh                                       # check every claim on this machine
```

<img src="docs/readme/title-docs.svg" width="100%" alt="go deeper">
<table>
<tr>
<td width="25%"><a href="docs/GUIDE.md"><img src="docs/readme/card-guide.svg" width="100%" alt="Guide: commands, the language, the layout of this repo"></a></td>
<td width="25%"><a href="docs/BLUEPRINT.md"><img src="docs/readme/card-words.svg" width="100%" alt="Words: every word, the memory map and the limits"></a></td>
<td width="25%"><a href="proof/INDEX.md"><img src="docs/readme/card-proof.svg" width="100%" alt="Proof: every claim with a file and a command"></a></td>
<td width="25%"><a href="CONTRIBUTING.md"><img src="docs/readme/card-contribute.svg" width="100%" alt="Contribute: change the writer, add programs"></a></td>
</tr>
</table>

<p align="center"><sub>v0.0.2 · <a href="CHANGELOG.md">changelog</a> · <a href="LICENSE">MIT license</a> · <a href="CONTRIBUTING.md">contributing</a> · <a href="CODE_OF_CONDUCT.md">code of conduct</a> · <a href="SECURITY.md">security</a> · <a href="assets/CREDITS.md">credits</a></sub></p>
