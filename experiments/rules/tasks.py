import copy
import difflib
import json
import random
import shutil
import subprocess
import sys
from pathlib import Path

import world

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
ARMS = ("yap", "flat", "conv", "ask", "form")
SIZES = (100, 1000, 10000)
TASKS = ("edit", "add", "bug", "shared")
CONTEXT = ("This folder holds a simulation of a small economy: tables of entities (mills, mines, farms and more) and shared values "
           "(markets, banks, cities, grids). Every tick, behaviours update them; at the end the program prints every shared value "
           "and an audit checksum of all entities.")
HINT = {
    "yap": "The program is written in Yap rules; the reference is below. Build and run it with `sh run.sh`, which prints the final report.",
    "flat": "The program is written in C++. Build and run it with `sh run.sh`, which prints the final report.",
    "conv": "The program is written in C++. Build and run it with `sh run.sh`, which prints the final report.",
    "form": "The program is written in Yap rules; the reference is below. Build and run it with `sh run.sh`, which prints the final report. You do not need to read the program's files: ask `./yap world.yap --rules ...` and write your change at the end of world.yap, or change a formula line where it is.",
    "ask": "The program is written in Yap rules; the reference is below. Build and run it with `sh run.sh`, which prints the final report. You do not need to read the program's files: ask `./yap world.yap --rules ...` and write your change at the end of world.yap.",
}
CLOSE = "Change only what the task needs. When you are done, `sh run.sh` must build the program and print the new report."


def rule(spec, name):
    return next(r for r in spec["rules"] if r["name"] == name)


