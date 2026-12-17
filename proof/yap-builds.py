#!/usr/bin/env python3
import base64, hashlib, json, os, re, statistics, struct, subprocess as sp, time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
os.chdir(ROOT)
WORK = ROOT / '.play' / 'proof'
WORK.mkdir(parents=True, exist_ok=True)
HOST = os.environ.get('YAP_WIN', '')
WIN_HOME = os.environ.get('YAP_WIN_HOME', '')
OPTS = os.environ.get('YAP_SSH_OPTS', '').split()
SSH = ['ssh', '-q', '-o', 'BatchMode=yes', '-o', 'ConnectTimeout=6', *OPTS, HOST]
SCP = ['scp', '-q', '-o', 'BatchMode=yes', '-o', 'ConnectTimeout=6', *OPTS]
NO_WINDOWS = 'no Windows machine set (YAP_WIN, YAP_WIN_HOME), so not run'
PROGRAM = 'tests/x64.yap'
CPP = 'tests/x64.cpp'
TARGETS = [('mac', 'Mac · ARM64 · Mach-O', 'x64'), ('linux', 'Linux · x86-64 · ELF', 'x64.elf'), ('windows', 'Windows · x86-64 · PE', 'x64.exe')]
WSL_HOME = '/mnt/' + WIN_HOME[:1].lower() + WIN_HOME[2:]
LINUX_RUN = 'wsl -e sh -c "cd ' + WSL_HOME + ' && chmod +x x64.elf && ./x64.elf; echo exit=`$?"'


def run(cmd, timeout=120, **kw):
    return sp.run(cmd, capture_output=True, text=True, timeout=timeout, **kw)


def median_ms(cmd, n=9):
    times = []
    for _ in range(n):
        start = time.perf_counter_ns()
        sp.run(cmd, capture_output=True, check=True)
        times.append((time.perf_counter_ns() - start) / 1e6)
    return round(statistics.median(times), 2), round(min(times), 2), round(max(times), 2)


def listing(path, out, target):
    text = run(['./yap', path, out, target, 'lines']).stdout
    rows = []
    for line in text.splitlines():
        part = line.split()
        if len(part) == 4 and part[0] == 'line':
            rows.append({'line': int(part[1]), 'start': int(part[2]), 'size': int(part[3])})
    return rows


def code_start(path, target):
    data = Path(path).read_bytes()
    if target == 'mac':
        entry = int(re.search(r'entryoff (\d+)', run(['otool', '-l', path]).stdout).group(1))
        return 0x100000000 + entry, entry
    if target == 'windows':
        pe = struct.unpack_from('<I', data, 0x3C)[0]
        opt = pe + 24
        entry = struct.unpack_from('<I', data, opt + 16)[0]
        base = struct.unpack_from('<Q', data, opt + 24)[0]
        count = struct.unpack_from('<H', data, pe + 6)[0]
        size = struct.unpack_from('<H', data, pe + 20)[0]
        table = opt + size
        for i in range(count):
            at = table + 40 * i
            vsize, va, rawsize, raw = struct.unpack_from('<IIII', data, at + 8)
            if va <= entry < va + max(vsize, rawsize):
                return base + entry, raw + entry - va
    entry = struct.unpack_from('<Q', data, 0x18)[0]
    phoff = struct.unpack_from('<Q', data, 0x20)[0]
    size, count = struct.unpack_from('<HH', data, 0x36)
    for i in range(count):
        kind, flags, offset, vaddr, paddr, filesz = struct.unpack_from('<IIQQQQ', data, phoff + size * i)
        if kind == 1 and vaddr <= entry < vaddr + filesz:
            return entry, offset + entry - vaddr
    raise SystemExit('entry not found')


def disassemble(path, target):
    cmd = ['objdump', '-d', path] if target == 'mac' else ['objdump', '-d', '--x86-asm-syntax=intel', path]
    rows = []
    for line in run(cmd).stdout.splitlines():
        m = re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2} )+|[0-9a-f]{8} )\s*(.*)$', line)
        if m:
            text = m.group(3).split('#')[0].split('<')[0].strip()
            rows.append((int(m.group(1), 16), m.group(2).strip(), re.sub(r'\s+', ' ', text)))
    return cmd, rows


