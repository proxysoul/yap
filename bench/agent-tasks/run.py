import concurrent.futures
import hashlib
import json
import os
import shutil
import subprocess
import sys
import tempfile
import time
from pathlib import Path

HERE = Path(__file__).parent.resolve()
REPO = HERE.parent.parent
TASKS = json.loads((HERE / "tasks.json").read_text())
SCRATCH = Path("/tmp/yap-haiku")
MODEL = "subscriptions/claude-haiku-5-5"
YAPBIN = Path(os.environ.get("YAPBIN", REPO / "yap"))
CARD = os.environ.get("CARD")
sys.path.insert(0, str(HERE))
from check import check
from scrub import main as scrub


def clean_home():
    home = SCRATCH / "home"
    if home.exists():
        return home
    real = Path.home()
    (home / ".empryo").mkdir(parents=True)
    (home / ".claude").mkdir()
    os.symlink(real / "Library", home / "Library")
    for d, skip in ((".empryo", ("EMPRYO.md", "skills", "memory", "agents", "skill-usage")), (".claude", ("CLAUDE.md", "skills", "agents", "agent-memory", "plugins"))):
        for e in (real / d).iterdir():
            if not e.name.startswith(skip):
                os.symlink(e, home / d / e.name)
    return home


def seal():
    return SCRATCH / "seal.sb"


def write_seal():
    tmp = SCRATCH / "seal.sb.tmp"
    tmp.write_text(f'(version 1)\n(allow default)\n(deny file-read* file-write* (subpath "{REPO}"))\n')
    tmp.replace(seal())


def yap_tree(dst):
    shutil.copy2(YAPBIN, dst / "yap")
    if CARD:
        return
    for f in REPO.rglob("*.yap"):
        rel = f.relative_to(REPO)
        if rel.parts[0] in (".play", ".empryo", ".git", "bench", "proof"):
            continue
        (dst / rel).parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(f, dst / rel)


def prepare(round_, task, lang):
    t, l = TASKS["tasks"][task], TASKS["langs"][lang]
    SCRATCH.mkdir(exist_ok=True)
    work = Path(tempfile.mkdtemp(prefix="w")).resolve()
    if lang == "yap":
        yap_tree(work)
    name = f"{t['file']}.{l['ext']}"
    if "seed" in t:
        seed = HERE / "seeds" / t["seed"]
        shutil.copy2(seed / name, work / name)
        for extra in seed.glob("*.txt"):
            shutil.copy2(extra, work / extra.name)
    prompt = t["prompt"].replace("{file}", name) + "\n\n" + l["how"].replace("{file}", name)
    if lang == "yap" and CARD:
        prompt += "\n\nYap reference, the complete output of `./yap words` and `./yap example`:\n\n" + Path(CARD).read_text()
    return work, prompt, name


def run_one(round_, task, lang, home, logs):
    work, prompt, name = prepare(round_, task, lang)
    (logs / f"{task}-{lang}.prompt.txt").write_text(prompt)
    events = logs / f"{task}-{lang}.jsonl"
    cmd = ["sandbox-exec", "-f", str(seal()), "empryo", "--headless", "--events", "--no-profile", "--model", MODEL, "--yolo", "--max-steps", "60", "--timeout", "1500000", "--speed", "standard", prompt]
    t0 = time.time()
    with open(events, "w") as out:
        p = subprocess.run(cmd, cwd=work, stdout=out, stderr=subprocess.PIPE, text=True, env={**os.environ, "HOME": str(home)})
    wall = time.time() - t0
    verdict = check(task, lang, work)
    keep = HERE / "runs" / round_ / f"{task}-{lang}"
    if keep.exists():
        shutil.rmtree(keep)
    keep.mkdir(parents=True)
    for f in work.iterdir():
        if f.is_file() and f.suffix in (".yap", ".cpp", ".js", ".ts", ".txt", ".h", ".hpp", ".mjs") and not (lang == "yap" and (REPO / f.name).exists() and f.read_bytes() == (REPO / f.name).read_bytes()):
            shutil.copy2(f, keep / f.name)
    rec = {"round": round_, "task": task, "lang": lang, "work": str(work), "writer_sha256": hashlib.sha256((work / "yap").read_bytes()).hexdigest() if lang == "yap" else None, "exit": p.returncode, "stderr": p.stderr[-800:], "wall_s": round(wall, 1), "check": verdict}
    (logs / f"{task}-{lang}.result.json").write_text(json.dumps(rec, indent=1))
    shutil.rmtree(work, ignore_errors=True)
    print(task, lang, "PASS" if verdict["pass"] else "FAIL", f"{wall:.0f}s", flush=True)
    return rec


def main():
    round_ = sys.argv[1]
    tasks = sys.argv[2].split(",") if len(sys.argv) > 2 and sys.argv[2] != "all" else list(TASKS["tasks"])
    langs = sys.argv[3].split(",") if len(sys.argv) > 3 else list(TASKS["langs"])
    jobs = int(os.environ.get("JOBS", "6"))
    home = clean_home()
    write_seal()
    logs = REPO / "proof" / "agent-haiku" / "logs" / round_
    logs.mkdir(parents=True, exist_ok=True)
    (logs / "writer.sha256").write_text(hashlib.sha256(YAPBIN.read_bytes()).hexdigest() + "\n")
    with concurrent.futures.ThreadPoolExecutor(jobs) as pool:
        list(pool.map(lambda tl: run_one(round_, tl[0], tl[1], home, logs), [(t, l) for t in tasks for l in langs]))
    scrub([str(logs)])


if __name__ == "__main__":
    main()
