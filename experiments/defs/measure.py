import json, os, re, select, subprocess, sys, time
from pathlib import Path

import tiktoken

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
enc = tiktoken.get_encoding("o200k_base")
NOTES = b"asdfghjklwetyuoaaso"


def run(binary):
    master, slave = os.openpty()
    proc = subprocess.Popen(["/usr/bin/time", "-l", binary], stdin=slave, stdout=slave, stderr=subprocess.PIPE, close_fds=True)
    os.close(slave)
    out = b""

    def pump(seconds):
        nonlocal out
        end = time.time() + seconds
        while time.time() < end:
            if select.select([master], [], [], 0.02)[0]:
                try:
                    out += os.read(master, 65536)
                except OSError:
                    return

    pump(0.6)
    for k in NOTES:
        os.write(master, bytes([k]))
        pump(0.6)
    os.write(master, b"q")
    pump(0.5)
    proc.wait(timeout=5)
    err = proc.stderr.read().decode()
    num = lambda name: int(re.search(rf"(\d+)\s+{name}", err).group(1))
    return out, dict(instructions=num("instructions retired"), footprint=num("peak memory footprint"), frames=out.count(b"\x1b[H"))


def size(text):
    lines = [l for l in text.splitlines() if l.strip() and not l.strip().startswith("--")]
    return dict(lines=len(lines), tokens=len(enc.encode_ordinary("\n".join(lines))))


def main():
    shared = (HERE / "shared.yap").read_text()
    hand = (HERE / "hand.yap").read_text()
    defs = (HERE / "piano.defs").read_text()
    subprocess.run([sys.executable, HERE / "lower.py", HERE / "piano.defs", "/tmp/defs_gen.yap"], check=True)
    generated = Path("/tmp/defs_gen.yap").read_text()
    for name, src in [("hand", HERE / "hand.yap"), ("defs", Path("/tmp/defs_gen.yap"))]:
        subprocess.run([ROOT / "yap", src, f"/tmp/defs_{name}"], check=True)
    a, ma = run("/tmp/defs_hand")
    b, mb = run("/tmp/defs_defs")
    refused = subprocess.run([sys.executable, HERE / "lower.py", HERE / "unbounded.defs", "/tmp/x.yap"], capture_output=True, text=True)
    result = dict(
        source=dict(handLogic=size(hand.replace(shared, "")), defs=size(defs), handTotal=size(hand), defsTotal=size(defs + shared), generated=size(generated.replace(shared, ""))),
        sameScreens=a == b, screenBytes=len(a), hand=ma, defs=mb,
        perFrame=dict(hand=ma["instructions"] / ma["frames"], defs=mb["instructions"] / mb["frames"]),
        unboundedRefused=refused.returncode == 1, refusal=refused.stdout.strip(),
    )
    (HERE / "results.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
