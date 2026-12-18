import json
import re
import shutil
import statistics
import subprocess
import sys
import time
from pathlib import Path

import world

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
OPT = "-std=c++17 -O2 -w -MMD -MP"


def measure(cmd, cwd, runs=1):
    out = []
    for _ in range(runs):
        t0 = time.perf_counter()
        p = subprocess.run(["/usr/bin/time", "-l"] + cmd, cwd=cwd, capture_output=True, text=True)
        wall = time.perf_counter() - t0
        err = p.stderr
        get = lambda key: int(re.search(r"(\d+)\s+" + key, err).group(1)) if re.search(r"(\d+)\s+" + key, err) else 0
        user = float(re.search(r"([\d.]+) user", err).group(1))
        sys_ = float(re.search(r"([\d.]+) sys", err).group(1))
        out.append({"wall": wall, "cpu": user + sys_, "rss": get("maximum resident set size"), "footprint": get("peak memory footprint"),
                    "instructions": get("instructions retired"), "cycles": get("cycles elapsed"), "stdout": p.stdout, "code": p.returncode})
    keep = sorted(out, key=lambda r: r["wall"])[len(out) // 2]
    return keep


def build(arm, folder, yap):
    if arm == "yap":
        shutil.copy2(yap, folder / "yap")
        return measure(["./yap", "world.yap", "world"], folder)
    shutil.rmtree(folder / "build", ignore_errors=True)
    srcs = sorted(p.name for p in folder.glob("*.cpp"))
    return measure(["clang++"] + OPT.split() + ["-o", "world"] + srcs, folder)


def main():
    size, ticks = int(sys.argv[1]), int(sys.argv[2])
    yap = Path(sys.argv[3]).resolve() if len(sys.argv) > 3 else REPO / "yap"
    root = Path("/tmp/yap-rules/perf") / f"{size}-{ticks}"
    spec = world.generate(size)
    spec["ticks"] = ticks
    rows = {}
    for arm, emit in (("yap", world.emit_yap), ("flat", world.emit_flat), ("conv", world.emit_conv)):
        emit(spec, root / arm)
        b = build(arm, root / arm, yap)
        r = measure(["./world"], root / arm, runs=7)
        rows[arm] = {"build_cpu_s": round(b["cpu"], 2), "build_peak_mb": round(b["rss"] / 1048576, 1), "run_ms": round(r["wall"] * 1000, 1),
                     "instructions": r["instructions"], "cycles": r["cycles"], "run_peak_kb": r["rss"] // 1024, "footprint_kb": r["footprint"] // 1024,
                     "binary_bytes": (root / arm / "world").stat().st_size, "output": r["stdout"]}
    same = len({v["output"] for v in rows.values()}) == 1
    for v in rows.values():
        del v["output"]
    result = {"behaviours": len(spec["rules"]), "ticks": ticks, "same_output": same, "arms": rows}
    print(json.dumps(result, indent=1))
    return result


if __name__ == "__main__":
    main()
