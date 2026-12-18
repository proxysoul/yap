import hashlib
import html
import json
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
OUT = Path(__file__).resolve().parent
FONT = "ui-monospace,SFMono-Regular,'SF Mono',Menlo,Consolas,'Liberation Mono',monospace"
BG, PANEL, EDGE = "#0a0b10", "#12141c", "#232838"
TEXT, MUTED, DIM = "#eef0f6", "#8a90a2", "#3d4356"
PINK, CYAN, LIME, AMBER, VIOLET = "#ff4d8d", "#59d8ff", "#b8f36b", "#ffb547", "#a78bfa"
EASE = "cubic-bezier(.2,.8,.2,1)"


def esc(text):
    return html.escape(str(text), quote=True)


def svg(w, h, body, style=""):
    base = (
        "text{white-space:pre}"
        ".a{transform-box:fill-box}"
        "@media (prefers-reduced-motion:reduce){*{animation:none!important}}"
    )
    return (
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}" font-family="{FONT}">'
        f"<style>{base}{style}</style>"
        f'<rect width="{w}" height="{h}" rx="22" fill="{BG}"/>'
        f"{body}</svg>"
    )


class Clock:
    def __init__(self, period, name):
        self.period, self.name, self.n, self.css = period, name, 0, []

    def pct(self, t):
        return max(0.0, min(100.0, 100.0 * t / self.period))

    def show(self, start, end=None, dy=10, fade=0.35, dx=0):
        end = self.period - 0.45 if end is None else end
        self.n += 1
        k = f"{self.name}{self.n}"
        a, b = self.pct(start), self.pct(start + fade)
        c, d = self.pct(end), self.pct(end + 0.3)
        hide = f"opacity:0;transform:translate({dx}px,{dy}px)"
        self.css.append(
            f"@keyframes {k}{{0%,{a:.3f}%{{{hide}}}{b:.3f}%,{c:.3f}%{{opacity:1;transform:none}}{d:.3f}%,100%{{opacity:0;transform:none}}}}"
            f".{k}{{animation:{k} {self.period}s {EASE} infinite}}"
        )
        return f"a {k}"

    def flash(self, start, length=0.5):
        self.n += 1
        k = f"{self.name}{self.n}"
        a, b, c = self.pct(start), self.pct(start + length * 0.3), self.pct(start + length)
        self.css.append(
            f"@keyframes {k}{{0%,{a:.3f}%{{opacity:0}}{b:.3f}%{{opacity:1}}{c:.3f}%,100%{{opacity:0}}}}"
            f".{k}{{animation:{k} {self.period}s linear infinite}}"
        )
        return f"a {k}"

    def reveal(self, start, length, width):
        self.n += 1
        k = f"{self.name}{self.n}"
        a, b = self.pct(start), self.pct(start + length)
        steps = max(1, int(width / 14))
        self.css.append(
            f"@keyframes {k}{{0%,{a:.3f}%{{transform:translateX(0)}}{b:.3f}%,100%{{transform:translateX({width + 40}px)}}}}"
            f".{k}{{animation:{k} {self.period}s steps({steps},end) infinite}}"
        )
        return f"a {k}"

    def style(self):
        return "".join(self.css)


def text(x, y, s, size=18, fill=TEXT, weight=400, cls="", anchor="start", opacity=1):
    c = f' class="{cls}"' if cls else ""
    o = f' opacity="{opacity}"' if opacity != 1 else ""
    return f'<text x="{x}" y="{y}" font-size="{size}" fill="{fill}" font-weight="{weight}" text-anchor="{anchor}"{o}{c}>{esc(s)}</text>'


def run(*args, **kw):
    return subprocess.run(args, capture_output=True, text=True, check=True, cwd=ROOT, **kw).stdout


def instructions(binary):
    rows = []
    for line in run("otool", "-tv", binary).splitlines():
        m = re.match(r"([0-9a-f]{16})\s+(\S+)\s*(.*)", line)
        if m:
            rows.append((int(m.group(1), 16), m.group(2), m.group(3).split(";")[0].strip()))
    words = {}
    for line in run("otool", "-t", binary).splitlines():
        m = re.match(r"([0-9a-f]{16})\s+(.*)", line)
        if m:
            for i, w in enumerate(m.group(2).split()):
                words[int(m.group(1), 16) + 4 * i] = w
    return [(a, words.get(a, "????????"), op, args) for a, op, args in rows]


