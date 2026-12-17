<p align="center"><img src="docs/readme/hero.svg" width="100%" alt="yap: words in, machine code out. No compiler, no assembler, no linker, no runtime."></p>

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

<p align="center"><sub><a href="LICENSE">MIT license</a> · <a href="CONTRIBUTING.md">contributing</a> · <a href="CODE_OF_CONDUCT.md">code of conduct</a> · <a href="SECURITY.md">security</a> · <a href="assets/CREDITS.md">credits</a></sub></p>
