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

MODEL = os.environ.get("MODEL", "subscriptions/claude-haiku-5-5")
TASKS = {
    "wind": "Add a steady wind: every live spark drifts a little further to the right on each tick.",
    "big": "Draw every spark as a 2 by 2 square of pixels instead of a single pixel.",
    "second": "Add a second fountain fixed near the bottom right corner of the window that keeps shooting sparks up and to the left, next to the existing one.",
}
INTRO = ("This folder holds Sparks, a particle program written in Yap rules; sparks.yap is the entry file. "
         "Do not run the program: it opens a window. When you are done, `./yap sparks.yap sparks` must build it. "
         "You do not need to read the program's files: ask `./yap sparks.yap --rules ...` and write your change at the end of sparks.yap.")
EXTRA = "Rules can also read and write any row of a table by number, as spark.x[i] or screen.color[i]; list such a column in writes when the rule changes it.\n"


def run(name, home, logs):
    work = Path(tempfile.mkdtemp(prefix="s", dir="/tmp/yap-rules")).resolve()
    for f in (REPO / "games" / "sparks").glob("*.yap"):
        shutil.copy2(f, work / f.name)
    shutil.copy2(REPO / "yap", work / "yap")
    cards = "".join((HERE / c).read_text() + "\n" for c in ("card.txt", "card-ask.txt", "card-formula.txt"))
    prompt = f"{INTRO}\n\nTask: {TASKS[name]}\n\nYap rules reference:\n\n{cards}{EXTRA}"
    events = logs / f"{name}.jsonl"
    cmd = ["sandbox-exec", "-f", str(seal()), "empryo", "--headless", "--events", "--no-profile", "--model", MODEL, "--yolo",
           "--max-steps", "60", "--timeout", "1500000", "--speed", "standard", prompt]
    t0 = time.time()
    with open(events, "w") as out:
        subprocess.run(cmd, cwd=work, stdout=out, stderr=subprocess.PIPE, text=True, env={**os.environ, "HOME": str(home)})
    wall = time.time() - t0
    build = subprocess.run(["./yap", "sparks.yap", "sparks"], cwd=work, capture_output=True, text=True)
    done = {}
    for line in events.read_text(errors="replace").splitlines():
        try:
            e = json.loads(line)
        except ValueError:
            continue
        if e.get("type") == "done":
            done = e
    keep = logs / name
    shutil.rmtree(keep, ignore_errors=True)
    keep.mkdir()
    for f in work.glob("*.yap"):
        shutil.copy2(f, keep / f.name)
    if build.returncode == 0:
        shutil.copy2(work / "sparks", keep / "sparks")
    usage = done.get("tokens", {})
    rec = {"task": name, "ask": TASKS[name], "built": build.returncode == 0, "build_error": (build.stdout + build.stderr)[-300:] if build.returncode else "",
           "steps": done.get("steps", 0), "input": usage.get("input", 0), "output": usage.get("output", 0), "cost": done.get("cost", 0), "wall_s": round(wall, 1)}
    (logs / f"{name}.result.json").write_text(json.dumps(rec, indent=1))
    shutil.rmtree(work, ignore_errors=True)
    print(json.dumps(rec), flush=True)


def main():
    names = sys.argv[1].split(",") if len(sys.argv) > 1 else list(TASKS)
    Path("/tmp/yap-rules").mkdir(exist_ok=True)
    home = clean_home()
    write_seal()
    logs = HERE / "logs" / "sparks"
    logs.mkdir(parents=True, exist_ok=True)
    for name in names:
        run(name, home, logs)
    scrub([str(logs)])


if __name__ == "__main__":
    main()