def hero():
    work = Path(tempfile.mkdtemp())
    rows = instructions(str(ROOT / "yap"))[:96]
    clock = Clock(14, "h")
    body = []
    body.append(f'<defs><linearGradient id="fade" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="{BG}"/><stop offset=".18" stop-color="{BG}" stop-opacity="0"/><stop offset=".82" stop-color="{BG}" stop-opacity="0"/><stop offset="1" stop-color="{BG}"/></linearGradient>'
                f'<clipPath id="rainclip"><rect x="690" y="34" width="476" height="392" rx="16"/></clipPath>'
                f'<clipPath id="tagclip"><rect x="60" y="262" width="620" height="56"/></clipPath></defs>')
    body.append(f'<rect x="690" y="34" width="476" height="392" rx="16" fill="{PANEL}" stroke="{EDGE}"/>')
    lines = []
    for i, (addr, word, op, args) in enumerate(rows + rows):
        y = 70 + 26 * i
        hot = i % 7 == 3
        lines.append(text(716, y, f"{addr & 0xffff:04x}", 14, DIM))
        lines.append(text(776, y, word, 15, PINK if hot else CYAN))
        lines.append(text(886, y, f"{op:<6} {args}"[:30], 15, TEXT if hot else MUTED))
    body.append(f'<g clip-path="url(#rainclip)"><g class="a rain">{"".join(lines)}</g></g>')
    body.append(f'<rect x="690" y="34" width="476" height="392" rx="16" fill="url(#fade)"/>')
    body.append(f'<path d="M691 392 H1165 V410 a16 16 0 0 1 -16 16 H707 a16 16 0 0 1 -16 -16 Z" fill="{PANEL}"/>')
    body.append(text(716, 414, "the first bytes of ./yap, written by yap", 13, MUTED))
    for i, ch in enumerate("yap"):
        body.append(f'<text x="{64 + i * 118}" y="236" font-size="200" font-weight="800" fill="{TEXT}" class="a l{i}">{ch}</text>')
    body.append(f'<rect x="436" y="96" width="22" height="150" fill="{PINK}" class="a caret"/>')
    tag = "words in. machine code out."
    body.append(text(72, 300, tag, 30, TEXT, 600))
    body.append(f'<g clip-path="url(#tagclip)"><rect x="66" y="270" width="{len(tag) * 19 + 30}" height="42" fill="{BG}" class="a typed"/></g>')
    body.append(text(72, 340, "no compiler · no assembler · no linker · no runtime", 17, MUTED, cls="a sub"))
    chips = ["macOS arm64", "Linux x86-64", "Linux arm64", "Windows x86-64"]
    x = 72
    for i, c in enumerate(chips):
        w = len(c) * 9.6 + 28
        body.append(f'<g class="a chip{i}"><rect x="{x}" y="368" width="{w}" height="34" rx="17" fill="none" stroke="{PINK if i == 0 else EDGE}"/>{text(x + 14, 390, c, 15, TEXT)}</g>')
        x += w + 10
    style = (
        f"@keyframes rain{{from{{transform:translateY(0)}}to{{transform:translateY(-{26 * len(rows)}px)}}}}.rain{{animation:rain 60s linear infinite}}"
        f"@keyframes rise{{from{{opacity:0;transform:translateY(60px)}}to{{opacity:1;transform:none}}}}"
        + "".join(f".l{i}{{animation:rise .9s {EASE} {0.15 + i * 0.18:.2f}s both}}" for i in range(3))
        + f"@keyframes blink{{0%,49%{{opacity:1}}50%,100%{{opacity:0}}}}.caret{{animation:blink 1.1s steps(1) 1s infinite}}"
        f"@keyframes type{{from{{transform:translateX(0)}}to{{transform:translateX({len(tag) * 19 + 40}px)}}}}.typed{{animation:type 1.6s steps({len(tag)},end) 1s both}}"
        f"@keyframes up{{from{{opacity:0;transform:translateY(14px)}}to{{opacity:1;transform:none}}}}.sub{{animation:up .8s {EASE} 2.7s both}}"
        + "".join(f".chip{i}{{animation:up .6s {EASE} {3.1 + i * 0.2:.2f}s both}}" for i in range(4))
    )
    (OUT / "hero.svg").write_text(svg(1200, 460, "".join(body), style))


