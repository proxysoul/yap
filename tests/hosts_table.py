import html, subprocess as sp, time
from pathlib import Path

root = Path(__file__).resolve().parent.parent
logs = root / 'proof/hosts'
hosts = [
    ('macos-arm64', 'macOS 27 on the Mac (M5 Pro), sandbox-exec: no network, no child processes'),
    ('linux-arm64', 'Alpine Linux arm64 in Apple container, read-only root, empty environment'),
    ('linux-x64-rosetta', 'Alpine Linux x86-64 in Apple container through Rosetta'),
    ('linux-x64-wsl', 'Ubuntu in WSL2 on a Windows 11 PC, a real x86-64 CPU'),
    ('windows-x64', 'Windows 11 over ssh, empty PATH'),
]
writers = [('yap', 'macOS arm64'), ('yap-linux', 'Linux x86-64'), ('yap-linux-arm64', 'Linux arm64'), ('yap.exe', 'Windows x86-64')]
sums = {f: sp.run(['shasum', '-a', '256', str(root / f)], capture_output=True, text=True).stdout.split()[0] for f, _ in writers}
rows = ''
summary = []
ok = True
for name, where in hosts:
    text = (logs / (name + '.log')).read_text(errors='replace') if (logs / (name + '.log')).exists() else ''
    passed = [l[6:] for l in text.splitlines() if l.startswith('pass')]
    failed = [l[6:] for l in text.splitlines() if l.startswith('FAIL')]
    done = any(l.startswith('all checks passed') for l in text.splitlines())
    good = done and not failed
    ok = ok and good
    cross = any('writers byte for byte as shipped' in p for p in passed)
    selfb = any('rebuilds itself identically' in p for p in passed)
    cells = ''.join('<td class="%s">%s</td>' % ('ok' if cross else 'bad', 'same bytes' if cross else 'no') for _ in writers)
    rows += '<tr><th>%s<small>%s</small></th><td class="%s">%s</td>%s<td class="%s">%d of %d</td></tr>' % (name, html.escape(where), 'ok' if selfb else 'bad', 'same bytes' if selfb else 'no', cells, 'ok' if good else 'bad', len(passed), len(passed) + len(failed))
    summary.append('%-18s %2d passed %d failed%s' % (name, len(passed), len(failed), '' if good else '  <- NOT CLEAN'))
head = ''.join('<th>writes %s<small>%s</small></th>' % (label, sums[f][:12]) for f, label in writers)
page = '''<!doctype html><meta charset="utf-8"><style>
body{margin:0;padding:28px 32px;background:#0b0d12;color:#e7e9ee;font:15px -apple-system,sans-serif;width:1180px}
h1{font-size:22px;margin:0 0 4px}.sub{color:#8a92a6;font-size:13px;margin-bottom:18px;line-height:1.45}
table{border-collapse:collapse;width:100%%}th,td{padding:10px;border-top:1px solid #1f2430;text-align:left;vertical-align:top}
th small,td small{display:block;color:#8a92a6;font-weight:400;font-size:11.5px;font-family:ui-monospace,Menlo,monospace;margin-top:3px}
td.ok{color:#b6f36a;font-weight:600}td.bad{color:#ff6b6b;font-weight:600}thead th{color:#8a92a6;font-size:12px}
</style><h1>One writer, every OS</h1>
<div class="sub">Each row is a machine running prove.sh (prove.ps1 on Windows) with its own shipped yap. It rebuilds itself, writes all four writers and compares every byte with the shipped files (SHA-256 under each column), then builds and runs test programs: hello exits 7, out-of-bounds writes are caught with exit 70, a file is read. No compiler, assembler or linker is installed or used on any of them. %s</div>
<table><thead><tr><th>Machine</th><th>rebuilds itself</th>%s<th>checks</th></tr></thead>%s</table>''' % (time.strftime('%Y-%m-%d %H:%M'), head, rows)
(logs / 'matrix.html').write_text(page)
(logs / 'matrix.txt').write_text('\n'.join(summary) + '\n' + '\n'.join('%s  %s' % (sums[f], f) for f, _ in writers) + '\n' + ('ALL CLEAN' if ok else 'NOT CLEAN') + '\n')
chrome = '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'
sp.run([chrome, '--headless=new', '--disable-gpu', '--hide-scrollbars', '--force-device-scale-factor=2', '--window-size=1244,520', '--screenshot=' + str(logs / 'matrix.png'), 'file://' + str(logs / 'matrix.html')], capture_output=True)
print((logs / 'matrix.txt').read_text())
