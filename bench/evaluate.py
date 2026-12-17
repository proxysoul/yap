import json, re, statistics, subprocess, time
from pathlib import Path

import tiktoken

import play

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "target" / "bench"
OUT.mkdir(parents=True, exist_ok=True)
YAP = ROOT / "yap"


def run(*args):
    return subprocess.run(args, check=True, capture_output=True, text=True).stdout


def timed(*args):
    start = time.perf_counter()
    run(*args)
    return (time.perf_counter() - start) * 1000


def build():
    source = (ROOT / "games" / "snake.yap").read_text()
    fixed = OUT / "snake-fixed.yap"
    fixed.write_text(source.replace("seed\n", "", 1))
    builds = {
        "yap": [timed(YAP, ROOT / "games" / "snake.yap", OUT / "snake-yap") for _ in range(10)],
        "cpp": [timed("clang++", "-std=c++20", "-O2", ROOT / "bench" / "snake.cpp", "-o", OUT / "snake-cpp") for _ in range(5)],
    }
    run(YAP, fixed, OUT / "snake-yap-fixed")
    run("clang++", "-std=c++20", "-O2", "-DFIXED_SEED", ROOT / "bench" / "snake.cpp", "-o", OUT / "snake-cpp-fixed")
    return builds


def measured(binary, **options):
    r = play.play(["/usr/bin/time", "-l", str(binary)], **options)
    stats = {}
    for name, key in [("maximum resident set size", "rss"), ("peak memory footprint", "footprint"), ("instructions retired", "instructions")]:
        m = re.search(rf"(\d+)\s+{name}", r["stderr"])
        stats[key] = int(m.group(1)) if m else None
    m = re.search(r"([\d.]+) real\s+([\d.]+) user\s+([\d.]+) sys", r["stderr"])
    stats["cpu"] = float(m.group(2)) + float(m.group(3))
    return r, stats


def same(name, **options):
    a = play.play([str(OUT / "snake-yap-fixed")], **options)
    b = play.play([str(OUT / "snake-cpp-fixed")], **options)
    scores = re.findall(rb"score (\d+)", a["out"])
    return dict(case=name, identical=a["out"] == b["out"] and a["code"] == b["code"], frames=[a["frames"], b["frames"]], bytes=len(a["out"]), finalScore=int(scores[-1]) if scores else None, ending=a["out"].rsplit(b"\x1b[20;1H", 1)[-1].decode(errors="replace").strip())


def section(binary, name):
    for line in run("size", "-m", binary).splitlines():
        m = re.search(rf"Section {name}: (\d+)", line)
        if m:
            return int(m.group(1))


def spread(values):
    return dict(median=statistics.median(values), min=min(values), max=max(values), runs=len(values))


def main():
    builds = build()
    enc = tiktoken.get_encoding("o200k_base")
    sources = {"yap": ROOT / "games" / "snake.yap", "cpp": ROOT / "bench" / "snake.cpp"}
    result = {
        "machine": run("sysctl", "-n", "machdep.cpu.brand_string").strip() + ", macOS " + run("sw_vers", "-productVersion").strip(),
        "source": {k: dict(tokens=len(enc.encode_ordinary(p.read_text())), bytes=p.stat().st_size, lines=len(p.read_text().splitlines())) for k, p in sources.items()},
        "binary": {k: dict(file=(OUT / f"snake-{k}").stat().st_size, text=section(OUT / f"snake-{k}", "__text")) for k in sources},
        "buildMs": {k: spread(v) for k, v in builds.items()},
        "equivalence": [same("bot plays 400 frames", frames=400), same("runs into the wall", bot=False, frames=50), same("quits after 5 frames", bot=False, quit_after=5)],
    }
    startup, idle, busy = {}, {}, {}
    for k in sources:
        binary = OUT / f"snake-{k}-fixed"
        startup[k] = spread([play.play([str(binary)], bot=False, quit_after=1)["first"] * 1000 for _ in range(15)])
        one = [measured(binary, bot=False, quit_after=1)[1] for _ in range(5)]
        many = [measured(binary, frames=200)[1] for _ in range(3)]
        idle[k] = {key: spread([s[key] for s in one]) for key in one[0]}
        busy[k] = {key: spread([s[key] for s in many]) for key in many[0]}
        busy[k]["instructionsPerFrame"] = (busy[k]["instructions"]["median"] - idle[k]["instructions"]["median"]) / 199
    result.update(firstFrameMs=startup, oneFrame=idle, twoHundredFrames=busy)
    (ROOT / "bench" / "results.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
