import json, os, random, re, signal, struct, subprocess, sys, tempfile, time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / 'tests'))
import bytecheck

YAP = str(ROOT / 'yap')
CORPUS = ['hello.yap', 'tests/words.yap', 'tests/files.yap', 'games/snake.yap', 'bench/physics.yap', 'tests/endmark.yap']
EDGE = ['0', '1', '2', '3', '4', '7', '8', '255', '256', '4095', '4096', '65535', '65536', '0x7FFFFFFF', '0x80000000', '0xFFFFFFFE', '0xFFFFFFFF']
TRAP_WORDS = (b'out of bounds', b'stack', b'check')


def mutate(lines, rng):
    lines = list(lines)
    words = sorted({l.split()[0] for l in lines if l.split() and not l.startswith('--')})
    names = sorted({t for l in lines for t in l.split()[1:] if re.fullmatch(r'[A-Za-z_]\w*', t)})
    for _ in range(rng.randint(1, 3)):
        if not lines:
            break
        k = rng.randrange(len(lines))
        toks = lines[k].split()
        op = rng.randrange(8)
        if op == 0:
            del lines[k]
        elif op == 1:
            lines.insert(k, lines[k])
        elif op == 2 and k + 1 < len(lines):
            lines[k], lines[k + 1] = lines[k + 1], lines[k]
        elif op == 3 and toks:
            nums = [i for i, t in enumerate(toks) if re.fullmatch(r'0x[0-9A-Fa-f]+|\d+', t)]
            if nums:
                toks[rng.choice(nums)] = rng.choice(EDGE + [str(rng.randrange(1 << 32))])
                lines[k] = ' '.join(toks)
        elif op == 4 and len(toks) > 1 and names:
            toks[rng.randrange(1, len(toks))] = rng.choice(names)
            lines[k] = ' '.join(toks)
        elif op == 5 and len(toks) > 1:
            lines[k] = ' '.join(toks[:-1])
        elif op == 6 and toks:
            lines[k] = ' '.join(toks + [rng.choice(names + EDGE)])
        elif op == 7 and toks and words:
            toks[0] = rng.choice(words)
            lines[k] = ' '.join(toks)
    return lines


def run(cmd, cwd, timeout, stdin=b''):
    start = time.time()
    try:
        p = subprocess.run(cmd, cwd=cwd, input=stdin, capture_output=True, timeout=timeout)
        return dict(code=p.returncode, signal=-p.returncode if p.returncode < 0 else 0, err=p.stderr[-300:], out=len(p.stdout), seconds=round(time.time() - start, 3))
    except subprocess.TimeoutExpired:
        return dict(code=None, signal=0, err=b'', out=0, timeout=True, seconds=timeout)


def writer_fuzz(n, rng, work):
    rows = []
    sources = [s for s in CORPUS if not re.search(r'(?m)^use ', (ROOT / s).read_text())]
    for k in range(n):
        src = rng.choice(sources)
        lines = mutate((ROOT / src).read_text().split('\n'), rng)
        if k % 25 == 24:
            blob = bytes(rng.randrange(256) for _ in range(rng.randint(1, 400)))
            text = blob
        else:
            text = '\n'.join(lines).encode()
        case = work / ('m%04d' % k)
        case.mkdir()
        (case / 'm.yap').write_bytes(text)
        build = run([YAP, 'm.yap', 'out'], case, 60)
        row = dict(case=k, source=src if k % 25 != 24 else 'random bytes', build_code=build['code'], build_signal=build['signal'], build_timeout=build.get('timeout', False))
        if build['code'] == 0 and (case / 'out').exists():
            c, probs = bytecheck.check(str(case / 'out'))
            row['unproven'] = len(probs)
            row['problems'] = [probs[i] for i in sorted(probs)[:3]]
            stdin = bytes(rng.randrange(256) for _ in range(rng.randint(0, 64)))
            args = [rng.choice(['', 'a', '0', 'x' * rng.randint(1, 300), 'missing.txt'])]
            ran = run(['./out'] + [a for a in args if a], case, 2, stdin)
            row['run_code'] = ran['code']
            row['run_signal'] = ran['signal']
            row['run_timeout'] = ran.get('timeout', False)
            row['trapped'] = b'out of bounds' in ran['err']
        else:
            row['message'] = build['err'].decode('utf8', 'replace').strip().split('\n')[-1][-120:]
        rows.append(row)
    return rows


def knockout(n, rng, work):
    rows = []
    for name in ('tests/words.yap', 'tests/files.yap', 'games/snake.yap', 'bench/physics.yap'):
        out = work / ('ko-' + Path(name).stem)
        subprocess.run([YAP, str(ROOT / name), str(out)], capture_output=True)
        data = bytearray(out.read_bytes())
        c = bytecheck.Checker(str(out))
        base = data.find(struct.pack('<I', c.words[0]))
        sites = [i for i, w in enumerate(c.words) if w & 0xFF000010 == 0x54000000 and w & 15 in (2, 8) and bytecheck.branch_target(i, w) == c.trap]
        for i in rng.sample(sites, min(n, len(sites))):
            patched = bytearray(data)
            patched[base + 4 * i: base + 4 * i + 4] = struct.pack('<I', 0xD503201F)
            p = work / ('ko-%s-%x' % (Path(name).stem, i * 4))
            p.write_bytes(patched)
            cc, probs = bytecheck.check(str(p))
            rows.append(dict(program=name, removed_check_at='0x%x' % (i * 4), caught=bool(probs), problems=[probs[j] for j in sorted(probs)[:2]]))
    return rows


def main():
    seed = int(sys.argv[1]) if len(sys.argv) > 1 else 7
    count = int(sys.argv[2]) if len(sys.argv) > 2 else 300
    rng = random.Random(seed)
    work = Path(tempfile.mkdtemp(prefix='yapfuzz-'))
    t0 = time.time()
    rows = writer_fuzz(count, rng, work)
    kos = knockout(12, rng, work)
    built = [r for r in rows if r['build_code'] == 0]
    summary = dict(
        seed=seed, mutants=len(rows),
        writer_crashes=sum(1 for r in rows if r['build_signal']),
        writer_hangs=sum(1 for r in rows if r['build_timeout']),
        rejected_with_message=sum(1 for r in rows if r['build_code'] not in (0, None) and not r['build_signal']),
        built=len(built),
        built_with_unproven_access=sum(1 for r in built if r['unproven']),
        program_crashes=sum(1 for r in built if r.get('run_signal')),
        program_bounds_traps=sum(1 for r in built if r.get('trapped')),
        program_timeouts=sum(1 for r in built if r.get('run_timeout')),
        checks_removed=len(kos), removed_checks_caught=sum(1 for k in kos if k['caught']),
        seconds=round(time.time() - t0, 1))
    out = ROOT / 'proof' / 'safety'
    out.mkdir(parents=True, exist_ok=True)
    (out / 'fuzz.json').write_text(json.dumps(dict(summary=summary, mutants=rows, knockouts=kos), indent=1, default=lambda b: b.decode('utf8', 'replace')))
    print(json.dumps(summary, indent=1))
    bad = summary['writer_crashes'] + summary['writer_hangs'] + summary['built_with_unproven_access'] + summary['program_crashes'] + (summary['checks_removed'] - summary['removed_checks_caught'])
    sys.exit(1 if bad else 0)


if __name__ == '__main__':
    main()
