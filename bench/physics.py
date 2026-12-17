import hashlib
from pathlib import Path
import statistics
import subprocess as sp
import sys
import time

folder = Path(sys.argv[1])
programs = ['cpp', 'hardware', 'tuned', 'tuned3', 'yap']
expected = sp.check_output([folder / 'cpp'], timeout=10)
print(expected.decode().strip())
for program in programs:
    trace = sp.check_output([folder / program, 'trace'], timeout=10)
    if len(trace.splitlines()) != 600 or hashlib.sha256(trace).hexdigest() != 'b2037bf5ed385f35f31ebf90a1728574ba39dcebe493717315a7cfc8ef9a6f98':
        sys.exit(f'{program}: trace differs from frozen 600-frame reference')
    print(program, 'trace OK, bytes', (folder / program).stat().st_size)

runs = [(name, mode) for mode in ('bench', 'par') for name in programs]
samples = {key: [] for key in runs}
for i in range(10):
    for key in runs[i % len(runs):] + runs[:i % len(runs)]:
        name, mode = key
        start = time.perf_counter_ns()
        run = sp.run(['/usr/bin/time', '-l', folder / name, mode], capture_output=True, check=True, timeout=15)
        ms = (time.perf_counter_ns() - start) / 1e6
        if run.stdout != expected:
            sys.exit(f'{key}: summary mismatch: {run.stdout!r}')
        def counter(label):
            return int(next(line.split()[0] for line in run.stderr.splitlines() if label in line))
        if i:
            samples[key].append((ms, counter(b'cycles elapsed'), counter(b'instructions retired'), counter(b'maximum resident')))
medians = {}
for key, data in samples.items():
    ms, cycles, instructions, rss = map(statistics.median, zip(*data))
    medians[key] = ms
    print(*key, f'{ms:.3f} ms [{min(data)[0]:.3f}, {max(data)[0]:.3f}] {cycles/1e9:.3f} Gcy {instructions/1e9:.3f} Gins {rss} B RSS')
for mode in ('bench', 'par'):
    for other in ('cpp', 'hardware', 'tuned', 'tuned3'):
        print(mode, other, 'Yap elapsed reduction %.2f%%' % (100*(1-medians['yap', mode]/medians[other, mode])))