def target_data(path, target, label, name, literal=None):
    out = str(WORK / name)
    rows = listing(path, out, target)
    data = Path(out).read_bytes()
    va, fileoff = code_start(out, target)
    cmd, instructions = disassemble(out, target)
    first = min(r['start'] for r in rows)
    last = max(r['start'] + r['size'] for r in rows)
    found = data.find(literal, fileoff + last) if literal else -1
    stop = (found - fileoff) if found > 0 else last
    owner = {}
    for r in rows:
        for b in range(r['start'], r['start'] + r['size']):
            owner[b] = r['line']
    listed = []
    for addr, raw, text in instructions:
        off = addr - va
        if off < 0 or off >= stop:
            continue
        if target == 'mac':
            hexbytes = ' '.join(f'{b:02x}' for b in int(raw, 16).to_bytes(4, 'little'))
        else:
            hexbytes = raw
        line = owner.get(off, 0 if off < first else -1)
        listed.append({'off': off, 'addr': f'{addr:x}', 'raw': raw, 'bytes': hexbytes, 'asm': text, 'line': line})
    build = median_ms(['./yap', path, out] + ([] if target == 'mac' else [target]))
    return {'label': label, 'file': name, 'size': len(data), 'sha256': hashlib.sha256(data).hexdigest(), 'codeStart': f'{va:x}', 'codeFileOffset': fileoff,
            'lines': rows, 'instructions': listed, 'disassembler': ' '.join(cmd).replace(str(WORK), '.play/proof'), 'buildMs': build, 'prologue': first, 'end': stop}


def mac_extras(info, out):
    sign = run(['codesign', '-dv', '--verbose=4', out]).stderr.strip().splitlines()
    verify = run(['codesign', '--verify', '--strict', out])
    info['signature'] = [l for l in sign if l.split('=')[0] in ('Format', 'CodeDirectory v', 'Hash type', 'CDHash', 'Signature', 'Page size')]
    info['verify'] = 'codesign --verify --strict: ' + ('valid' if verify.returncode == 0 else verify.stderr.strip())
    info['loadCommands'] = re.findall(r'cmd (LC_\w+)', run(['otool', '-l', out]).stdout)
    info['libraries'] = [l.strip() for l in run(['otool', '-L', out]).stdout.splitlines()[1:]]


def pe_imports(out):
    dlls, current = [], None
    for line in run(['objdump', '-p', out]).stdout.splitlines():
        m = re.match(r'\s*DLL Name: (\S+)', line)
        if m:
            current = {'dll': m.group(1), 'functions': []}
            dlls.append(current)
            continue
        m = re.match(r'\s+\d+\s+(\w+)$', line)
        if m and current is not None:
            current['functions'].append(m.group(1))
    return dlls


def remote(command):
    r = run(SSH + [command], timeout=60)
    return r.stdout.replace('\r', '').strip(), r.returncode


def split_exit(text):
    body, _, code = text.rpartition('exit=')
    code = code.strip()
    return body, int(code) if code.isdigit() else None


def run_targets():
    result = {}
    start = time.perf_counter_ns()
    r = sp.run([str(WORK / 'x64')], capture_output=True, text=True)
    result['mac'] = {'stdout': r.stdout, 'exit': r.returncode, 'where': 'this Mac (Apple Silicon)', 'ms': round((time.perf_counter_ns() - start) / 1e6, 2)}
    if not HOST or not WIN_HOME:
        result['windows'] = result['linux'] = {'stdout': '', 'exit': None, 'where': NO_WINDOWS}
        return result
    up = run(SCP + [str(WORK / 'x64.exe'), str(WORK / 'x64.elf'), HOST + ':' + WIN_HOME + '/'], timeout=60)
    if up.returncode:
        result['windows'] = result['linux'] = {'stdout': '', 'exit': None, 'where': 'Windows PC unreachable, so not run'}
        return result
    body, code = split_exit(remote('cd ' + WIN_HOME + '; ./x64.exe; "exit=$LASTEXITCODE"')[0])
    result['windows'] = {'stdout': body, 'exit': code, 'where': 'Windows 11 PC over ssh'}
    body, code = split_exit(remote(LINUX_RUN)[0])
    result['linux'] = {'stdout': body, 'exit': code, 'where': 'Ubuntu on WSL over ssh'}
    return result


