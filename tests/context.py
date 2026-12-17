from pathlib import Path
import re
import subprocess as sp
import tempfile


def query(file, *args, data=None, status=0):
    p = sp.run(['./yap', file, *args], input=data, capture_output=True, timeout=8)
    assert p.returncode == status, (args, p.returncode, p.stdout[:300], p.stderr)
    if '--color' not in args:
        assert b'\x1b' not in p.stdout
    return p.stdout.decode()


with tempfile.TemporaryDirectory() as work:
    source = Path(work)/'main.yap'
    source.write_text('use child.yap\nstash x\ntape out 8\nstash at\nset x 4\ndo tick\nink out at x\ndip 0\n')
    (source.parent/'child.yap').write_text('vibe tick\nadd x 1\nif x = 5 end\nset x x\nvibe end\ndone\n')
    summary = query(source, '--brief', 'x')
    assert ':2 stash' in summary and 'reads=3 writes=3' in summary, summary
    assert 'child.yap:2' in summary and 'child.yap:4' in summary
    assert 'add x' not in summary and len(summary.splitlines()) == 1
    assert 'calls=1' in query(source, '--brief', 'tick')
    assert 'branches=1' in query(source, '--brief', 'end')
    assert 'writes=1' in query(source, '--brief', 'out')
    assert 'reads=1 writes=1' in query(source, '--brief', 'at')
    assert 'not found' in query(source, '--brief', 'nothing', status=1)
    writes = query(source, '--writes', 'x')
    assert len(writes.splitlines()) == 3 and 'if x' not in writes and 'ink out' not in writes
    assert 'exchange worker' in query('games/hood/hood.yap', '--writes', 'reply')
    assert 'sense deltaX' in query('games/hood/hood.yap', '--writes', 'buttons')
    assert 'feel ev' in query('games/hood/hood.yap', '--writes', 'bb')
    source.write_text('stash n\n' + 'add n 1\n' * 1000)
    answer = query(source, '--brief', 'n')
    assert 'reads=1000 writes=1000' in answer and len(answer) < 280, answer
    text = '  -- café\r\nuse absent.yap\nvibe again\n  stash n\nadd n 0xF\nif n >= 3 again\nink out at words and spaces\nyap hi\n\nset n\n  incom\n'
    source.write_text(text)
    colored = query(source, '--color')
    assert '\x1b[' in colored and re.sub(r'\x1b\[[0-9;]*m', '', colored) == text
    spans = query(source, '--spans')
    assert query('-', '--spans', data=text.encode()) == spans
    seen = []
    for span in spans.splitlines():
        row, start, size, kind = span.split()
        line = text.splitlines()[int(row)-1].encode()
        seen.append((line[int(start):int(start)+int(size)].decode(), kind))
    for pair in [('again','label'),('n','definition'),('n','write'),('0xF','number'),('>=','operator'),('words and spaces','string'),('incom','invalid'),('absent.yap','string'),('-- café','comment')]:
        assert pair in seen, (pair, seen)
    assert source.read_bytes() == text.encode()
    assert query('-', '--spans', data=b'') == ''
    assert '\x1b]52' not in query('-', '--color', data=b'yap \x1b]52;c;AAAA\x07')
    print('Bounded answers, multiple outputs, stdin, live fragments, literal boundaries and source fidelity passed')
