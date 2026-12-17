import html, re, subprocess as sp
from pathlib import Path

root = Path(__file__).resolve().parent.parent.parent
out = root / 'proof/intel'
runs = [
    ('symbols', ['games/snake.yap', '--symbols'], 'every value, block and part with its line'),
    ('map', ['games/piano.yap', '--map'], 'parts, blocks and calls with their byte cost'),
    ('uses', ['games/fps.yap', '--uses', 'score'], 'where a name is declared, written and read'),
    ('writes', ['games/fps.yap', '--writes', 'hp'], 'every line that writes a name'),
    ('brief', ['games/fps.yap', '--brief', 'score'], 'one line for an agent'),
    ('spans', ['hello.yap', '--spans'], 'line, start, size and kind of every token'),
    ('color', ['hello.yap', '--color'], 'syntax colors from the writer itself'),
]
colors = {'30': '#7a8194', '31': '#ff7b72', '32': '#b6f36a', '33': '#f2cc60', '34': '#79c0ff', '35': '#d2a8ff', '36': '#56d4dd', '37': '#e7e9ee', '90': '#7a8194', '91': '#ff7b72', '92': '#b6f36a', '93': '#f2cc60', '94': '#79c0ff', '95': '#d2a8ff', '96': '#56d4dd', '1': None}

def ansi(text):
    parts = re.split(r'\x1b\[([0-9;]*)m', text)
    res, color = '', None
    for i, p in enumerate(parts):
        if i % 2:
            codes = [c for c in p.split(';') if c]
            color = None if not codes or codes == ['0'] else next((colors[c] for c in codes if colors.get(c)), color)
        elif p:
            esc = html.escape(p)
            res += '<span style="color:%s">%s</span>' % (color, esc) if color else esc
    return res

cards = ''
for name, args, what in runs:
    r = sp.run([str(root / 'yap')] + args, cwd=root, capture_output=True, text=True)
    text = r.stdout
    (out / (name + ('.ansi' if name == 'color' else '.txt'))).write_text(text)
    lines = text.splitlines()
    shown = '\n'.join(lines[:14]) + ('\n... %d more lines' % (len(lines) - 14) if len(lines) > 14 else '')
    cards += '<div class="card"><h2>./yap %s</h2><div class="what">%s</div><pre>%s</pre></div>' % (html.escape(' '.join(args)), what, ansi(shown))
page = '''<!doctype html><meta charset="utf-8"><style>
body{margin:0;padding:26px 30px;background:#0b0d12;color:#e7e9ee;font:14px -apple-system,sans-serif;width:1240px}
h1{font-size:22px;margin:0 0 4px}.sub{color:#8a92a6;font-size:13px;margin-bottom:16px}
.grid{display:grid;grid-template-columns:1fr 1fr;gap:14px}.card{background:#11141b;border:1px solid #1f2430;border-radius:10px;padding:12px 14px;min-width:0}
h2{font:600 13px ui-monospace,Menlo,monospace;margin:0;color:#b6f36a}.what{color:#8a92a6;font-size:12px;margin:3px 0 8px}
pre{margin:0;font:11.5px/1.45 ui-monospace,Menlo,monospace;white-space:pre-wrap;word-break:break-all;color:#c9d1d9}</style>
<h1>Code intelligence inside the writer</h1><div class="sub">Real output of the shipped yap on the games and hello.yap. No language server, editor plugin or second program: the same binary that writes the machine code answers these.</div>
<div class="grid">%s</div>''' % cards
(out / 'intel.html').write_text(page)
chrome = '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'
sp.run([chrome, '--headless=new', '--disable-gpu', '--hide-scrollbars', '--force-device-scale-factor=2', '--window-size=1300,980', '--screenshot=' + str(out / 'intel.png'), 'file://' + str(out / 'intel.html')], capture_output=True)
print('ok')
