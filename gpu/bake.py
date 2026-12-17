from pathlib import Path
import numpy as np

source = Path('.play')
target = Path('.play/gpu')
target.mkdir(parents=True, exist_ok=True)
for name in ('boulder', 'stump', 'mossbank', 'outcrop'):
    data = np.frombuffer((source / (name + '.mesh')).read_bytes(), '<f4').reshape(-1, 3, 8)
    if name in ('mossbank', 'outcrop'):
        span = np.ptp(data[:, :, :3], axis=1)
        data = data[(span[:, 0] < .13) & (span[:, 2] < .13) & (span[:, 1] < .28)]
    (target / (name + '.mesh')).write_bytes(data.astype('<f4').tobytes())
    print(name, len(data) * 3)
