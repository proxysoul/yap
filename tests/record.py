import json, signal, subprocess as sp, sys, threading, time
from pathlib import Path
import AppKit as ak
import Quartz as cg


def window_of(pid, timeout=30):
    end = time.time() + timeout
    while time.time() < end:
        for w in cg.CGWindowListCopyWindowInfo(cg.kCGWindowListOptionOnScreenOnly, cg.kCGNullWindowID) or []:
            if w.get('kCGWindowOwnerPID') == pid and w.get('kCGWindowLayer') == 0:
                b = w['kCGWindowBounds']
                if b['Width'] > 100 and b['Height'] > 100:
                    return int(w['kCGWindowNumber']), b
        time.sleep(0.2)
    raise SystemExit('no window for pid %d' % pid)


def key(pid, code, down):
    event = cg.CGEventCreateKeyboardEvent(None, code, down)
    cg.CGEventSetFlags(event, 0)
    cg.CGEventPostToPid(pid, event)


def type_text(pid, text, gap=0.04):
    for ch in text:
        code = 36 if ch == '\n' else 0
        for down in (True, False):
            event = cg.CGEventCreateKeyboardEvent(None, code, down)
            cg.CGEventSetFlags(event, 0)
            if ch != '\n':
                cg.CGEventKeyboardSetUnicodeString(event, 1, ch)
            cg.CGEventPostToPid(pid, event)
        time.sleep(gap)


def play(pid, keys, start):
    for item in keys:
        delay = start + item[0] - time.time()
        if delay > 0:
            time.sleep(delay)
        if isinstance(item[1], str):
            type_text(pid, item[1])
            continue
        key(pid, item[1], True)
        time.sleep(item[2])
        key(pid, item[1], False)


def record(spec):
    app = sp.Popen(spec['cmd'], stdout=sp.DEVNULL, stderr=sp.DEVNULL)
    try:
        wid, bounds = window_of(app.pid)
        running = ak.NSRunningApplication.runningApplicationWithProcessIdentifier_(app.pid)
        running.activateWithOptions_(ak.NSApplicationActivateIgnoringOtherApps)
        time.sleep(spec.get('warm', 1.0))
        wid, bounds = window_of(app.pid)
        rect = '%d,%d,%d,%d' % (bounds['X'], bounds['Y'], bounds['Width'], bounds['Height'])
        mov = Path(spec['mp4']).with_suffix('.mov')
        mov.unlink(missing_ok=True)
        rec = sp.Popen(['screencapture', '-x', '-v', '-R' + rect, str(mov)], stdin=sp.DEVNULL, stdout=sp.DEVNULL, stderr=sp.DEVNULL)
        start = time.time()
        threading.Thread(target=play, args=(app.pid, spec.get('keys', []), start), daemon=True).start()
        for at, path in spec.get('shots', []):
            delay = start + at - time.time()
            if delay > 0:
                time.sleep(delay)
            if app.poll() is not None:
                print(json.dumps({'shot skipped, program ended': path, 'exit': app.returncode}))
                continue
            wid, _ = window_of(app.pid, timeout=3)
            shot = sp.run(['screencapture', '-x', '-o', '-l%d' % wid, path])
            if shot.returncode:
                print(json.dumps({'shot failed': path}))
        while time.time() < start + spec['seconds'] and app.poll() is None:
            time.sleep(0.02)
        ended = time.time() - start
        rec.send_signal(signal.SIGINT)
        rec.wait(timeout=60)
        alive = app.poll() is None
        keep = ended if alive else max(ended - 0.4, 0.5)
    finally:
        if app.poll() is None:
            app.terminate()
            try:
                app.wait(timeout=5)
            except sp.TimeoutExpired:
                app.kill()
    sp.run(['ffmpeg', '-loglevel', 'error', '-y', '-i', str(mov), '-t', '%.2f' % keep, '-vf', 'scale=trunc(iw/2)*2:trunc(ih/2)*2,format=yuv420p', '-c:v', 'libx264', '-preset', 'slow', '-crf', '20', '-movflags', '+faststart', spec['mp4']], check=True)
    mov.unlink(missing_ok=True)
    for at, path in spec.get('frames', []):
        sp.run(['ffmpeg', '-loglevel', 'error', '-y', '-ss', str(at), '-i', spec['mp4'], '-frames:v', '1', path], check=True)
    probe = sp.run(['ffprobe', '-v', 'error', '-show_entries', 'format=duration:stream=width,height,nb_frames', '-of', 'json', spec['mp4']], capture_output=True, text=True).stdout
    info = json.loads(probe)
    stream = info['streams'][0]
    print(json.dumps({'mp4': spec['mp4'], 'seconds': round(float(info['format']['duration']), 2), 'size': '%dx%d' % (stream['width'], stream['height']), 'frames': stream.get('nb_frames'), 'window': rect, 'alive at end': alive, 'shots': [p for _, p in spec.get('shots', []) + spec.get('frames', [])]}))


if __name__ == '__main__':
    for spec in json.loads(Path(sys.argv[1]).read_text()):
        record(spec)