def value(e, row):
    k = e[0]
    if k == "num":
        return e[1]
    if k == "id":
        return row
    a, b = value(e[2], row), value(e[3], row)
    return {"+": a + b, "-": a - b, "*": a * b, "/": a // b, "%": a % b}[e[1]] & world.MASK


def report(spec):
    return {line.split(" ")[0]: int(line.split(" ")[1]) for line in world.model(spec)}


def make(spec, seed):
    rng = random.Random(seed)
    out = {}
    cools = [r for r in spec["rules"] if r["name"].startswith("cool")]
    r = rng.choice(cools)
    t, a, lim, d = r["table"], r["cond"][2][1], r["cond"][3][1], r["body"][0][2][1]
    goal = copy.deepcopy(spec)
    rule(goal, r["name"])["body"] = [("sub", ("col", a), ("num", d + 2))]
    out["edit"] = {"start": spec, "goal": goal,
                   "ask": f"For every {t} entity, while its {a} is above {lim} it drops by {d} each tick. Change that so it drops by {d + 2} each tick instead."}

    tables = [tb for tb in spec["tables"]]
    tb = rng.choice(tables)
    c = tb["cols"][3]
    setup = rule(spec, f"setup{tb['name']}")
    vals = sorted(value(st[2], row) for row in range(spec["rows"]) for st in setup["body"] if st[1] == ("col", c))
    x = vals[len(vals) // 2]
    goal = copy.deepcopy(spec)
    goal["groups"].append({"name": "tally", "vars": ["busy"], "file": "world"})
    last_tick = max(i for i, rr in enumerate(goal["rules"]) if rr["event"] == "tick")
    goal["rules"].insert(last_tick + 1, {"name": "busy", "event": "tick", "table": tb["name"], "cond": ("cmp", ">", ("col", c), ("num", x)),
                                         "writes": ["tally.busy"], "body": [("add", ("sh", "tally", "busy"), ("num", 1))], "file": tb["file"]})
    rule(goal, "report")["body"].append(("print", "tally.busy", ("sh", "tally", "busy")))
    out["add"] = {"start": spec, "goal": goal,
                  "ask": f"Add a new shared value named tally.busy that starts at 0. On every tick, for each {tb['name']} entity whose {c} is above {x}, add 1 to tally.busy. "
                         f"Print it in the final report as a line `tally.busy <value>`; the order of the report lines does not matter."}

    good = report(spec)
    ships = [r for r in spec["rules"] if r["name"].startswith("ship")]
    rng.shuffle(ships)
    for r in ships:
        g, v = r["body"][1][1][1], r["body"][1][1][2]
        d = r["body"][0][2][1]
        bugged = copy.deepcopy(spec)
        rule(bugged, r["name"])["body"][1] = ("add", ("sh", g, v), ("num", d + 1))
        bad = report(bugged)
        if bad[f"{g}.{v}"] != good[f"{g}.{v}"]:
            break
    out["bug"] = {"start": bugged, "goal": spec, "planted": r["name"],
                  "ask": f"The final report shows {g}.{v} {bad[f'{g}.{v}']} but it should be {good[f'{g}.{v}']}. One behaviour moves an amount from an entity column into {g}.{v} "
                         f"but adds a different amount to {g}.{v} than it takes from the column. Find it and fix it so the two amounts match."}

    uses = {}
    for r in spec["rules"]:
        for st in r["body"]:
            if st[0] == "add" and st[2][0] == "call":
                uses.setdefault(st[2][1], []).append(r["name"])
    names = sorted(h for h, u in uses.items() if len(u) == 4)
    h = world.helper_map(spec)[rng.choice(names)]
    goal = copy.deepcopy(spec)
    next(x for x in goal["helpers"] if x["name"] == h["name"])["div"] = h["div"] + 1
    out["shared"] = {"start": spec, "goal": goal, "uses": uses[h["name"]],
                     "ask": f"Several behaviours grow a column by the formula `x / {h['div']} + {h['add']}`, where x is another column of the same entity. "
                            f"Change that formula to `x / {h['div'] + 1} + {h['add']}` everywhere it is used."}
    return out


def emit(spec, arm, dest, yap):
    {"yap": world.emit_yap, "ask": world.emit_yap, "form": lambda s, d: world.emit_yap(s, d, formulas=True), "flat": world.emit_flat, "conv": world.emit_conv}[arm](spec, dest)
    if arm in ("yap", "ask", "form"):
        shutil.copy2(yap, Path(dest) / "yap")
    else:
        subprocess.run(["make", "-s", "-j8", "world"], cwd=dest, check=True, capture_output=True)
        (Path(dest) / "world").unlink()


def prompt(task, arm, card):
    text = f"{CONTEXT}\n\nTask: {task['ask']}\n\n{HINT[arm]} {CLOSE}"
    if arm == "yap":
        text += "\n\nYap rules reference:\n\n" + card
    if arm == "ask":
        text += "\n\nYap rules reference:\n\n" + card + "\n" + (HERE / "card-ask.txt").read_text()
    if arm == "form":
        text += "\n\nYap rules reference:\n\n" + card + "\n" + (HERE / "card-ask.txt").read_text() + "\n" + (HERE / "card-formula.txt").read_text()
    return text


def prepare(root, yap, sizes=SIZES, arms=ARMS):
    root = Path(root)
    card = (HERE / "card.txt").read_text()
    for size in sizes:
        spec = world.generate(size)
        made = make(spec, seed=size)
        for name, task in made.items():
            base = root / str(size) / name
            base.mkdir(parents=True, exist_ok=True)
            expected = sorted(world.model(task["goal"]))
            (base / "expected.txt").write_text("\n".join(expected) + "\n")
            meta = {k: v for k, v in task.items() if k not in ("start", "goal")}
            meta["rules"] = len(spec["rules"])
            (base / "task.json").write_text(json.dumps(meta, indent=1))
            for arm in arms:
                emit(task["start"], arm, base / arm, yap)
                (base / f"prompt-{arm}.txt").write_text(prompt(task, arm, card))
            print(size, name, "ready", flush=True)


def sources(folder):
    return {p.name: p.read_text(errors="replace") for p in Path(folder).iterdir() if p.suffix in (".yap", ".cpp", ".hpp") and p.is_file()}


def changed_lines(before, after):
    n = 0
    for name in set(before) | set(after):
        a = before.get(name, "").splitlines()
        b = after.get(name, "").splitlines()
        n += sum(1 for line in difflib.ndiff(a, b) if line[:2] in ("+ ", "- "))
    return n


def check(work, expected, start):
    (Path(work) / "world").unlink(missing_ok=True)
    p = subprocess.run(["sh", "run.sh"], cwd=work, capture_output=True, text=True, timeout=900)
    got = sorted(line for line in p.stdout.splitlines() if line.strip())
    want = [line for line in Path(expected).read_text().splitlines() if line.strip()]
    missing = [w for w in want if w not in got]
    extra = [g for g in got if g not in want]
    return {"pass": p.returncode == 0 and got == want, "exit": p.returncode, "missing": missing[:5], "extra": extra[:5],
            "stderr": p.stderr[-400:], "changed_lines": changed_lines(sources(start), sources(work))}


if __name__ == "__main__":
    sizes = tuple(int(x) for x in sys.argv[3].split(",")) if len(sys.argv) > 3 else SIZES
    arms = tuple(sys.argv[4].split(",")) if len(sys.argv) > 4 else ARMS
    prepare(sys.argv[1], sys.argv[2], sizes, arms)
