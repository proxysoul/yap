from pathlib import Path
import struct
import sys

raw = Path(sys.argv[1]).read_bytes()
take = Path('.play/take.bin').read_bytes()
assert len(raw) == 2559*1228
assert len(take) == 2559*6532
stamps = struct.unpack_from('<2559I',take)
assert stamps[0] == 0 and stamps[-1] == 39280
assert all(b>a for a,b in zip(stamps,stamps[1:]))
worst = 0
for index, result in enumerate(struct.iter_unpack('<307i',raw)):
    assert result[0]==index
    for bone in range(102):
        x,y,z = struct.unpack_from('<3f',take,10236+index*6528+bone*64+48)
        world = (x*1000,y*1000+468,z*1000)
        delta = max(abs(a-b) for a,b in zip(world,result[1+bone*3:4+bone*3]))
        worst = max(worst,delta)
        assert delta <= 1.01, (index,bone,world,result[1+bone*3:4+bone*3])
print(f'{len(stamps)*102} SceneKit joint positions checked, maximum per-axis error {worst:.4f} mm')
