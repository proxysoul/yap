import json, signal, subprocess as sp, sys, time
from pathlib import Path
import AppKit as ak
from record import window_of, type_text

out = Path(sys.argv[1])
out.mkdir(parents=True, exist_ok=True)
port = '7791'
host = sp.Popen(['.play/chat/chat', 'host', 'alice', port], stdout=sp.DEVNULL, stderr=sp.DEVNULL)
hw, hb = window_of(host.pid)
time.sleep(1.5)
tls = sp.run(['openssl', 's_client', '-connect', '127.0.0.1:' + port, '-brief'], input=b'', capture_output=True, timeout=15)
(out / 'chat-tls.txt').write_text('$ openssl s_client -connect 127.0.0.1:%s -brief\n%s%s' % (port, tls.stdout.decode(), tls.stderr.decode()))
host.terminate()
host.wait(timeout=5)
host = sp.Popen(['.play/chat/chat', 'host', 'alice', port], stdout=sp.DEVNULL, stderr=sp.DEVNULL)
time.sleep(1.2)
guest = sp.Popen(['.play/chat/chat', 'join', 'bob', port], stdout=sp.DEVNULL, stderr=sp.DEVNULL)
hw, hb = window_of(host.pid)
gw, gb = window_of(guest.pid)
time.sleep(1.5)
hw, hb = window_of(host.pid)
gw, gb = window_of(guest.pid)
x0 = min(hb['X'], gb['X']); y0 = min(hb['Y'], gb['Y'])
x1 = max(hb['X'] + hb['Width'], gb['X'] + gb['Width']); y1 = max(hb['Y'] + hb['Height'], gb['Y'] + gb['Height'])
mov = out / 'chat.mov'
mov.unlink(missing_ok=True)
rec = sp.Popen(['screencapture', '-x', '-v', '-R%d,%d,%d,%d' % (x0, y0, x1 - x0, y1 - y0), str(mov)], stdin=sp.DEVNULL, stdout=sp.DEVNULL, stderr=sp.DEVNULL)
time.sleep(1.0)
def say(app, text):
    ak.NSRunningApplication.runningApplicationWithProcessIdentifier_(app.pid).activateWithOptions_(ak.NSApplicationActivateIgnoringOtherApps)
    time.sleep(0.3)
    type_text(app.pid, text + '\n', 0.05)
    time.sleep(0.8)
say(host, 'yo bob, this window is pure yap machine code')
say(guest, 'hey alice! and the bytes between us are TLS')
say(host, 'cert made by yap, signed by the Security framework')
say(guest, 'no engine, no runtime, no cap')
time.sleep(1.0)
sp.run(['screencapture', '-x', '-o', '-l%d' % hw, str(out / 'chat-host.png')])
sp.run(['screencapture', '-x', '-o', '-l%d' % gw, str(out / 'chat-guest.png')])
rec.send_signal(signal.SIGINT)
rec.wait(timeout=60)
for app in (guest, host):
    app.terminate()
    app.wait(timeout=5)
sp.run(['ffmpeg', '-loglevel', 'error', '-y', '-i', str(mov), '-vf', 'scale=trunc(iw/2)*2:trunc(ih/2)*2,format=yuv420p', '-c:v', 'libx264', '-preset', 'slow', '-crf', '20', '-movflags', '+faststart', str(out / 'chat.mp4')], check=True)
mov.unlink(missing_ok=True)
print(json.dumps({'tls': [l for l in (out / 'chat-tls.txt').read_text().splitlines() if l.startswith(('Protocol', 'Ciphersuite', 'Peer certificate'))]}))