def clang_pipeline():
    c = WORK / 'cpp'
    c.mkdir(exist_ok=True)
    stages = []

    def stage(name, what, cmd, product, measure):
        ms = median_ms(cmd, 5)
        stages.append({'name': name, 'what': what, 'cmd': ' '.join(cmd).replace(str(WORK), '.play/proof'), 'ms': ms, 'product': product, 'measure': measure()})
    ii, ll0, ll2, s, o, exe = c / 'x64.ii', c / 'x64.O0.ll', c / 'x64.O2.ll', c / 'x64.s', c / 'x64.o', c / 'x64cpp'

    def lines(p):
        return len(p.read_text(errors='ignore').splitlines())
    stage('preprocess', 'expand #include <cstdio>', ['clang++', '-E', CPP, '-o', str(ii)], ii.name, lambda: f'{ii.stat().st_size:,} bytes, {lines(ii):,} lines')
    ast = run(['clang++', '-fsyntax-only', '-fno-color-diagnostics', '-Xclang', '-ast-dump', CPP]).stdout
    stage('parse to AST', 'build the syntax tree and check types', ['clang++', '-fsyntax-only', CPP], 'in memory', lambda: f'{len(ast.splitlines()):,} AST nodes in the -ast-dump')
    stage('IR', 'lower the tree to LLVM IR', ['clang++', '-S', '-emit-llvm', '-O0', CPP, '-o', str(ll0)], ll0.name, lambda: f'{lines(ll0):,} lines of IR')
    passes = run(['clang++', '-O2', '-c', CPP, '-o', '/dev/null', '-Xclang', '-fdebug-pass-manager']).stderr
    runs = [l for l in passes.splitlines() if l.startswith('Running pass:')]
    names = {l.split(':', 1)[1].split(' on ')[0].strip() for l in runs}
    stage('optimize', 'run the -O2 pass pipeline', ['clang++', '-S', '-emit-llvm', '-O2', CPP, '-o', str(ll2)], ll2.name, lambda: f'{len(runs):,} pass runs, {len(names)} distinct passes, {lines(ll2):,} lines of IR left')
    stage('assembly', 'instruction selection and register allocation', ['clang++', '-O2', '-S', CPP, '-o', str(s)], s.name, lambda: f'{lines(s):,} lines of assembly text')
    stage('assembler', 'turn assembly text into an object file', ['clang++', '-c', str(s), '-o', str(o)], o.name, lambda: f'{o.stat().st_size:,} byte object file')
    link = run(['clang++', '-###', str(o), '-o', str(exe)]).stderr
    linker = next((l.strip().split('"')[1] for l in link.splitlines() if l.strip().startswith('"') and l.strip().split('"')[1].endswith('/ld')), 'ld')
    stage('linker', 'resolve symbols against libc++ and libSystem, write and sign', ['clang++', str(o), '-o', str(exe)], exe.name, lambda: f'{exe.stat().st_size:,} bytes, linked by {Path(linker).name}')
    r = run([str(exe)])
    whole2 = median_ms(['clang++', '-O2', CPP, '-o', str(c / 'whole2')], 5)
    whole3 = median_ms(['clang++', '-O3', CPP, '-o', str(c / 'whole3')], 5)
    return {'stages': stages, 'libraries': [l.strip() for l in run(['otool', '-L', str(exe)]).stdout.splitlines()[1:]], 'run': {'stdout': r.stdout, 'exit': r.returncode},
            'wholeO2': whole2, 'wholeO3': whole3, 'size': (c / 'whole2').stat().st_size, 'version': run(['clang++', '--version']).stdout.splitlines()[0]}


def plugs():
    win = target_data('tests/plug.yap', 'windows', 'Windows · x86-64 · PE', 'plug.exe', b'kernel32.dll\x00GetCurrentProcessId')
    src = Path('tests/plug.yap').read_text().splitlines()
    keep = {r['line'] for r in win['lines'] if src[r['line'] - 1].split()[0] in ('plug', 'hook', 'ring', 'slurp', 'dump')}
    win['instructions'] = [i for i in win['instructions'] if i['line'] in keep]
    win['imports'] = pe_imports(str(WORK / 'plug.exe'))
    if HOST and WIN_HOME:
        up = run(SCP + [str(WORK / 'plug.exe'), HOST + ':' + WIN_HOME + '/'], timeout=60)
        win['run'] = remote('cd ' + WIN_HOME + '; ./plug.exe; "exit=$LASTEXITCODE"')[0] if up.returncode == 0 else 'Windows PC unreachable, so not run'
    else:
        win['run'] = NO_WINDOWS
    win['source'] = src
    piano = str(WORK / 'piano')
    rows = listing('games/piano.yap', piano, 'mac')
    psrc = Path('games/piano.yap').read_text().splitlines()
    words = ('amp', 'bump', 'window', 'paint', 'feel')
    used = [{'line': r['line'], 'text': psrc[r['line'] - 1], 'size': r['size']} for r in rows if psrc[r['line'] - 1].split() and psrc[r['line'] - 1].split()[0] in words]
    return {'windows': win, 'mac': {'used': used, 'libraries': [l.strip() for l in run(['otool', '-L', piano]).stdout.splitlines()[1:]], 'size': Path(piano).stat().st_size}}


