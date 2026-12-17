import json
import statistics
import sys
from pathlib import Path

HERE = Path(__file__).parent.resolve()
LOGS = HERE.parent.parent / "proof" / "agent-haiku" / "logs"
ROUNDS = sys.argv[1].split(",")
TASKS = ["wc", "scores", "stats", "board", "primes", "rot13"]
LANGS = sys.argv[2].split(",") if len(sys.argv) > 2 else ["yap", "cpp", "js"]


def source_size(r, task, lang):
    ext = {"yap": "yap", "cpp": "cpp", "js": "js"}[lang]
    name = ("stats" if task == "stats" else "board" if task == "board" else "solution") + "." + ext
    f = HERE / "runs" / r / f"{task}-{lang}" / name
    return len(f.read_bytes()) if f.exists() else 0


rows = {}
for r in ROUNDS:
    for x in json.loads((LOGS / r / "summary.json").read_text()):
        x["src"] = source_size(r, x["task"], x["lang"])
        rows.setdefault((x["task"], x["lang"]), []).append(x)

m = lambda xs, k: statistics.mean(x[k] for x in xs)
print("| Task | Lang | Pass | Turns | Tool calls | Tokens in | of which cache read | Tokens out | $ (list) | Wall s | Source bytes |")
print("|---|---|---|---|---|---|---|---|---|---|---|")
for t in TASKS:
    for l in LANGS:
        xs = rows[(t, l)]
        print(f"| {t} | {l} | {sum(x['pass'] for x in xs)}/{len(xs)} | {m(xs,'steps'):.1f} | {m(xs,'tool_calls'):.1f} | {m(xs,'input'):,.0f} | {m(xs,'cacheRead'):,.0f} | {m(xs,'output'):,.0f} | {m(xs,'cost'):.4f} | {m(xs,'wall_s'):.0f} | {m(xs,'src'):,.0f} |")
print()
print("| Lang | Runs | Pass | Turns | Tool calls | Tokens in | Cache read | Uncached in | Cache write | Tokens out | $ total | $ per task | Wall s total |")
print("|---|---|---|---|---|---|---|---|---|---|---|---|---|")
tot = {}
for l in LANGS:
    xs = [x for (t, ll), v in rows.items() if ll == l for x in v]
    s = lambda k: sum(x[k] for x in xs)
    unc = s("input") - s("cacheRead") - s("cacheWrite")
    tot[l] = {k: s(k) for k in ("input", "cacheRead", "cacheWrite", "output", "cost", "wall_s", "steps", "tool_calls")}
    print(f"| {l} | {len(xs)} | {sum(x['pass'] for x in xs)}/{len(xs)} | {s('steps')} | {s('tool_calls')} | {s('input'):,} | {s('cacheRead'):,} | {unc:,} | {s('cacheWrite'):,} | {s('output'):,} | {s('cost'):.4f} | {s('cost')/len(xs):.5f} | {s('wall_s'):.0f} |")
print()
for l in [x for x in ("cpp", "js") if x in tot]:
    print(f"yap/{l}: tokens in x{tot['yap']['input']/tot[l]['input']:.2f}, out x{tot['yap']['output']/tot[l]['output']:.2f}, $ x{tot['yap']['cost']/tot[l]['cost']:.2f}, wall x{tot['yap']['wall_s']/tot[l]['wall_s']:.2f}, calls x{tot['yap']['tool_calls']/tot[l]['tool_calls']:.2f}")
print("grand $", round(sum(v["cost"] for v in tot.values()), 4), "grand tokens in", sum(v["input"] for v in tot.values()), "out", sum(v["output"] for v in tot.values()))
for l in LANGS:
    print("primes ms_1e7", l, [x["ms_1e7"] for x in rows[("primes", l)]])
for l in LANGS:
    print("src total bytes", l, sum(statistics.mean(x["src"] for x in rows[(t, l)]) for t in TASKS))
