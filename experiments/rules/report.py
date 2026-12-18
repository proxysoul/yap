import json
import math
import random
import statistics
import sys
from pathlib import Path

import world

HERE = Path(__file__).resolve().parent
ARMS = ("yap", "flat", "conv", "ask", "form")
NAMES = {"yap": "Yap rules", "flat": "C++, rule-shaped", "conv": "C++, conventional", "ask": "Yap rules, ask + instead", "form": "Yap rules, ask + instead + formulas"}
COLORS = {"yap": "#e0533d", "flat": "#3d7be0", "conv": "#6b6b6b", "ask": "#18a058", "form": "#9b51e0"}
SIZES = (100, 1000, 10000)
TASKS = ("edit", "add", "bug", "shared")
COUNT = {s: len(world.generate(s)["rules"]) for s in SIZES}


def load(rounds):
    rows = []
    for r in rounds:
        for f in sorted((HERE / "logs" / r).glob("*.result.json")):
            rows.append(json.loads(f.read_text()))
    return rows


def cell(rows):
    if not rows:
        return None
    return {
        "runs": len(rows),
        "passed": sum(1 for r in rows if r["check"]["pass"]),
        "input": statistics.mean(r["input"] for r in rows),
        "output": statistics.mean(r["output"] for r in rows),
        "steps": statistics.mean(r["steps"] for r in rows),
        "cost": statistics.mean(r["cost"] for r in rows),
        "wall": statistics.mean(r["wall_s"] for r in rows),
        "changed": statistics.mean(r["check"].get("changed_lines", 0) for r in rows),
    }


def panel(series, key, title, fmt, x0, y0, w, h, labels=True):
    l, b, t, r = 64, 34, 26, 150 if labels else 18
    vals = [series[a][s][key] for a in ARMS for s in SIZES if series[a][s]]
    top = max(vals) * 1.15 if vals else 1
    xs = {s: x0 + l + 30 + i * (w - l - r - 60) / (len(SIZES) - 1) for i, s in enumerate(SIZES)}
    y = lambda v: y0 + h - b - (h - b - t) * v / top
    out = [f'<text x="{x0 + l}" y="{y0 + 16}" font-size="14" font-weight="bold">{title}</text>']
    for i in range(5):
        v = top * i / 4
        out.append(f'<line x1="{x0 + l}" x2="{x0 + w - r}" y1="{y(v):.1f}" y2="{y(v):.1f}" stroke="#e5e5e5"/><text x="{x0 + l - 6}" y="{y(v) + 4:.1f}" text-anchor="end" fill="#555">{fmt(v)}</text>')
    for s in SIZES:
        out.append(f'<text x="{xs[s]:.1f}" y="{y0 + h - b + 18}" text-anchor="middle" fill="#555">{COUNT[s]:,}</text>')
    for a in ARMS:
        pts = [(xs[s], y(series[a][s][key])) for s in SIZES if series[a][s]]
        out.append('<polyline fill="none" stroke="{}" stroke-width="2.5" points="{}"/>'.format(COLORS[a], " ".join(f"{x:.1f},{yy:.1f}" for x, yy in pts)))
        for x, yy in pts:
            out.append(f'<circle cx="{x:.1f}" cy="{yy:.1f}" r="4" fill="{COLORS[a]}"/>')
    if labels:
        ends = sorted(((series[a][SIZES[-1]][key], a) for a in ARMS if series[a][SIZES[-1]]), reverse=True)
        last = None
        for v, a in ends:
            ly = y(v) + 4
            if last is not None and ly < last + 16:
                ly = last + 16
            last = ly
            out.append(f'<text x="{xs[SIZES[-1]] + 10:.1f}" y="{ly:.1f}" fill="{COLORS[a]}">{NAMES[a]}</text>')
    return out


