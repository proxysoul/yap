import os, re, select, subprocess, sys, time

LIT = re.compile(rb"\x1b\[45;97m(?:\[ (.) \]|  ([A-Z]))")


def run(binary, rounds=4):
    master, slave = os.openpty()
    proc = subprocess.Popen([binary], stdin=slave, stdout=slave, stderr=subprocess.PIPE, close_fds=True)
    os.close(slave)
    out, frames, heard, state, log = b"", 0, [], "start", []

    def send(data):
        os.write(master, data)

    def pump(seconds):
        nonlocal out
        end = time.time() + seconds
        while time.time() < end:
            ready, _, _ = select.select([master], [], [], 0.05)
            if ready:
                try:
                    chunk = os.read(master, 1 << 16)
                except OSError:
                    return False
                if not chunk:
                    return False
                out += chunk
        return True

    pump(0.5)
    for note in b"asdfghjklwetyuo":
        send(bytes([note]))
        pump(0.08)
    played = sum(1 for f in out.split(b"\x1b[H") if LIT.search(f))
    log.append(("free play notes lit", played))
    for round_ in range(1, rounds + 1):
        start = len(out) if round_ == 1 else out.rfind(b"nice! next round")
        if round_ == 1:
            send(b" ")
        deadline = time.time() + 15
        while b"your turn" not in out[start:] and time.time() < deadline:
            pump(0.1)
        frames = out[start:].split(b"\x1b[H")
        heard = [(m.group(1) or m.group(2)).decode() for f in frames if b"listen" in f for m in [LIT.search(f)] if m]
        log.append((f"round {round_} heard", "".join(heard)))
        if "--debug" in sys.argv:
            for f in frames:
                m = LIT.search(f)
                log.append(("  frame", re.findall(rb"(listen[^\x1b]*|your turn|nice!|free play|game over)", f)[:1], m.group(0) if m else None))
        if len(heard) != round_:
            break
        mark = len(out)
        for label in heard:
            send(label.lower().encode())
            pump(0.15)
        pump(1.0)
        log.append((f"round {round_} result", "nice" if b"nice! next round" in out[mark:] else "missing"))
    mark = len(out)
    deadline = time.time() + 15
    while b"your turn" not in out[mark:] and time.time() < deadline:
        pump(0.1)
    wrong = "a" if heard and heard[0].lower() != "a" else "s"
    send(wrong.encode())
    pump(0.6)
    log.append(("wrong note ends game", b"game over at round" in out[mark:]))
    send(b"q")
    pump(0.5)
    proc.wait(timeout=5)
    last = out.split(b"\x1b[H")[-2]
    score = re.findall(rb"score (\d+)\s+best (\d+)", last)
    log.append(("final score/best", score[-1] if score else None))
    log.append(("exit code", proc.returncode))
    return log


if __name__ == "__main__":
    for row in run(sys.argv[1]):
        print(*row)
