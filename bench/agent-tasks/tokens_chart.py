import html
import json
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent.parent
OUT = ROOT / "proof" / "agent-haiku"
TASKS = ["wc", "scores", "primes", "rot13", "stats", "board"]
LANGS = [("yap", "Yap", "#f5a524"), ("cpp", "C++", "#5b8def"), ("js", "JS", "#8f9bb3")]
KEY = "shipped_o200k_base"


def means(path):
    rows = json.loads(path.read_text())["rows"]
    out = {}
    for task in TASKS:
        for lang, _, _ in LANGS:
            v = [r[KEY] for r in rows if r["task"] == task and r["lang"] == lang]
            out[(task, lang)] = sum(v) / len(v)
    return out


def total(m, lang):
    return sum(m[(t, lang)] for t in TASKS)


def bars(m, scale):
    cells = []
    for task in TASKS:
        group = []
        for lang, name, color in LANGS:
            v = m[(task, lang)]
            group.append(f'<div class="bar" style="height:{max(2, v * scale):.0f}px;background:{color}"><span>{v:.0f}</span></div>')
        cells.append(f'<div class="group"><div class="bars">{"".join(group)}</div><div class="label">{task}</div></div>')
    return "".join(cells)


def program(round_, task, lang, ext):
    path = ROOT / "bench" / "agent-tasks" / "runs" / round_ / f"{task}-{lang}" / f"solution.{ext}"
    return html.escape(path.read_text()) if path.exists() else ""


def main():
    now = means(OUT / "sugar2-program-tokens.json")
    before = means(OUT / "warm34-program-tokens.json")
    tn = {lang: total(now, lang) for lang, _, _ in LANGS}
    tb = {lang: total(before, lang) for lang, _, _ in LANGS}
    legend = "".join(f'<i style="background:{c}"></i>{n}' for _, n, c in LANGS)
    codes = "".join(f'<div class="code"><h3>{n}</h3><pre>{program("s2a", "wc", l, e)}</pre></div>' for l, n, e in (("yap", "Yap", "yap"), ("js", "JS", "js"), ("cpp", "C++", "cpp")))
    page = f"""<!doctype html><meta charset="utf-8"><style>
body{{margin:0;background:#0d1117;color:#e6edf3;font:15px -apple-system,Helvetica,sans-serif;padding:28px 34px;width:1100px}}
h1{{font-size:24px;margin:0 0 4px}} .sub{{color:#8b949e;margin-bottom:20px}}
.row{{display:flex;gap:28px;align-items:flex-end}}
.card{{background:#161b22;border:1px solid #30363d;border-radius:12px;padding:18px 20px}}
.chart{{display:flex;gap:22px;align-items:flex-end;height:260px;padding-top:20px}}
.group{{display:flex;flex-direction:column;align-items:center}} .bars{{display:flex;gap:4px;align-items:flex-end;height:230px}}
.bar{{width:24px;border-radius:4px 4px 0 0;position:relative}} .bar span{{position:absolute;top:-18px;left:50%;transform:translateX(-50%);font-size:11px;color:#c9d1d9}}
.label{{margin-top:6px;color:#8b949e}} .legend i{{display:inline-block;width:12px;height:12px;border-radius:3px;margin:0 6px 0 14px;vertical-align:-1px}}
.big{{font-size:40px;font-weight:700}} .t td{{padding:4px 12px;text-align:right}} .t th{{text-align:left;color:#8b949e;font-weight:500;padding:4px 12px}}
.codes{{display:flex;gap:14px;margin-top:22px}} .code{{flex:1;background:#161b22;border:1px solid #30363d;border-radius:12px;padding:10px 14px;overflow:hidden}}
.code h3{{margin:0 0 6px;font-size:14px;color:#8b949e}} pre{{margin:0;font:11px Menlo,monospace;white-space:pre-wrap;color:#c9d1d9}}
</style>
<h1>Program text and edits, in tokens</h1>
<div class="sub">Haiku 5.5 writes or changes the same six programs in Yap, C++ and JS, 3 rounds each (54 runs, all pass). Mean o200k tokens per run of the program it shipped: the whole file for the four new programs, the changed lines for the two edits.</div>
<div class="row"><div class="card"><div class="legend">{legend}</div><div class="chart">{bars(now, 0.55)}</div></div>
<div class="card"><table class="t"><tr><th></th><th>Yap</th><th>C++</th><th>JS</th></tr>
<tr><th>before (word per line)</th><td>{tb['yap']:.0f}</td><td>{tb['cpp']:.0f}</td><td>{tb['js']:.0f}</td></tr>
<tr><th>now</th><td><b>{tn['yap']:.0f}</b></td><td>{tn['cpp']:.0f}</td><td>{tn['js']:.0f}</td></tr></table>
<div style="margin-top:14px"><span class="big">{tn['yap'] / tn['cpp']:.2f}x</span> C++ &nbsp; <span class="big">{tn['yap'] / tn['js']:.2f}x</span> JS</div>
<div class="sub" style="margin-top:6px">before: {tb['yap'] / tb['cpp']:.2f}x C++, {tb['yap'] / tb['js']:.2f}x JS</div></div></div>
<div class="codes">{codes}</div>
<div class="sub" style="margin-top:14px">The same task (wc) as Haiku wrote it in round s2a. Numbers: proof/agent-haiku/sugar2-program-tokens.md; made by python3 bench/agent-tasks/tokens_chart.py.</div>
"""
    (OUT / "program-tokens.html").write_text(page)
    chrome = "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
    subprocess.run([chrome, "--headless=new", "--disable-gpu", "--hide-scrollbars", "--force-device-scale-factor=2", "--window-size=1170,1000", "--screenshot=" + str(OUT / "program-tokens.png"), "file://" + str(OUT / "program-tokens.html")], capture_output=True)


if __name__ == "__main__":
    main()
