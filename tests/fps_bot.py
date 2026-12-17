import json, os, selectors, signal, subprocess as sp, sys, tempfile, time
from pathlib import Path
import AppKit as ak
from record import key, window_of

FIRE, LEFT, RIGHT, RESTART = 3, 38, 37, 15
seconds = float(sys.argv[1]) if len(sys.argv) > 1 else 20
out = Path(sys.argv[2]) if len(sys.argv) > 2 else None
work = Path(tempfile.mkdtemp())
src = Path('games/fps.yap').read_text()
probe = 'set dbgn 0\nink dbg dbgn s\\s\nnum dbg dbgn score\nink dbg dbgn \\s\nnum dbg dbgn hp\nink dbg dbgn \\s\nnum dbg dbgn dead\n' + ''.join('grab t eleft %d\nink dbg dbgn \\s\nnum dbg dbgn t\ngrab t eright %d\nink dbg dbgn \\s\nnum dbg dbgn t\n' % (k, k) for k in range(6)) + 'ink dbg dbgn \\n\nyell dbg dbgn\n'
marker = '-- gun, flash, crosshair, health and score\n'
assert src.count(marker) == 1
(work / 'fps.yap').write_text(src.replace('row ehit 6\n', 'row ehit 6\ntape dbg 256\nstash dbgn\n').replace(marker, probe + marker))
sp.run(['./yap', str(work / 'fps.yap'), str(work / 'fps')], check=True, stderr=sp.DEVNULL)
app = sp.Popen([str(work / 'fps')], stdout=sp.DEVNULL, stderr=sp.PIPE, bufsize=0)
os.set_blocking(app.stderr.fileno(), False)
wid, bounds = window_of(app.pid)
ak.NSRunningApplication.runningApplicationWithProcessIdentifier_(app.pid).activateWithOptions_(ak.NSApplicationActivateIgnoringOtherApps)
time.sleep(0.5)
wid, bounds = window_of(app.pid)
rec = None
if out:
    rect = '%d,%d,%d,%d' % (bounds['X'], bounds['Y'], bounds['Width'], bounds['Height'])
    mov = out.with_suffix('.mov')
    mov.unlink(missing_ok=True)
    rec = sp.Popen(['screencapture', '-x', '-v', '-R' + rect, str(mov)], stdin=sp.DEVNULL, stdout=sp.DEVNULL, stderr=sp.DEVNULL)
start = time.time()
buf = b''
state = None
held = None
last_fire = 0
kills = []
last_score = 0
seen = 0
lined_frames = 0
turns = 0
shots = 0
deaths = 0
peak = 0
snap = 0
while time.time() - start < seconds:
    try:
        chunk = os.read(app.stderr.fileno(), 65536)
        buf += chunk
    except BlockingIOError:
        pass
    lines = buf.split(b'\n')
    buf = lines[-1]
    for line in lines[:-1]:
        part = line.split()
        if len(part) == 16 and part[0] == b's':
            state = [int(x) for x in part[1:]]
    if state is None:
        time.sleep(0.005)
        continue
    score, hp, dead = state[0], state[1], state[2]
    if score < last_score:
        last_score = score
    if score > last_score:
        kills.append(round(time.time() - start, 2))
        peak += score - last_score
        if out and snap < 3:
            snap += 1
            sp.run(['screencapture', '-x', '-o', '-l%d' % wid, str(out.with_name('fps-hit-%d.png' % snap))])
    last_score = score
    if dead:
        if held:
            key(app.pid, held, False)
            held = None
        deaths += 1
        key(app.pid, RESTART, True)
        time.sleep(0.05)
        key(app.pid, RESTART, False)
        time.sleep(0.3)
        state = None
        continue
    targets = [(l + r) // 2 for l, r in zip(state[3::2], state[4::2]) if r > l]
    seen += 1 if targets else 0
    want = RIGHT
    if targets:
        aim = min(targets, key=lambda c: abs(c - 240))
        lined = any(l <= 240 < r for l, r in zip(state[3::2], state[4::2]))
        lined_frames += 1 if lined else 0
        if lined and time.time() - last_fire > 0.18:
            key(app.pid, FIRE, True)
            key(app.pid, FIRE, False)
            last_fire = time.time()
            shots += 1
        want = None if lined else (LEFT if aim < 240 else RIGHT)
    if want != held:
        if held:
            key(app.pid, held, False)
        if want:
            key(app.pid, want, True)
        held = want
    time.sleep(0.01)
if held:
    key(app.pid, held, False)
elapsed = time.time() - start
if rec:
    rec.send_signal(signal.SIGINT)
    rec.wait(timeout=60)
    sp.run(['screencapture', '-x', '-o', '-l%d' % wid, str(out.with_name('fps-score.png'))])
app.terminate()
app.wait(timeout=5)
if rec:
    sp.run(['ffmpeg', '-loglevel', 'error', '-y', '-i', str(mov), '-vf', 'scale=trunc(iw/2)*2:trunc(ih/2)*2,format=yuv420p', '-c:v', 'libx264', '-preset', 'slow', '-crf', '20', '-movflags', '+faststart', str(out)], check=True)
    mov.unlink(missing_ok=True)
print(json.dumps({'seconds': round(elapsed, 1), 'frames with a target': seen, 'frames lined up': lined_frames, 'shots fired': shots, 'score': peak, 'kill times': kills, 'deaths': deaths}))
assert peak >= 1, 'no enemy was hit'
