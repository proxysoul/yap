import json
import os
import resource
import statistics
import subprocess
import sys
import time

RUNS = int(os.environ.get("RUNS", "7"))
HERE = os.path.dirname(os.path.abspath(__file__))


def run(cmd):
    t0 = time.perf_counter()
    p = subprocess.run(cmd, cwd=HERE, capture_output=True, text=True)
    wall = time.perf_counter() - t0
    out = p.stdout.strip()
    return {"wall": wall, "out": out.splitlines()[-1] if out else p.stderr.strip()[-200:], "code": p.returncode}


def measured(cmd):
    before = resource.getrusage(resource.RUSAGE_CHILDREN)
    r = run(cmd)
    after = resource.getrusage(resource.RUSAGE_CHILDREN)
    r["cpu"] = (after.ru_utime - before.ru_utime) + (after.ru_stime - before.ru_stime)
    r["rss_mb"] = 0
    if os.path.exists("/usr/bin/time"):
        peak = subprocess.run(["/usr/bin/time", "-f", "%M"] + cmd, cwd=HERE, capture_output=True, text=True)
        last = peak.stderr.strip().splitlines()[-1] if peak.stderr.strip() else ""
        r["rss_mb"] = int(last) / 1024 if last.isdigit() else 0
    return r


def timed_build(cmd):
    r = run(cmd)
    if r["code"] != 0:
        raise SystemExit(f"build failed: {' '.join(cmd)}\n{r['out']}")
    return round(r["wall"], 3)


def main():
    builds = {}
    builds["yap"] = timed_build(["./yap-linux", "battle1.yap", "yap1", "linux"])
    for c in (8, 16):
        timed_build(["./yap-linux", f"battle{c}.yap", f"yap{c}", "linux"])
    builds["soa g++ -O2"] = timed_build(["g++", "-std=c++17", "-O2", "-pthread", "-o", "soa_gcc", "soa.cpp"])
    builds["soa clang++ -O2"] = timed_build(["clang++", "-std=c++17", "-O2", "-pthread", "-o", "soa_clang", "soa.cpp"])
    builds["entt g++ -O2"] = timed_build(["g++", "-std=c++20", "-O2", "-o", "entt_gcc", "entt.cpp"])
    builds["entt group g++ -O2"] = timed_build(["g++", "-std=c++20", "-O2", "-o", "enttg_gcc", "entt_group.cpp"])
    builds["flecs g++ -O2 (library)"] = timed_build(["gcc", "-O2", "-c", "flecs.c", "-o", "flecs.o"])
    builds["flecs g++ -O2 (program)"] = timed_build(["g++", "-std=c++17", "-O2", "-pthread", "-o", "flecs_gcc", "flecs.cpp", "flecs.o"])
    arms = [("Yap rules", 1, ["./yap1"]), ("Yap rules", 8, ["./yap8"]), ("Yap rules", 16, ["./yap16"]),
            ("C++ SoA, g++ -O2", 1, ["./soa_gcc", "1"]), ("C++ SoA, g++ -O2", 8, ["./soa_gcc", "8"]), ("C++ SoA, g++ -O2", 16, ["./soa_gcc", "16"]),
            ("C++ SoA, clang++ -O2", 1, ["./soa_clang", "1"]), ("C++ SoA, clang++ -O2", 8, ["./soa_clang", "8"]), ("C++ SoA, clang++ -O2", 16, ["./soa_clang", "16"]),
            ("C++ EnTT views, g++ -O2", 1, ["./entt_gcc"]), ("C++ EnTT group, g++ -O2", 1, ["./enttg_gcc"]),
            ("C++ flecs, g++ -O2", 1, ["./flecs_gcc", "1"]), ("C++ flecs, g++ -O2", 8, ["./flecs_gcc", "8"]), ("C++ flecs, g++ -O2", 16, ["./flecs_gcc", "16"])]
    sizes = {"Yap rules": os.path.getsize(os.path.join(HERE, "yap1")), "C++ SoA, g++ -O2": os.path.getsize(os.path.join(HERE, "soa_gcc")),
             "C++ SoA, clang++ -O2": os.path.getsize(os.path.join(HERE, "soa_clang")), "C++ EnTT views, g++ -O2": os.path.getsize(os.path.join(HERE, "entt_gcc")), "C++ EnTT group, g++ -O2": os.path.getsize(os.path.join(HERE, "enttg_gcc")),
             "C++ flecs, g++ -O2": os.path.getsize(os.path.join(HERE, "flecs_gcc"))}
    rows = []
    outs = set()
    for name, cores, cmd in arms:
        runs = [measured(cmd) for _ in range(RUNS)]
        outs.update(r["out"] for r in runs)
        walls = sorted(r["wall"] for r in runs)
        cpus = sorted(r["cpu"] for r in runs)
        rows.append({"arm": name, "cores": cores, "wall_ms": round(statistics.median(walls) * 1000, 1), "best_ms": round(walls[0] * 1000, 1),
                     "cpu_ms": round(statistics.median(cpus) * 1000, 1), "max_rss_mb": round(max(r["rss_mb"] for r in runs), 1), "binary_bytes": sizes[name]})
        print(json.dumps(rows[-1]), flush=True)
    result = {"machine": subprocess.run(["sh", "-c", "grep -m1 'model name' /proc/cpuinfo | cut -d: -f2; nproc; uname -r"], capture_output=True, text=True).stdout.split("\n"),
              "runs": RUNS, "outputs": sorted(outs), "builds_s": builds, "rows": rows}
    with open(os.path.join(HERE, "results.json"), "w") as f:
        json.dump(result, f, indent=1)
    print(json.dumps({"outputs": sorted(outs), "builds_s": builds}))


if __name__ == "__main__":
    main()
