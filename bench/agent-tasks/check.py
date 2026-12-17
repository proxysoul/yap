import json
import os
import random
import subprocess
import sys
import tempfile
import time
from pathlib import Path

TASKS = json.loads((Path(__file__).parent / "tasks.json").read_text())


def build(task, lang, work):
    name = TASKS["tasks"][task]["file"] + "." + TASKS["langs"][lang]["ext"]
    src = work / name
    if not src.exists():
        return None, f"missing {name}"
    out = Path(tempfile.mkdtemp()) / "prog"
    if lang == "js":
        return ["node", str(src)], None
    cmd = [str(work / "yap"), str(src), str(out)] if lang == "yap" else ["clang++", "-std=c++20", "-O2", str(src), "-o", str(out)]
    r = subprocess.run(cmd, capture_output=True, text=True, timeout=120)
    if r.returncode != 0 or not out.exists():
        return None, (r.stdout + r.stderr).strip()[-600:]
    return [str(out)], None


def run(prog, args, timeout=10):
    t = time.perf_counter()
    try:
        r = subprocess.run(prog + args, capture_output=True, timeout=timeout)
    except subprocess.TimeoutExpired:
        return None, None, timeout * 1000
    return r.returncode, r.stdout, (time.perf_counter() - t) * 1000


def tmpfile(data):
    f = tempfile.NamedTemporaryFile(delete=False)
    f.write(data)
    f.close()
    return f.name


def wc_expect(data):
    words = len([w for w in data.replace(b"\t", b" ").replace(b"\n", b" ").split(b" ") if w])
    lines = data.count(b"\n")
    return f"{lines} {words} {len(data)}\n".encode()


def cases_wc(rng):
    out = []
    samples = [b"hello world\nfoo bar baz\n", b"", b"  a\tb  \n\nc", b"one", b"\n\n\n", b"\t \t"]
    big = b"".join(rng.choice([b"word", b"x", b" ", b"  ", b"\n", b"\t", b"yap!"]) for _ in range(14000))[:59000]
    samples.append(big)
    for d in samples:
        out.append(([tmpfile(d)], 0, wc_expect(d)))
    out.append((["/nonexistent/nope.txt"], 1, None))
    return out


def scores_expect(lines):
    if not lines:
        return b"total 0\nbest none\n"
    total = sum(s for _, s in lines)
    best = max(lines, key=lambda p: p[1])
    first = next(n for n, s in lines if s == best[1])
    return f"total {total}\nbest {first}\n".encode()


def cases_scores(rng):
    out = []
    sets = [[("ann", 5), ("bob", 12), ("cy", 7)], [], [("solo", 0)], [("a", 9), ("b", 9)]]
    letters = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
    sets.append([("".join(rng.choice(letters) for _ in range(rng.randint(1, 20))), rng.randint(0, 999999)) for _ in range(500)])
    for i, s in enumerate(sets):
        text = "\n".join(f"{n},{v}" for n, v in s)
        if s and i % 2 == 0:
            text += "\n"
        out.append(([tmpfile(text.encode())], 0, scores_expect(s)))
    return out


def stats_expect(nums):
    if not nums:
        return b"count 0\nmin 0\nmax 0\nsum 0\n"
    return f"count {len(nums)}\nmin {min(nums)}\nmax {max(nums)}\nsum {sum(nums)}\n".encode()


def cases_stats(rng):
    sets = [([7, 40, 8, 2], False), ([7, 40, 8, 2], True), ([5], False), ([], False), ([3, 1, 2], True), ([rng.randint(0, 99999) for _ in range(300)], False)]
    return [([tmpfile("\n".join(map(str, n)).encode() + (b"\n" if nl else b""))], 0, stats_expect(n)) for n, nl in sets]


LINES = [(0, 1, 2), (3, 4, 5), (6, 7, 8), (0, 3, 6), (1, 4, 7), (2, 5, 8), (0, 4, 8), (2, 4, 6)]


