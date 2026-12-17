from pathlib import Path
import re
import subprocess as sp
import tempfile


def run(*args, status=0):
    p = sp.run(args, capture_output=True, timeout=10)
    assert p.returncode == status, (args, p.returncode, p.stdout, p.stderr)
    return (p.stdout + p.stderr).decode()


with tempfile.TemporaryDirectory() as work:
    root = Path(work)
    program = root / 'main.yap'
    part = root / 'read.yap'
    binary = root / 'plain'
    debug = root / 'debug'
    program.write_text('use read.yap\nstash i\nrow r 3\nset i 3\ndo fetch\ndip 0\n')
    part.write_text('vibe fetch\n\ngrab i r i\ndone')
    run('./yap', program, binary)
    run('./yap', program, '--debug', debug)
    assert run(binary, status=70) == 'yap: out of bounds (or arg/file bigger than its tape). --debug \n'
    failure = run(debug, status=70)
    assert 'read.yap:3 ' in failure and 'yap: out of bounds' in failure, failure
    pc = int(re.search(r'pc=(\d+)', failure)[1])
    for exe in (binary, debug):
        listing = run('otool', '-tvV', exe)
        assert re.search(fr'^{0x100000000 + pc:016x}\s+b\.hs\s', listing, re.M), listing
    for n in (str(pc), hex(pc)):
        hit = run('./yap', program, '--pc', n, binary)
        assert 'read.yap:3 ' in hit and 'fetch' in hit and 'grab i r i' in hit, hit
    assert 'hello.yap:1 ' in run('./yap', 'hello.yap', '--pc', '0x41c')
    assert 'hello.yap:2 ' in run('./yap', 'hello.yap', '--pc', '1072')
    assert 'hello.yap:3 ' in run('./yap', 'hello.yap', '--pc', '0x44c')
    for invalid in ('1024', '0x450', '0x44d', '0x', '123junk', '-1', '0x10000041c', '4294968348'):
        run('./yap', 'hello.yap', '--pc', invalid, status=1)
    part.write_text('vibe fetch\nset i 0\ngrab i r i\ndone\n')
    assert 'does not match' in run('./yap', program, '--pc', hex(pc), binary, status=1)
    print(f'Native trap at {hex(pc)} resolved to {hit.strip()}; stale binary rejected')
