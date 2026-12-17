from pathlib import Path
import struct
import subprocess as sp
import tempfile

with tempfile.TemporaryDirectory() as work:
    binary = Path(work)/'court'
    sp.run(['./yap','games/hood/court.yap',binary],check=True)
    def run(inputs, snapshot=b''):
        data = bytearray(b''.join(bytes(k) for k in inputs))
        if snapshot:
            data[1] |= 128
            data[2:2] = snapshot
        out = sp.check_output([binary],input=data,timeout=5)
        assert len(out) == 2048 * len(inputs)
        return list(struct.iter_unpack('<512i',out))

    idle = [(0,0)]
    start = run(idle)[0]
    jump = run([(16,0)]+idle*90)
    assert max(a[1]-start[1] for a in jump) == 1155
    assert jump[-1][1] == start[1]
    assert jump[-1][90]==0
    climb=run([(36,0)]*413)
    assert 3 in {v[4] for v in climb}
    assert max(a[1] for a in climb)>1900
    assert run([(33,0)]*413)[-1][2]==-7420
    assert run([(1,1)]*180)[-1][2]>=-7450
    def walk(k,n):
        return [(k|32,0)]*round(n*1.25)
    path=walk(4,101)+walk(8,66)+walk(1,54)+walk(8,115)+walk(2,82)+walk(4,80)+[(1,0)]*159+walk(8,100)+walk(4,65)+walk(2,20)+walk(4,150)
    route=run(path+[(64,0)])
    assert route[-2][7]==15,[(i,v[0:8]) for i,v in enumerate(route) if v[6] or i%100==0]
    assert route[-1][7]==0
    for i in (0,50,154,179,368,407):
        snapshot=struct.pack('<107i',*climb[i][86:193])
        resumed=run([(36,0)]*3,snapshot)
        assert resumed[-1][:193]==climb[i+3][:193],(i,[(j,a,b) for j,(a,b) in enumerate(zip(resumed[-1],climb[i+3])) if a!=b][:6])
    camera=run([(4,0)]*10+[(0,2)]*30+idle*30)
    assert all(v[12]==0 for v in camera) and camera[39][13]>960 and camera[-1][13]<12
    assert all(v[0]==-400 for v in camera[10:])
    assert run([(0,32)]*30)[-1][12]==90
    assert run([(0,8)]*32)[-1][14]>960
    assert run([(1,1)]*24)[-1][2] < run([(1,0)]*24)[-1][2]
    near_wall=run([(8,0)]*81+[(0,2)]*30)
    assert near_wall[-1][220] < -240,near_wall[-1][216:224]
    assert all(abs(a[220]-b[220])<115 for a,b in zip(near_wall,near_wall[1:]))
    assert run(idle)[0][220]>0
    assert run([(1,0)]*253+[(0,32)]*60)[-1][216] < 900
    assert run([(0,2)]*26+[(64,0)])[-1][13]==0
    hit=run([(8,0)]*81+[(0,2)]*12+[(0,6)])[-1]
    assert hit[7]&2 and hit[10]==10 and hit[6]==2
    assert run([(0,4)])[0][7]==0
    disabled=run([(16,64)]+idle*90)
    assert all(not any(v[36:74]) for v in disabled)
    assert all(v[:20]==off[:20] for v,off in zip(jump[1:],disabled[1:]))
    for key,idx in [('chest',36),('hips',40),('hair',44)]:
        peak=max(abs(v[idx]) for v in jump)
        print(key,peak,'mrad; at rest',jump[-1][idx])
        assert 10<peak<=250 and abs(jump[-1][idx])<12
    test=run([(255,0)]+idle*265)
    assert test[19][19]==1020 and test[19][8]==1
    assert max(t[223] for t in test)==1000
    assert min(t[36] for t in test)<-30 and max(t[36] for t in test)>30
    assert test[-1][36]==0 and test[-1][223]==0
    no_motion=run([(0,64),(255,0)]+idle*265)
    assert not any(t[223] or any(t[36:74]) for t in no_motion)
    extended=sp.check_output([binary],input=struct.pack('<BBBii',254,0,1,970,135)*45,timeout=5)
    assert len(extended)==45*2048
    assert struct.unpack_from('<i',extended,44*2048+48)[0]==76
    assert struct.unpack_from('<i',extended,44*2048+876)[0]==7400
    stats=Path(work)/'profile'
    stats.write_bytes(struct.pack('<512i',*route[-1])[896:904+route[-1][225]*4])
    report=sp.check_output(['./yap','games/hood/court.yap','--hot',stats],text=True)
    assert f'{len(route)}x ' in report and 'vibe pullup' in report
    print('passed: open trail, mantle, drop, rejoin, controls, recoil, springs and live counters')
