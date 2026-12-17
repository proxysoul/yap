import difflib
import json
import sys
from pathlib import Path

import tiktoken

HERE = Path(__file__).parent.resolve()
LOGS = HERE.parent.parent / "proof" / "agent-haiku" / "logs"
RUNS = HERE / "runs"
SEEDS = HERE / "seeds"
TASKS = ["wc", "scores", "primes", "rot13", "stats", "board"]
CHANGE = {"stats", "board"}
LANGS = ["yap", "cpp", "js"]
EXT = {"yap": ".yap", "cpp": ".cpp", "js": ".js"}
ENCODINGS = ["o200k_base", "cl100k_base"]


def events(path):
    out = []
    for line in path.read_text().splitlines():
        try:
            out.append(json.loads(line))
        except json.JSONDecodeError:
            pass
    return out


def source(round_, task, lang):
    name = (task if task in ("stats", "board") else "solution") + EXT[lang]
    path = RUNS / round_ / f"{task}-{lang}" / name
    return path.read_text(errors="replace") if path.exists() else ""


def seed_text(round_, task, lang):
    classic = SEEDS / task / "classic" / f"{task}{EXT[lang]}"
    if lang == "yap" and not round_.startswith("s") and classic.exists():
        return classic.read_text()
    return (SEEDS / task / f"{task}{EXT[lang]}").read_text()


def changed_lines(round_, task, lang, final):
    seed = seed_text(round_, task, lang)
    diff = difflib.ndiff(seed.splitlines(keepends=True), final.splitlines(keepends=True))
    return "".join(line[2:] for line in diff if line.startswith("+ "))


def measure(rounds):
    encs = {name: tiktoken.get_encoding(name) for name in ENCODINGS}
    count = lambda name, text: len(encs[name].encode(text))
    rows = []
    for round_ in rounds:
        for task in TASKS:
            for lang in LANGS:
                log = LOGS / round_ / f"{task}-{lang}.jsonl"
                res = LOGS / round_ / f"{task}-{lang}.result.json"
                if not log.exists() or not res.exists():
                    continue
                final = source(round_, task, lang)
                shipped = changed_lines(round_, task, lang, final) if task in CHANGE else final
                row = {"round": round_, "task": task, "lang": lang,
                       "pass": json.loads(res.read_text())["check"]["pass"]}
                for name in ENCODINGS:
                    row[f"shipped_{name}"] = count(name, shipped)
                rows.append(row)
    return rows


def table(rows, key):
    by = {}
    for r in rows:
        by.setdefault((r["task"], r["lang"]), []).append(r[key])
    lines = ["| Task | " + " | ".join(LANGS) + " |", "|---|" + "---|" * len(LANGS)]
    totals = {lang: 0 for lang in LANGS}
    for task in TASKS:
        cells = []
        for lang in LANGS:
            v = by.get((task, lang), [])
            mean = sum(v) / len(v) if v else 0
            totals[lang] += mean
            cells.append(f"{mean:,.0f}")
        lines.append(f"| {task} | " + " | ".join(cells) + " |")
    lines.append("| **all six** | " + " | ".join(f"**{totals[l]:,.0f}**" for l in LANGS) + " |")
    return "\n".join(lines), totals


def main():
    rounds = sys.argv[1].split(",")
    rows = measure(rounds)
    out = Path(sys.argv[2]) if len(sys.argv) > 2 else None
    report = [f"Rounds: {', '.join(rounds)}. Runs: {len(rows)}. Mean tokens per run."]
    summary = {}
    for key, title in (("shipped_o200k_base", "Program text and edits: the whole file for the four new programs, the added or changed lines for the two changes (o200k_base)"),
                       ("shipped_cl100k_base", "The same, counted with cl100k_base")):
        text, totals = table(rows, key)
        summary[key] = totals
        ratio = " · ".join(f"Yap ÷ {l.upper() if l == 'js' else 'C++'} {totals['yap'] / totals[l]:.2f}x" for l in ("cpp", "js"))
        report += ["", f"**{title}**", "", text, "", ratio]
    print("\n".join(report))
    if out:
        out.write_text(json.dumps({"rounds": rounds, "summary": summary, "rows": rows}, indent=1))


if __name__ == "__main__":
    main()
