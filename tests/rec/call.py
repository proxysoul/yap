import subprocess as sp, sys, threading, time
sys.path.insert(0, 'tests')
import record as rc
host = sp.Popen(['.play/call', 'host', '7804', '17'], stdout=open('.play/call-host.log', 'w'), stderr=sp.STDOUT)
time.sleep(1.5)
def host_shot():
    time.sleep(8)
    wid, _ = rc.window_of(host.pid, timeout=5)
    sp.run(['screencapture', '-x', '-o', '-l%d' % wid, 'proof/apps/call-host.png'])
def chimes():
    for k in range(4):
        time.sleep(2.2)
        sp.run(['afplay', '/System/Library/Sounds/Glass.aiff'])
threading.Thread(target=host_shot, daemon=True).start()
threading.Thread(target=chimes, daemon=True).start()
rc.record({'cmd': ['./call', 'guest', '7804', '13'], 'seconds': 13, 'mp4': 'proof/apps/call.mp4', 'warm': 1.0, 'shots': [[7, 'proof/apps/call-guest.png']]})
host.wait(timeout=20)
print(open('.play/call-host.log').read())