def board_expect(b):
    if b is None or len(b) != 9 or any(c not in "XO." for c in b):
        return b"invalid\n"
    for x, y, z in LINES:
        if b[x] != "." and b[x] == b[y] == b[z]:
            return f"{b[x]} wins\n".encode()
    return b"draw\n" if "." not in b else b"none\n"


def cases_board(rng):
    boards = ["XXXOO....", "OXO.X.O.X", "XOXXOOOXX", "XOXOXOOXO", "O..O..O..", "..X.X.X..", ".........", "XOXOXOXO", "XOXOXOXOXO", "XOXOXOXOA", "xoxoxoxox"]
    boards += ["".join(rng.choice("XO.") for _ in range(9)) for _ in range(20)]
    out = [([b], 0, board_expect(b)) for b in boards]
    out.append(([], 0, board_expect(None)))
    return out


def primes_below(n):
    if n < 3:
        return 0
    s = bytearray([1]) * n
    s[0] = s[1] = 0
    for i in range(2, int(n ** 0.5) + 1):
        if s[i]:
            s[i * i :: i] = bytearray(len(range(i * i, n, i)))
    return sum(s)


def cases_primes(rng):
    ns = [0, 1, 2, 3, 10, 100, 1000003, 9999991, 10000000]
    return [([str(n)], 0, f"{primes_below(n)}\n".encode()) for n in ns]


def rot13(data):
    out = bytearray()
    for b in data:
        if 65 <= b <= 90:
            b = (b - 65 + 13) % 26 + 65
        elif 97 <= b <= 122:
            b = (b - 97 + 13) % 26 + 97
        out.append(b)
    return bytes(out)


def check_rot13(prog):
    rng = random.Random(7)
    inputs = [b"Hello, World!\n", b"", bytes(range(256)) * 4, bytes(rng.randrange(256) for _ in range(60000)), "naïve Zebra\n".encode()]
    fails, n = [], 0
    for d in inputs:
        n += 1
        src = tmpfile(d)
        dst = tmpfile(b"stale")
        os.unlink(dst)
        code, out, ms = run(prog, [src, dst])
        got = Path(dst).read_bytes() if os.path.exists(dst) else None
        if code != 0 or got != rot13(d) or out:
            fails.append({"input_len": len(d), "code": code, "stdout": (out or b"")[:80].decode("latin1"), "out_len": None if got is None else len(got), "match": got == rot13(d)})
    return n, fails, {}


def check(task, lang, work):
    work = Path(work)
    prog, err = build(task, lang, work)
    if prog is None:
        return {"pass": False, "build_error": err, "passed": 0, "total": 0, "failures": []}
    rng = random.Random(42)
    if task == "rot13":
        total, fails, extra = check_rot13(prog)
    else:
        cases = globals()["cases_" + task](rng)
        fails, extra, total = [], {}, len(cases)
        for args, code_want, want in cases:
            code, out, ms = run(prog, args)
            if task == "primes" and args == ["10000000"]:
                extra["ms_1e7"] = round(ms, 1)
            ok = code == code_want and (want is None or out == want)
            if not ok:
                fails.append({"args": [a if not a.startswith("/var") and not a.startswith("/tmp") else Path(a).read_bytes()[:60].decode("latin1") for a in args], "want_code": code_want, "code": code, "want": (want or b"").decode()[:80], "got": (out or b"").decode("latin1")[:80], "ms": round(ms, 1)})
        if task == "primes" and extra.get("ms_1e7", 1e9) >= 1000:
            fails.append({"args": ["10000000"], "reason": f"too slow: {extra['ms_1e7']} ms"})
    passed = total - len(fails) if task != "primes" else total - len([f for f in fails if "reason" not in f])
    return {"pass": not fails, "passed": passed, "total": total, "failures": fails[:6], **extra}


if __name__ == "__main__":
    print(json.dumps(check(sys.argv[1], sys.argv[2], sys.argv[3]), indent=1))