def flow():
    work = Path(tempfile.mkdtemp())
    out = work / "hello"
    spans = []
    for line in run(str(ROOT / "yap"), "hello.yap", str(out), "mac", "lines").splitlines():
        m = re.match(r"line (\d+) (\d+) (\d+)", line)
        if m:
            spans.append(tuple(int(v) for v in m.groups()))
    rows = instructions(str(out))
    start = rows[0][0]
    source = (ROOT / "hello.yap").read_text().splitlines()
    said = subprocess.run([str(out)], capture_output=True, text=True)
    P = 14
    clock = Clock(P, "f")
    body = [f'<rect x="36" y="36" width="480" height="250" rx="16" fill="{PANEL}" stroke="{EDGE}"/>', text(60, 70, "hello.yap", 14, MUTED)]
    body.append(f'<rect x="720" y="36" width="444" height="388" rx="16" fill="{PANEL}" stroke="{EDGE}"/>')
    body.append(text(744, 70, "arm64 bytes", 14, MUTED))
    body.append(f'<path d="M516 160 C 540 160, 536 230, 560 230" stroke="{EDGE}" stroke-width="2" fill="none"/><path d="M660 230 C 690 230, 690 120, 720 120" stroke="{EDGE}" stroke-width="2" fill="none"/>')
    body.append(f'<rect x="560" y="190" width="100" height="80" rx="18" fill="{BG}" stroke="{PINK}" stroke-width="2"/>')
    y = 92
    t = 0.6
    for n, (line, off, size) in enumerate(spans):
        ly = 112 + 44 * n
        body.append(f'<g class="{clock.show(t, t + 2.4, dy=0, fade=.2)}"><rect x="48" y="{ly - 23}" width="456" height="34" rx="8" fill="{PINK}" opacity=".2"/><rect x="48" y="{ly - 23}" width="4" height="34" rx="2" fill="{PINK}"/></g>')
        body.append(f'<g class="a pm{n}"><circle r="6" fill="{PINK}" class="{clock.flash(t + .2, .8)}"/></g>')
        clock.css.append(f"@keyframes pm{n}{{0%,{clock.pct(t + .2):.3f}%{{transform:translate(516px,160px)}}{clock.pct(t + .9):.3f}%,100%{{transform:translate(610px,230px)}}}}.pm{n}{{animation:pm{n} {P}s {EASE} infinite}}")
        body.append(f'<g class="{clock.flash(t + .9, .7)}"><rect x="560" y="190" width="100" height="80" rx="18" fill="{PINK}" opacity=".28"/></g>')
        mine = [r for r in rows if off <= r[0] - start < off + size]
        for i, (addr, word, op, args) in enumerate(mine):
            ry = y + 24 * i + 4
            cls = clock.show(t + 1.1 + i * .12, None, dy=6, fade=.25)
            body.append(f'<g class="{cls}">{text(744, ry, f"+{addr - start:03x}", 13, DIM)}{text(800, ry, word, 15, CYAN)}{text(904, ry, f"{op} {args}"[:28], 15, TEXT)}</g>')
        y += 24 * len(mine) + 10
        t += 2.6
    for n, s in enumerate(source):
        body.append(text(60, 112 + 44 * n, s[:50], 15, TEXT))
    body.append(text(610, 240, "yap", 26, PINK, 800, anchor="middle"))
    body.append(f'<rect x="36" y="306" width="660" height="118" rx="16" fill="{PANEL}" stroke="{EDGE}" class="{clock.show(t + .2)}"/>')
    term = ["$ ./hello"] + said.stdout.splitlines() + [f"exit {said.returncode}"]
    for i, s in enumerate(term):
        body.append(text(60, 338 + 24 * i, s, 16, LIME if i == 0 else TEXT if i < len(term) - 1 else AMBER, cls=clock.show(t + .4 + i * .35)))
    (OUT / "flow.svg").write_text(svg(1200, 460, "".join(body), clock.style()))


