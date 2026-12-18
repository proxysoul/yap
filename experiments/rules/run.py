import concurrent.futures
import json
import os
import shutil
import subprocess
import sys
import tempfile
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
sys.path.insert(0, str(REPO / "bench" / "agent-tasks"))
from run import clean_home, seal, write_seal
from scrub import main as scrub
from tasks import ARMS, SIZES, TASKS, check

PREP = Path(os.environ.get("PREP", "/tmp/yap-rules/prep"))
MODEL = os.environ.get("MODEL", "subscriptions/claude-haiku-5-5")


def run_one(round_, size, task, arm, home, logs):
    base = PREP / str(size) / task
    work = Path(tempfile.mkdtemp(prefix="r", dir="/tmp/yap-rules")).resolve()
    shutil.rmtree(work)
    shutil.copytree(base / arm, work, symlinks=True)
    prompt = (base / f"prompt-{arm}.txt").read_text()
    tag = f"{size}-{task}-{arm}"
    events = logs / f"{tag}.jsonl"
    cmd = ["sandbox-exec", "-f", str(seal()), "empryo", "--headless", "--events", "--no-profile", "--model", MODEL, "--yolo",
           "--max-steps", "60", "--timeout", "1500000", "--speed", "standard", prompt]
    t0 = time.time()
    with open(events, "w") as out:
        p = subprocess.run(cmd, cwd=work, stdout=out, stderr=subprocess.PIPE, text=True, env={**os.environ, "HOME": str(home)})
    wall = time.time() - t0
    try:
        verdict = check(work, base / "expected.txt", base / arm)
    except subprocess.TimeoutExpired:
        verdict = {"pass": False, "exit": "timeout"}
    done = {}
    for line in events.read_text(errors="replace").splitlines():
        try:
            e = json.loads(line)
        except ValueError:
            continue
        if e.get("type") == "done":
            done = e
    usage = done.get("tokens", {})
    rec = {"round": round_, "size": size, "task": task, "arm": arm, "exit": p.returncode, "wall_s": round(wall, 1), "check": verdict,
           "steps": done.get("steps", 0), "input": usage.get("input", 0), "output": usage.get("output", 0), "cost": done.get("cost", 0)}
    (logs / f"{tag}.result.json").write_text(json.dumps(rec, indent=1))
    shutil.rmtree(work, ignore_errors=True)
    print(tag, "PASS" if verdict["pass"] else "FAIL", f"{wall:.0f}s", rec["input"], rec["output"], flush=True)
    return rec


def main():
    round_ = sys.argv[1]
    sizes = [int(x) for x in sys.argv[2].split(",")] if len(sys.argv) > 2 and sys.argv[2] != "all" else list(SIZES)
    tasks = sys.argv[3].split(",") if len(sys.argv) > 3 and sys.argv[3] != "all" else list(TASKS)
    arms = sys.argv[4].split(",") if len(sys.argv) > 4 else list(ARMS)
    jobs = int(os.environ.get("JOBS", "6"))
    Path("/tmp/yap-rules").mkdir(exist_ok=True)
    home = clean_home()
    write_seal()
    logs = HERE / "logs" / round_
    logs.mkdir(parents=True, exist_ok=True)
    work = [(s, t, a) for s in sizes for t in tasks for a in arms]
    with concurrent.futures.ThreadPoolExecutor(jobs) as pool:
        list(pool.map(lambda x: run_one(round_, *x, home, logs), work))
    scrub([str(logs)])


if __name__ == "__main__":
    main()
