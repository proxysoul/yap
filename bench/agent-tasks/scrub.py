import getpass
import json
import re
import sys
from pathlib import Path

KEEP = {"start", "step", "done", "tool-call", "tool-result"}
START_FIELDS = ("type", "model", "mode", "effort")
PATHS = [
    (re.compile(r"/private/var/folders/[^/\s\"']+/[^/\s\"']+/T/"), "/tmp/"),
    (re.compile(r"/var/folders/[^/\s\"']+/[^/\s\"']+/T/"), "/tmp/"),
    (re.compile(r"(/private)?/var/folders[A-Za-z0-9_./-]*"), "/tmp"),
    (re.compile(r"/Users/[^/\s\"']+"), "~"),
    (re.compile(r"/home/[^/\s\"']+"), "~"),
    (re.compile(r"C:[\\/]+Users[\\/]+[^\\/\s\"']+", re.I), "C:/Users/user"),
]
NAMES = [re.compile(r"\b" + re.escape(name) + r"\b") for name in sorted({getpass.getuser(), Path.home().name}) if len(name) > 1]


def clean(text):
    for pattern, repl in PATHS:
        text = pattern.sub(repl, text)
    for pattern in NAMES:
        text = pattern.sub("user", text)
    return text


def scrub_events(path):
    out = []
    for line in path.read_text(errors="replace").splitlines():
        try:
            event = json.loads(line)
        except ValueError:
            continue
        if event.get("type") not in KEEP:
            continue
        if event["type"] == "start":
            event = {k: event[k] for k in START_FIELDS if k in event}
        out.append(clean(json.dumps(event, ensure_ascii=False)))
    path.write_text("\n".join(out) + "\n")


def main(roots):
    for root in roots:
        for path in sorted(Path(root).rglob("*")):
            if path.is_dir():
                continue
            if path.suffix == ".jsonl":
                scrub_events(path)
            elif path.suffix in (".json", ".txt", ".md", ".log"):
                path.write_text(clean(path.read_text(errors="replace")))


if __name__ == "__main__":
    main(sys.argv[1:] or ["proof/agent-haiku/logs"])