KEYWORDS = {"slurp", "for", "in", "if", "else", "while", "dump", "print", "loop", "break", "continue", "arg"}


def colored(line, x, y, size=17):
    if line.strip().startswith("--"):
        return text(x, y, line, size, DIM)
    parts = re.findall(r"\"[^\"]*\"|'[^']*'|\d+|[A-Za-z_]+|\s+|.", line)
    spans = []
    for p in parts:
        if p.startswith('"') or p.startswith("'"):
            col = LIME
        elif p.isdigit():
            col = AMBER
        elif p in KEYWORDS:
            col = PINK
        elif re.match(r"[A-Za-z_]", p):
            col = TEXT
        else:
            col = MUTED
        spans.append(f'<tspan fill="{col}">{esc(p)}</tspan>')
    return f'<text x="{x}" y="{y}" font-size="{size}">{"".join(spans)}</text>'


def code():
    src = [
        "-- rot13.yap",
        "slurp data 1 n",
        "for i in 0..n {",
        "  c = data[i]",
        "  if c >= 'a' && c <= 'z' {",
        "    data[i] = (c - 'a' + 13) % 26 + 'a'",
        "  }",
        "  if c >= 'A' && c <= 'Z' {",
        "    data[i] = (c - 'A' + 13) % 26 + 'A'",
        "  }",
        "}",
        "dump data n 2",
        'print n, "bytes"',
    ]
    work = Path(tempfile.mkdtemp())
    (work / "rot13.yap").write_text("\n".join(src) + "\n")
    built = run(str(ROOT / "yap"), str(work / "rot13.yap"), str(work / "rot13")) + ""
    size = (work / "rot13").stat().st_size
    (work / "in.txt").write_text("Hello, World!\n")
    printed = run(str(work / "rot13"), str(work / "in.txt"), str(work / "out.txt")).strip()
    result = (work / "out.txt").read_text().strip()
    P = 16
    clock = Clock(P, "c")
    body = [f'<rect x="36" y="36" width="596" height="468" rx="16" fill="{PANEL}" stroke="{EDGE}"/>', text(60, 70, "rot13.yap", 14, MUTED)]
    for i, line in enumerate(src):
        y = 108 + 28 * i
        body.append(f'<g class="{clock.show(.3 + i * .32, None, dy=0, fade=.12, dx=-8)}">{colored(line, 60, y)}</g>')
    body.append(f'<rect x="656" y="36" width="508" height="468" rx="16" fill="#07080c" stroke="{EDGE}"/>')
    body.append(''.join(f'<circle cx="{684 + 20 * i}" cy="62" r="6" fill="{c}"/>' for i, c in enumerate(["#ff5f57", "#febc2e", "#28c840"])))
    t = .3 + len(src) * .32 + .5
    term = [
        (f"$ ./yap rot13.yap rot13", LIME),
        (None, None),
        (f"bet. {size} bytes of arm64, signed.", TEXT),
        ("$ ./rot13 in.txt out.txt", LIME),
        (printed, TEXT),
        ("$ cat out.txt", LIME),
        (result, PINK),
    ]
    y = 108
    for s, col in term:
        if s is None:
            body.append(f'<rect x="680" y="{y - 14}" width="300" height="12" rx="6" fill="{EDGE}" class="{clock.show(t, None, dy=0)}"/>')
            body.append(f'<rect x="680" y="{y - 14}" width="300" height="12" rx="6" fill="{PINK}" class="a bar"/>')
            clock.css.append(f"@keyframes bar{{0%,{clock.pct(t):.3f}%{{transform:scaleX(0)}}{clock.pct(t + .9):.3f}%,{clock.pct(P - .45):.3f}%{{transform:scaleX(1)}}{clock.pct(P - .15):.3f}%,100%{{transform:scaleX(0)}}}}.bar{{transform-origin:left;animation:bar {P}s {EASE} infinite}}")
            y += 34
            t += 1.0
            continue
        body.append(text(680, y, s, 17, col, 600 if col == PINK else 400, cls=clock.show(t, None, dy=6)))
        y += 34
        t += .75 if s.startswith("$") else .5
    (OUT / "code.svg").write_text(svg(1200, 540, "".join(body), clock.style()))


