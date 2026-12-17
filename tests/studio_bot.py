import json, math, signal, subprocess as sp, sys, time
from pathlib import Path
import AppKit as ak
import Quartz as cg
from record import window_of, type_text

photo, outdir, mp4 = sys.argv[1], Path(sys.argv[2]), Path(sys.argv[3])
outdir.mkdir(parents=True, exist_ok=True)
for f in outdir.glob('*'):
    f.unlink()
log = open(outdir.parent / 'studio-app.log', 'w')
app = sp.Popen(['.play/studio', photo, str(outdir.resolve())], stderr=log)
wid, b = window_of(app.pid)
ak.NSRunningApplication.runningApplicationWithProcessIdentifier_(app.pid).activateWithOptions_(ak.NSApplicationActivateIgnoringOtherApps)
time.sleep(1.0)
wid, b = window_of(app.pid)
top = b['Y'] + b['Height'] - 600
def at(x, y):
    return (b['X'] + x, top + y)
def mouse(kind, x, y):
    cg.CGEventPost(cg.kCGHIDEventTap, cg.CGEventCreateMouseEvent(None, kind, at(x, y), cg.kCGMouseButtonLeft))
def click(x, y):
    mouse(cg.kCGEventLeftMouseDown, x, y)
    time.sleep(0.05)
    mouse(cg.kCGEventLeftMouseUp, x, y)
    time.sleep(0.25)
def stroke(points, gap=0.02):
    mouse(cg.kCGEventLeftMouseDown, *points[0])
    for p in points[1:]:
        time.sleep(gap)
        mouse(cg.kCGEventLeftMouseDragged, *p)
    time.sleep(0.03)
    mouse(cg.kCGEventLeftMouseUp, *points[-1])
    time.sleep(0.4)
def line(x0, y0, x1, y1, n=24):
    return [(x0 + (x1 - x0) * k / n, y0 + (y1 - y0) * k / n) for k in range(n + 1)]
def arc(cx, cy, r, a0, a1, n=40):
    return [(cx + r * math.cos(a0 + (a1 - a0) * k / n), cy + r * math.sin(a0 + (a1 - a0) * k / n)) for k in range(n + 1)]
rect = '%d,%d,%d,%d' % (b['X'], b['Y'], b['Width'], b['Height'])
mov = mp4.with_suffix('.mov')
mov.unlink(missing_ok=True)
rec = sp.Popen(['screencapture', '-x', '-v', '-R' + rect, str(mov)], stdin=sp.DEVNULL, stdout=sp.DEVNULL, stderr=sp.DEVNULL)
time.sleep(1.0)
click(16 + 44 * 1 + 18, 186 + 18)
click(140, 140)
ox, oy = 210, 64
stroke(line(ox + 120, oy + 140, ox + 160, oy + 220))
stroke(line(ox + 200, oy + 140, ox + 160, oy + 220))
stroke(line(ox + 160, oy + 220, ox + 160, oy + 320))
stroke(line(ox + 240, oy + 320, ox + 290, oy + 140))
stroke(line(ox + 290, oy + 140, ox + 340, oy + 320))
stroke(line(ox + 262, oy + 250, ox + 318, oy + 250))
stroke(line(ox + 390, oy + 320, ox + 390, oy + 140))
stroke(arc(ox + 390, oy + 185, 45, -math.pi / 2, math.pi / 2))
click(100, 300 + 36 * 2 + 16)
click(16 + 44 * 1 + 18, 186 + 44 + 18)
click(190, 140)
stroke(arc(ox + 600, oy + 260, 110, 0, 2 * math.pi, 60))
stroke(line(ox + 520, oy + 420, ox + 700, oy + 420))
time.sleep(0.6)
shots = {}
sp.run(['screencapture', '-x', '-o', '-l%d' % wid, str(mp4.with_name('studio-layers.png'))])
click(32, 300 + 16)
time.sleep(0.6)
sp.run(['screencapture', '-x', '-o', '-l%d' % wid, str(mp4.with_name('studio-photo-hidden.png'))])
click(32, 300 + 16)
click(100, 300 + 36 + 16)
click(140, 85)
click(140, 140)
stroke(line(ox + 150, oy + 270, ox + 175, oy + 270))
time.sleep(0.4)
click(850, 22)
time.sleep(1.5)
sp.run(['screencapture', '-x', '-o', '-l%d' % wid, str(mp4.with_name('studio.png'))])
time.sleep(0.8)
rec.send_signal(signal.SIGINT)
rec.wait(timeout=60)
code = app.poll()
app.terminate()
app.wait(timeout=5)
print('app exit before end:', code)
sp.run(['ffmpeg', '-loglevel', 'error', '-y', '-i', str(mov), '-vf', 'scale=trunc(iw/2)*2:trunc(ih/2)*2,format=yuv420p', '-c:v', 'libx264', '-preset', 'slow', '-crf', '20', '-movflags', '+faststart', str(mp4)], check=True)
mov.unlink(missing_ok=True)
print(json.dumps({f.name: f.stat().st_size for f in sorted(outdir.glob('*'))}))