def intelligence():
    out = str(WORK / 'x64')
    result = []
    for ask in (['--map'], ['--find', 'sum'], ['--uses', 'a'], ['--part', 'twice'], ['--pc', '1088', out]):
        start = time.perf_counter_ns()
        r = run(['./yap', PROGRAM] + ask)
        ms = round((time.perf_counter_ns() - start) / 1e6, 1)
        result.append({'cmd': './yap ' + PROGRAM + ' ' + ' '.join(a.replace(str(WORK), '.play/proof') for a in ask), 'out': (r.stdout + r.stderr).strip(), 'ms': ms})
    return result


def physics():
    text = run(['sh', 'bench/physics.sh'], timeout=900).stdout
    rows = {}
    for line in text.splitlines():
        m = re.match(r'(\w+) (bench|par) ([\d.]+) ms \[([\d.]+), ([\d.]+)\] ([\d.]+) Gcy ([\d.]+) Gins', line)
        if m:
            rows.setdefault(m.group(2), []).append({'name': m.group(1), 'ms': float(m.group(3)), 'min': float(m.group(4)), 'max': float(m.group(5)), 'gcy': float(m.group(6)), 'gins': float(m.group(7))})
    return {'rows': rows, 'tokens': dict(re.findall(r'^(\S+) lines=\d+ tokens=(\d+)', text, re.M)), 'raw': text}


def anatomy():
    src = Path('yap.yap').read_text().splitlines()

    def where(pattern):
        for i, line in enumerate(src, 1):
            if re.search(pattern, line):
                return f'yap.yap:{i}'
        return 'not found'
    return [
        ['Lexer', 'yes, tiny', where(r'^vibe split$'), 'Splits one line at spaces into at most 16 tokens. Tokens are words, names, numbers, characters or the rest-of-line text.'],
        ['Parser and grammar', 'no grammar', where(r'^vibe headword$'), 'The first token picks the word; the word checks its own part count. No nesting, no expressions, no precedence.'],
        ['Syntax tree (AST)', 'no', where(r'^row tokS'), 'The only per-line structure is 17 token slots, reused for every line.'],
        ['Symbol table', 'yes', where(r'^vibe d_add$'), 'Pass 1 records every stash, row and tape with its kind, address and size.'],
        ['Intermediate code (IR)', 'no', where(r'^-- pass 2'), 'Pass 2 writes instruction words straight into the code buffer.'],
        ['Instruction selection', 'fixed template per word', where(r'^vibe w_math$'), 'Each word has a fixed byte template with a few shape variants: register or memory slot, constant or value.'],
        ['Register allocation', 'static pinning only', where(r'^row pool 18$'), 'ARM64: the first 18 stash values get fixed registers in declaration order. No liveness analysis. x86-64: every value lives in memory.'],
        ['Optimization passes', 'none; two local rules', where(r'^vibe ei_proven$'), 'A bounds check is dropped when the index was just compared against a bound that fits the block, and a row address is reused across lines. No inlining, unrolling, common subexpressions or vectorizing.'],
        ['Assembler', 'no', where(r'^-- instruction builders$'), 'Encodings are numbers in the writer source (push code pc 0x...). No assembly text exists at any point.'],
        ['Object files and linker', 'no; it lays out the single file itself', where(r'^-- patch jumps'), 'Jumps, branches and addresses are patched in place. A program is one module, so there is nothing to link.'],
        ['Executable writers', 'yes: Mach-O, ELF, PE', where(r'^-- Mach-O header'), 'Headers, load commands, sections and import tables are written byte by byte. ELF ' + where(r'^vibe lx_image$') + ', PE ' + where(r'^-- Windows on x86-64')],
        ['Code signing', 'yes, its own SHA-256', where(r'^-- ad-hoc code signature'), 'Ad-hoc signature: SHA-256 of every 4 KiB page, computed by Yap code.'],
        ['Runtime', 'none', where(r'^vibe e_sys$'), 'No garbage collector, allocator or runtime library. Mac programs make system calls, but macOS still loads dyld and libSystem. Windows programs call kernel32.'],
    ]