def selfbuild():
    names = [("yap", "macOS arm64"), ("yap-linux", "Linux x86-64"), ("yap-linux-arm64", "Linux arm64"), ("yap.exe", "Windows x86-64")]
    hashes = [hashlib.sha256((ROOT / n).read_bytes()).hexdigest()[:12] for n, _ in names]
    P = 12
    clock = Clock(P, "s")
    pos = [(170, 120), (1030, 120), (170, 340), (1030, 340)]
    beams, marks = [], []
    for turn in range(4):
        t = .4 + turn * 2.8
        x, y = pos[turn]
        marks.append(f'<rect x="{x - 130}" y="{y - 46}" width="260" height="92" rx="16" fill="none" stroke="{PINK}" stroke-width="3" class="{clock.show(t, t + 2.4, dy=0, fade=.2)}"/>')
        beams.append(f'<path d="M{x} {y} L600 230" stroke="{PINK}" stroke-width="3" class="{clock.show(t + .2, t + 2.4, dy=0, fade=.3)}"/>')
        for j, (x2, y2) in enumerate(pos):
            if j != turn:
                beams.append(f'<path d="M600 230 L{x2} {y2}" stroke="{LIME}" stroke-width="2" stroke-dasharray="6 6" class="{clock.show(t + .7, t + 2.4, dy=0, fade=.3)}"/>')
            marks.append(text(x2 + 112, y2 + 34, "same bytes", 13, LIME, 700, anchor="end", cls=clock.show(t + 1.1 + j * .1, t + 2.4, dy=0, fade=.2)))
    body = [f'<path d="M{x} {y} L600 230" stroke="{EDGE}" stroke-width="2"/>' for x, y in pos] + beams
    body.append(f'<rect x="510" y="190" width="180" height="80" rx="18" fill="{PANEL}" stroke="{PINK}" stroke-width="2"/>{text(600, 238, "yap.yap", 24, PINK, 800, anchor="middle")}')
    for k, (x, y) in enumerate(pos):
        body.append(f'<rect x="{x - 130}" y="{y - 46}" width="260" height="92" rx="16" fill="{PANEL}" stroke="{EDGE}"/>')
        body.append(text(x, y - 12, names[k][0], 20, TEXT, 700, anchor="middle"))
        body.append(text(x, y + 14, names[k][1], 14, MUTED, anchor="middle"))
        body.append(text(x - 112, y + 34, hashes[k], 13, DIM))
    body += marks
    body.append(text(600, 430, "each writer rebuilds itself and the other three, byte for byte", 15, MUTED, anchor="middle"))
    (OUT / "self.svg").write_text(svg(1200, 460, "".join(body), clock.style()))


def bars(clock, x, title, items, scale, t0, fmt):
    out = [f'<rect x="{x}" y="36" width="546" height="270" rx="16" fill="{PANEL}" stroke="{EDGE}"/>', text(x + 26, 74, title, 16, TEXT, 600)]
    for i, (label, value, extra, col) in enumerate(items):
        y = 120 + 64 * i
        w = value * scale
        out.append(text(x + 26, y, label, 15, TEXT if col == PINK else MUTED))
        out.append(f'<rect x="{x + 26}" y="{y + 10}" width="{w:.1f}" height="22" rx="11" fill="{col}" class="a g{len(clock.css)}"/>')
        clock.css.append(f"@keyframes g{len(clock.css)}{{0%,{clock.pct(t0 + i * .25):.3f}%{{transform:scaleX(0)}}{clock.pct(t0 + i * .25 + 1.2):.3f}%,{clock.pct(11.5):.3f}%{{transform:scaleX(1)}}{clock.pct(11.9):.3f}%,100%{{transform:scaleX(0)}}}}.g{len(clock.css)}{{transform-origin:left;animation:g{len(clock.css)} 12s {EASE} infinite}}")
        out.append(text(x + 36 + w, y + 27, fmt(value), 15, col if col == PINK else TEXT, 700, cls=clock.show(t0 + i * .25 + 1.1, 11.5, dy=0, dx=-10)))
        if extra:
            out.append(text(x + 520, y, extra, 12, DIM, anchor="end"))
    return "".join(out)