def frame(w, h, parts, note):
    head = [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {w} {h}" font-family="Helvetica, Arial, sans-serif" font-size="12">', f'<rect width="{w}" height="{h}" fill="white"/>']
    foot = [f'<text x="{w - 12}" y="{h - 8}" text-anchor="end" fill="#888" font-size="11">{note}</text>', "</svg>"]
    return "\n".join(head + parts + foot)


def svg(table, key, title, fmt, note):
    return frame(660, 320, panel(table, key, title, fmt, 0, 0, 660, 300), note)


def task_svg(by_task, note):
    parts = []
    w, h = 400, 250
    for i, t in enumerate(TASKS):
        series = {a: {s: by_task[a][s][t] for s in SIZES} for a in ARMS}
        parts += panel(series, "input", f"{t}: input tokens", lambda v: f"{v / 1000:.0f}k", (i % 2) * w, (i // 2) * h, w, h, labels=False)
    x = 64
    for a in ARMS:
        parts.append(f'<rect x="{x}" y="{2 * h + 4}" width="12" height="12" fill="{COLORS[a]}"/><text x="{x + 18}" y="{2 * h + 14}">{NAMES[a]}</text>')
        x += 170
    return frame(2 * w, 2 * h + 40, parts, note)


def paired(rows, tasks, mine, other, key):
    index = {(r["arm"], r["size"], r["task"], r["round"]): r for r in rows}
    logs = [math.log(index[(mine, s, t, n)][key] / index[(other, s, t, n)][key])
            for (a, s, t, n) in index if a == mine and t in tasks and (other, s, t, n) in index]
    if not logs:
        return None
    seen = statistics.mean(logs)
    rng = random.Random(7)
    extreme = sum(1 for _ in range(20000) if abs(statistics.mean(x * rng.choice((1, -1)) for x in logs)) >= abs(seen))
    return {"pairs": len(logs), "ratio": round(math.exp(seen), 3), "p": round((extreme + 1) / 20001, 4)}


def main():
    rounds = sys.argv[1].split(",")
    rows = load(rounds)
    table = {a: {s: cell([r for r in rows if r["arm"] == a and r["size"] == s]) for s in SIZES} for a in ARMS}
    by_task = {a: {s: {t: cell([r for r in rows if r["arm"] == a and r["size"] == s and r["task"] == t]) for t in TASKS} for s in SIZES} for a in ARMS}
    groups = {"all": TASKS, "edit, bug, shared": ("edit", "bug", "shared"), **{t: (t,) for t in TASKS}}
    pairs = (("yap", "conv"), ("yap", "flat"), ("ask", "conv"), ("ask", "yap"), ("form", "conv"), ("form", "ask"))
    tests = {name: {f"{m}/{o}": {key: paired(rows, tasks, m, o, key) for key in ("input", "steps", "cost")} for m, o in pairs} for name, tasks in groups.items()}
    (HERE / "results.json").write_text(json.dumps({"rounds": rounds, "runs": len(rows), "by_arm_size": table, "by_task": by_task, "paired": tests}, indent=1))
    note = f"Claude Haiku 5.5, {len(rows)} runs, rounds {', '.join(rounds)}; x axis: behaviours in the program"
    (HERE / "input-tokens.svg").write_text(svg(table, "input", "Input tokens per change (mean of 12)", lambda v: f"{v / 1000:.0f}k", note))
    (HERE / "cost.svg").write_text(svg(table, "cost", "Dollars per change (mean of 12)", lambda v: f"${v:.3f}", note))
    (HERE / "tasks.svg").write_text(task_svg(by_task, note))
    print("| Arm | Behaviours | Passed | Input tokens | Output tokens | Turns | Dollars | Wall s | Lines changed |")
    print("| --- | --- | --- | --- | --- | --- | --- | --- | --- |")
    for a in ARMS:
        for s in SIZES:
            c = table[a][s]
            if c:
                print(f"| {NAMES[a]} | {COUNT[s]:,} | {c['passed']}/{c['runs']} | {c['input']:,.0f} | {c['output']:,.0f} | {c['steps']:.1f} | {c['cost']:.4f} | {c['wall']:.0f} | {c['changed']:.1f} |")
    print()
    print("| Task | Behaviours | " + " | ".join(NAMES[a] for a in ARMS) + " |")
    print("| --- | --- | " + " | ".join("---" for _ in ARMS) + " |")
    for t in TASKS:
        for s in SIZES:
            parts = []
            for a in ARMS:
                c = by_task[a][s][t]
                parts.append("" if not c else f"{c['passed']}/{c['runs']}, {c['input'] / 1000:.0f}k in, {c['steps']:.1f} turns")
            print(f"| {t} | {COUNT[s]:,} | " + " | ".join(parts) + " |")
    print()
    print("| Tasks | " + " | ".join(f"{NAMES[m]} / {NAMES[o]}, input" for m, o in pairs) + " |")
    print("| --- |" + " --- |" * len(pairs))
    for name in groups:
        cells = []
        for m, o in pairs:
            c = tests[name][f"{m}/{o}"]["input"]
            cells.append("" if c is None else f"{c['ratio']:.2f}x (p = {c['p']})")
        print(f"| {name} | " + " | ".join(cells) + " |")
    print()
    print("| Arm | Turns, all tasks | Dollars, all tasks |")
    print("| --- | --- | --- |")
    for m, o in pairs:
        t, d = tests["all"][f"{m}/{o}"]["steps"], tests["all"][f"{m}/{o}"]["cost"]
        if t:
            print(f"| {NAMES[m]} / {NAMES[o]} | {t['ratio']:.2f}x (p = {t['p']}) | {d['ratio']:.2f}x (p = {d['p']}) |")


if __name__ == "__main__":
    main()