def self_host():
    fresh = WORK / 'yap.self'
    ms = median_ms(['./yap', 'yap.yap', str(fresh)], 5)
    lines = sum(len(Path(f).read_text().splitlines()) for f in ('yap.yap', 'apple.yap', 'debug.yap'))
    return {'ms': ms, 'identical': Path('yap').read_bytes() == fresh.read_bytes(), 'lines': lines, 'size': fresh.stat().st_size, 'sha256': hashlib.sha256(fresh.read_bytes()).hexdigest()}


def goals():
    return [
        ['Builds to machine code on Mac, Linux and Windows', 'done', 'This page: one source, three native files, three real runs.'],
        ['The writer builds itself byte for byte', 'done', 'Self-host check on this page and in prove.sh.'],
        ['OS plugs: call any Windows DLL and COM object', 'done', 'plug, hook, ring, poke and aim drive kernel32, DirectX 12, Vulkan and WIC.'],
        ['DirectX 12 frame on the RTX 5070 Ti', 'done', 'proof/gpu/dx12.png: 1920x1080, 4x MSAA, 4096 shadows, 1.2-2.1 ms per frame; 150-frame flythrough video.'],
        ['Vulkan frame on the RTX 5070 Ti', 'done', 'proof/gpu/vulkan.png, same HLSL through SPIR-V, 3.96/765 mean difference from the DirectX frame.'],
        ['Faster than C++ on one core', 'measured on one benchmark', 'Physics benchmark on this page, same 600-frame trace as C++. One benchmark is not a general claim.'],
        ['Agent token cost against C++ and JS', 'measured, cut, still higher', 'Haiku 18/18 every round (proof/agent-haiku). Cost against C++ fell from 6.2x to 3.5x once yap could teach its words. C++ and JS are still cheaper.'],
        ['Code intelligence without an LSP', 'done', '--brief, --writes, --uses, --part, --color, --spans from the writer; brief answers are 20-33 tokens.'],
        ['Hardening and sandboxing', 'deferred by the owner', 'Parked on purpose.'],
    ]


def main():
    targets = {key: target_data(PROGRAM, key, label, name, b'sum=') for key, label, name in TARGETS}
    mac_extras(targets['mac'], str(WORK / 'x64'))
    targets['windows']['imports'] = pe_imports(str(WORK / 'x64.exe'))
    targets['linux']['headers'] = [l.strip().replace(str(WORK), '.play/proof') for l in run(['objdump', '-p', str(WORK / 'x64.elf')]).stdout.splitlines() if l.strip()][:8]
    for key, result in run_targets().items():
        targets[key]['run'] = result
    data = {'generated': time.strftime('%Y-%m-%d %H:%M %Z'), 'program': PROGRAM, 'source': Path(PROGRAM).read_text().splitlines(), 'cppSource': Path(CPP).read_text().splitlines(),
            'targets': targets, 'clang': clang_pipeline(), 'plugs': plugs(), 'intelligence': intelligence(), 'physics': physics(), 'anatomy': anatomy(),
            'selfHost': self_host(), 'goals': goals()}
    shot = Path('proof/images/proof-piano.png')
    if shot.exists():
        sp.run(['sips', '-s', 'format', 'jpeg', '-Z', '900', str(shot), '--out', str(WORK / 'piano.jpg')], capture_output=True)
        data['pianoShot'] = base64.b64encode((WORK / 'piano.jpg').read_bytes()).decode()
    (ROOT / 'proof' / 'yap-builds.json').write_text(json.dumps({k: v for k, v in data.items() if k != 'pianoShot'}, indent=1))
    page = (ROOT / 'proof' / 'yap-builds.template.html').read_text().replace('__DATA__', json.dumps(data).replace('</', '<\\/'))
    (ROOT / 'proof' / 'yap-builds.html').write_text(page)
    print('wrote proof/yap-builds.html', len(page), 'bytes')


main()