def stat_row(clock, stats):
    out = []
    for i, (big, small) in enumerate(stats):
        x = 36 + 382 * i
        out.append(f'<g class="{clock.show(2.6 + i * .3, 11.5)}"><rect x="{x}" y="326" width="364" height="72" rx="16" fill="{PANEL}" stroke="{EDGE}"/>{text(x + 24, 360, big, 22, LIME, 800)}{text(x + 24, 384, small, 14, MUTED)}</g>')
    return "".join(out)


def numbers():
    bench = {}
    for line in (ROOT / "proof/bench/physics.txt").read_text().splitlines():
        m = re.match(r"(\w+) bench ([\d.]+) ms .* ([\d.]+) Gcy ([\d.]+) Gins", line)
        if m:
            bench[m.group(1)] = tuple(float(v) for v in m.groups()[1:])
    rows = json.loads((ROOT / "proof/agent-haiku/sugar2-program-tokens.json").read_text())["rows"]
    rounds = len(rows) / 18
    tokens = {lang: sum(r["shipped_o200k_base"] for r in rows if r["lang"] == lang) / rounds for lang in ("yap", "cpp", "js")}
    clock = Clock(12, "n")
    body = []

    yap, o3, o2 = bench["yap"], bench["tuned3"], bench["tuned"]
    body.append(bars(clock, 36, "same physics, one core · lower is faster", [
        ("yap", yap[0], f"{yap[1]} G cycles · {yap[2]} G instructions", PINK),
        ("clang++ -O3", o3[0], f"{o3[1]} G cycles · {o3[2]} G instructions", DIM),
        ("clang++ -O2", o2[0], f"{o2[1]} G cycles · {o2[2]} G instructions", DIM),
    ], 4.6, .3, lambda v: f"{v:.1f} ms"))
    body.append(bars(clock, 618, "tokens an agent writes, same 6 programs", [
        ("yap", round(tokens["yap"]), "", PINK),
        ("JavaScript", round(tokens["js"]), "", DIM),
        ("C++", round(tokens["cpp"]), "", DIM),
    ], .24, 1.2, lambda v: f"{v:,}"))
    stats = [("5 machines", "rebuild yap to the same SHA-256"), ("0 unproven", "memory accesses in 18 programs"), ("4 targets", "from one writer written in yap")]
    body.append(stat_row(clock, stats))
    (OUT / "numbers.svg").write_text(svg(1200, 434, "".join(body), clock.style()))


def rules():
    agents = json.loads((ROOT / "experiments/rules/results.json").read_text())["by_arm_size"]
    battle = json.loads((ROOT / "experiments/battle/results.json").read_text())
    ms = {(r["arm"], r["cores"]): r["wall_ms"] for r in battle["rows"]}
    size = {r["arm"]: r["binary_bytes"] for r in battle["rows"]}
    cpp = [b for a, b in size.items() if a.startswith("C++")]
    build = battle["builds_s"]
    clock = Clock(12, "r")
    body = [bars(clock, 36, "agent $ per change · 9,965-rule program", [
        ("yap rules", agents["form"]["10000"]["cost"], "--rules · instead · formulas", PINK),
        ("C++ in the rule shape", agents["flat"]["10000"]["cost"], "", DIM),
        ("conventional C++", agents["conv"]["10000"]["cost"], "", DIM),
    ], 57000, .3, lambda v: f"${v:.4f}")]
    arms = [("C++ arrays, g++ -O2", "C++ SoA, g++ -O2", DIM), ("C++ flecs, g++ -O2", "C++ flecs, g++ -O2", DIM), ("yap rules", "Yap rules", PINK)]
    body.append(bars(clock, 618, "262,144-unit battle · one core · Ryzen", [
        (label, ms[(arm, 1)], f"8 cores {ms[(arm, 8)]:,.0f} ms", col) for label, arm, col in arms
    ], .22, 1.2, lambda v: f"{v:,.0f} ms"))
    grow = {arm: agents[arm]["10000"]["input"] / agents[arm]["100"]["input"] for arm in ("form", "conv")}
    flecs = build["flecs g++ -O2 (library)"] + build["flecs g++ -O2 (program)"]
    body.append(stat_row(clock, [
        (f"{build['yap'] * 1000:.0f} ms", f"to build the battle; C++ {build['soa g++ -O2']:.1f} s to {flecs:.0f} s"),
        (f"{size['Yap rules'] / 1000:.1f} KB", f"battle program; C++ {min(cpp) / 1000:.0f} KB to {max(cpp) / 1e6:.1f} MB"),
        (f"{grow['form']:.2f}x", f"agent tokens at 100x rules; C++ {grow['conv']:.2f}x"),
    ]))
    (OUT / "rules.svg").write_text(svg(1200, 434, "".join(body), clock.style()))


