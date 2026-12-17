import json
import re
import sys
from collections import Counter
from pathlib import Path

HERE = Path(__file__).parent.resolve()
LOGS = HERE.parent.parent / "proof" / "agent-haiku" / "logs"
INTEL = re.compile(r"(?:^|[\s/])yap\b[^|;&]*--(map|find|uses|part|hot|watch|diff|pc|debug)\b")
BARE = re.compile(r"(?:^|[\s;&])\./yap\s*(?:$|--help|-h|help|[;&|]|2>)")


def load(path):
    out = []
    for line in path.read_text().splitlines():
        try:
            out.append(json.loads(line))
        except json.JSONDecodeError:
            pass
    return out


def tool_text(e):
    i = e.get("input") or {}
    return json.dumps(i)[:400]


def analyse(round_, task, lang):
    d = LOGS / round_
    res = json.loads((d / f"{task}-{lang}.result.json").read_text())
    ev = load(d / f"{task}-{lang}.jsonl")
    done = next((e for e in ev if e.get("type") == "done"), None)
    calls = [e for e in ev if e.get("type") == "tool-call"]
    results = {e.get("toolCallId"): e for e in ev if e.get("type") == "tool-result"}
    steps = [e for e in ev if e.get("type") == "step"]
    usage = done["tokens"] if done else (steps[-1]["tokens"] if steps else {})
    cost = done["cost"] if done else (steps[-1]["cost"] if steps else 0)
    intel, bare, yap_reads, writes, errors, leaks = Counter(), 0, set(), 0, [], []
    tools = Counter()
    for c in calls:
        tools[c["tool"]] += 1
        txt = tool_text(c)
        cmd = (c.get("input") or {}).get("command", "") if c["tool"] == "shell" else ""
        for m in INTEL.finditer(cmd):
            intel[m.group(1)] += 1
        if BARE.search(cmd):
            bare += 1
        for p in re.findall(r"[\w./-]+\.yap", txt):
            if c["tool"] in ("read", "grep", "shell", "code_script", "genome_query") and "solution.yap" not in p and not p.endswith(("stats.yap", "board.yap")):
                yap_reads.add(p.split("/")[-1])
        if re.search(r"\.\./|/Users/|dev/yap|yap-haiku|BLUEPRINT|RESEARCH|README|\.md\b", txt):
            leaks.append(txt[:200])
        r = results.get(c.get("toolCallId"))
        if r and (not r.get("ok", True) or re.search(r"(?i)error|line \d+:|refused|unknown|not found|usage:", r.get("summary", "") or "")) and c["tool"] != "final_response":
            errors.append({"tool": c["tool"], "call": txt[:240], "result": (r.get("summary") or "")[:300]})
    return {
        "task": task, "lang": lang, "pass": res["check"]["pass"], "passed": res["check"].get("passed"), "total": res["check"].get("total"),
        "build_error": res["check"].get("build_error"), "ms_1e7": res["check"].get("ms_1e7"),
        "steps": done["steps"] if done else len(steps), "tool_calls": sum(tools.values()), "tools": dict(tools),
        "input": usage.get("input", 0), "output": usage.get("output", 0), "cacheRead": usage.get("cacheRead", 0), "cacheWrite": usage.get("cacheWrite", 0),
        "cost": cost, "wall_s": res["wall_s"], "finished": done is not None, "exit": res["exit"],
        "intel": dict(intel), "bare_yap": bare, "yap_sources_read": sorted(yap_reads), "errors": errors, "leak_attempts": leaks,
        "answer": (done or {}).get("output", "")[:500],
    }


def main():
    round_ = sys.argv[1]
    rows = []
    for f in sorted((LOGS / round_).glob("*.result.json")):
        task, lang = f.name[: -len(".result.json")].rsplit("-", 1)
        rows.append(analyse(round_, task, lang))
    (LOGS / round_ / "summary.json").write_text(json.dumps(rows, indent=1))
    by = {}
    for r in rows:
        b = by.setdefault(r["lang"], Counter())
        for k in ("input", "output", "cacheRead", "cacheWrite", "cost", "wall_s", "tool_calls", "steps"):
            b[k] += r[k]
        b["pass"] += r["pass"]
        b["runs"] += 1
    print(json.dumps(by, indent=1))
    for r in rows:
        print(r["task"], r["lang"], "PASS" if r["pass"] else "FAIL", f'{r["passed"]}/{r["total"]}', r["steps"], r["tool_calls"], r["input"], r["output"], r["cacheRead"], f'{r["cost"]:.4f}', r["wall_s"], r["intel"], r["bare_yap"], len(r["errors"]), "LEAK?" if r["leak_attempts"] else "")


if __name__ == "__main__":
    main()
