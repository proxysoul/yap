import html, re, subprocess as sp, time
from pathlib import Path

root = Path(__file__).resolve().parent.parent
text = sp.run(['sh', 'bench/physics.sh'], cwd=root, capture_output=True, text=True, timeout=900).stdout
(root / 'proof/bench/physics.txt').write_text(text)
chip = sp.run(['sysctl', '-n', 'machdep.cpu.brand_string'], capture_output=True, text=True).stdout.strip()
clang = sp.run(['clang++', '--version'], capture_output=True, text=True).stdout.splitlines()[0]
names = {'cpp': 'C++ -O2, bitwise integer sqrt', 'hardware': 'C++ -O2, hardware sqrt', 'tuned': 'C++ -O2, hardware sqrt, squared limits', 'tuned3': 'C++ -O3, hardware sqrt, squared limits', 'yap': 'Yap'}
rows = []
for line in text.splitlines():
    m = re.match(r'(\w+) (bench|par) ([\d.]+) ms \[([\d.]+), ([\d.]+)\] ([\d.]+) Gcy ([\d.]+) Gins (\d+) B RSS', line)
    if m:
        rows.append(m.groups())
checks = [l for l in text.splitlines() if 'trace OK' in l]
body = ''
for mode, title in (('bench', 'One core'), ('par', 'All cores (team/meet, threads in C++)')):
    body += '<h2>%s</h2><table><tr><th>Program</th><th>Median</th><th>Fastest .. slowest</th><th>Cycles</th><th>Instructions</th><th>Peak memory</th></tr>' % title
    for name, kind, ms, lo, hi, gcy, gins, rss in rows:
        if kind != mode:
            continue
        cls = ' class="yap"' if name == 'yap' else ''
        body += '<tr%s><td>%s</td><td>%s ms</td><td>%s .. %s ms</td><td>%s G</td><td>%s G</td><td>%.2f MB</td></tr>' % (cls, names.get(name, name), ms, lo, hi, gcy, gins, int(rss) / 1048576)
    body += '</table>'
page = '''<!doctype html><meta charset="utf-8"><style>
body{margin:0;padding:28px 32px;background:#0b0d12;color:#e7e9ee;font:15px -apple-system,BlinkMacSystemFont,sans-serif;width:980px}
h1{font-size:22px;margin:0 0 4px}h2{font-size:15px;margin:22px 0 8px;color:#8a92a6;text-transform:uppercase;letter-spacing:.06em}
.sub{color:#8a92a6;font-size:13px}table{border-collapse:collapse;width:100%%}td,th{padding:8px 10px;border-top:1px solid #1f2430;text-align:right;font-family:ui-monospace,Menlo,monospace;font-size:13.5px}
td:first-child,th:first-child{text-align:left;font-family:inherit}th{color:#8a92a6;font-size:12px}tr.yap td{color:#b6f36a;font-weight:600}
.checks{margin-top:18px;font-family:ui-monospace,Menlo,monospace;font-size:12px;color:#8a92a6;white-space:pre}</style>
<h1>Physics benchmark: Yap against clang++</h1>
<div class="sub">%s · %s · median of 9 timed runs after a warm-up, order rotated each round · cycles, instructions and memory from /usr/bin/time -l · %s</div>
%s<div class="checks">%s</div>''' % (html.escape(chip), html.escape(clang), time.strftime('%Y-%m-%d %H:%M'), body, html.escape('\n'.join(checks)) + '\nevery program prints the same 600-frame trace (sha256 checked) before it is timed\nall programs run the same algorithm, including the early exits for a resting braid and for settled links')
(root / 'proof/bench/physics-table.html').write_text(page)
chrome = '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'
sp.run([chrome, '--headless=new', '--disable-gpu', '--hide-scrollbars', '--force-device-scale-factor=2', '--window-size=1044,760', '--screenshot=' + str(root / 'proof/bench/physics-table.png'), 'file://' + str(root / 'proof/bench/physics-table.html')], capture_output=True)
print(text[-900:])