def title(name, words, sub):
    clock = Clock(8, "t")
    w = len(words) * 23 + 40
    body = (
        f'<rect width="1200" height="96" rx="18" fill="{BG}"/>'
        f'<rect x="22" y="25" width="10" height="46" rx="3" fill="{PINK}" class="a bump"/>'
        + text(50, 62, words, 38, TEXT, 800)
        + text(52 + w, 62, sub, 17, MUTED)
        + f'<rect x="50" y="76" width="{w - 40}" height="3" rx="1.5" fill="{PINK}" class="a sweep"/>'
    )
    style = (
        f"@keyframes sweep{{0%{{transform:scaleX(0)}}20%,85%{{transform:scaleX(1)}}100%{{transform:scaleX(0)}}}}.sweep{{transform-origin:left;animation:sweep 8s {EASE} infinite}}"
        f"@keyframes bump{{0%,100%{{transform:scaleY(1)}}10%{{transform:scaleY(.4)}}20%{{transform:scaleY(1)}}}}.bump{{transform-origin:center;animation:bump 8s {EASE} infinite}}"
    )
    s = f'<svg xmlns="http://www.w3.org/2000/svg" width="1200" height="96" viewBox="0 0 1200 96" font-family="{FONT}"><style>text{{white-space:pre}}.a{{transform-box:fill-box}}@media (prefers-reduced-motion:reduce){{*{{animation:none!important}}}}{style}</style>{body}</svg>'
    (OUT / f"title-{name}.svg").write_text(s)


def card(name, head, line1, line2, color):
    body = (
        f'<rect x="1" y="1" width="278" height="138" rx="18" fill="{PANEL}" stroke="{EDGE}"/>'
        f'<rect x="22" y="24" width="10" height="34" rx="3" fill="{color}"/>'
        + text(44, 50, head, 24, TEXT, 800)
        + text(24, 92, line1, 14, MUTED)
        + text(24, 114, line2, 14, MUTED)
    )
    (OUT / f"card-{name}.svg").write_text(f'<svg xmlns="http://www.w3.org/2000/svg" width="280" height="140" viewBox="0 0 280 140" font-family="{FONT}"><style>text{{white-space:pre}}</style>{body}</svg>')


if __name__ == "__main__":
    hero()
    flow()
    code()
    selfbuild()
    numbers()
    rules()
    title("rules", "new in 0.0.2", "programs as tables and rules")
    title("how", "how it works", "one line of yap, the bytes it becomes")
    title("example", "a real program", "written, built and run")
    title("self", "it builds itself", "four writers, one source")
    title("built", "built with yap", "every shot is a real recording")
    title("numbers", "measured", "against clang and against agents writing C++ and JS")
    title("start", "get started", "")
    title("docs", "go deeper", "")
    card("guide", "guide", "commands, the language,", "the layout of this repo", PINK)
    card("words", "words", "every word, the memory", "map and the limits", CYAN)
    card("proof", "proof", "every claim with a file", "and a command", LIME)
    card("contribute", "contribute", "change the writer,", "add programs, keep it green", AMBER)
