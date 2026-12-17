import os, re, select, subprocess, sys, time

BORDER = b"+" + b"-" * 48 + b"+"
CELL = re.compile(rb"\x1b\[1;92m\[\]\x1b\[0m|\x1b\[32m\[\]\x1b\[0m|\x1b\[91m<>\x1b\[0m|  ")
KIND = {b"\x1b[1;92m[]\x1b[0m": "H", b"\x1b[32m[]\x1b[0m": "B", b"\x1b[91m<>\x1b[0m": "F", b"  ": "."}
MOVES = {0: (0, -1), 1: (1, 0), 2: (0, 1), 3: (-1, 0)}
KEYS = [{0: b"w", 1: b"d", 2: b"s", 3: b"a"}, {0: b"\x1b[A", 1: b"\x1b[C", 2: b"\x1b[B", 3: b"\x1b[D"}]


def board(frame):
    rows = []
    for line in frame.split(b"\r\n"):
        if line.startswith(b"|") and line.endswith(b"|"):
            rows.append([KIND[c] for c in CELL.findall(line[1:-1])])
    return rows


def choose(rows, heading):
    cells = {(x, y): k for y, row in enumerate(rows) for x, k in enumerate(row)}
    head = next(p for p, k in cells.items() if k == "H")
    food = next((p for p, k in cells.items() if k == "F"), head)
    dx, dy = food[0] - head[0], food[1] - head[1]
    order = sorted(MOVES, key=lambda d: -(MOVES[d][0] * dx + MOVES[d][1] * dy))
    for d in order:
        if d == (heading + 2) % 4:
            continue
        x, y = head[0] + MOVES[d][0], head[1] + MOVES[d][1]
        if cells.get((x, y), "W") in ".F":
            return d
    return heading


def play(command, frames=600, bot=True, quit_after=None):
    master, slave = os.openpty()
    start = time.perf_counter()
    proc = subprocess.Popen(command, stdin=slave, stdout=slave, stderr=subprocess.PIPE, close_fds=True)
    os.close(slave)
    out, seen, heading, first = b"", 0, 1, None
    while True:
        ready, _, _ = select.select([master], [], [], 3)
        if not ready:
            break
        try:
            chunk = os.read(master, 1 << 16)
        except OSError:
            break
        if not chunk:
            break
        out += chunk
        count = out.count(BORDER) // 2
        if count and first is None:
            first = time.perf_counter() - start
        if count > seen:
            seen = count
            if quit_after is not None and seen >= quit_after or seen >= frames:
                os.write(master, b"q")
            elif bot:
                frame = out[out.rfind(b"\x1b[H"):]
                turn = choose(board(frame), heading)
                if turn != heading:
                    os.write(master, KEYS[seen % 2][turn])
                    heading = turn
    proc.wait()
    os.close(master)
    return dict(out=out, code=proc.returncode, frames=seen, first=first, stderr=proc.stderr.read().decode())


if __name__ == "__main__":
    r = play(sys.argv[1:])
    tail = r["out"][-200:]
    print(r["frames"], r["code"], tail)
