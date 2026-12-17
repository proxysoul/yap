import random, subprocess, sys, tempfile, os
from pathlib import Path
sys.path.insert(0,'tests')
import fuzz
ROOT=Path('.').resolve()
OLD=str(Path(sys.argv[1]).resolve()); NEW=str(Path(sys.argv[2]).resolve())
corp={'fw/rv.yap':['RVSRC','o.elf'],'hello.yap':[],'tests/words.yap':[],'tests/files.yap':['tests/files.yap'],'games/snake.yap':[],'bench/physics.yap':['t'],'tests/endmark.yap':[]}
rng=random.Random(int(sys.argv[3]) if len(sys.argv)>3 else 11)
n=int(sys.argv[4]) if len(sys.argv)>4 else 400
work=Path(tempfile.mkdtemp())
def run(cmd,cwd,stdin=b''):
    try:
        p=subprocess.run(cmd,cwd=cwd,input=stdin,capture_output=True,timeout=10)
        return p.returncode,p.stdout,p.stderr
    except subprocess.TimeoutExpired:
        return None,b'',b''
stats=dict(built=0,same=0,diff=0,timeout=0,refused=0)
bad=[]
for k in range(n):
    name=rng.choice(sorted(corp))
    lines=[('set '+l.split()[1]+' 0' if l.startswith('roll ') else l) for l in (ROOT/name).read_text().split('\n') if l.strip()!='seed']
    m=fuzz.mutate(lines,rng) if k>=len(corp) else lines
    case=work/str(k); case.mkdir()
    (case/'m.yap').write_text('\n'.join(m))
    a=run([OLD,'m.yap','old'],case); b=run([NEW,'m.yap','new'],case)
    if a[0]!=0 or b[0]!=0:
        stats['refused']+=1
        if (a[0]==0)!=(b[0]==0): bad.append((k,name,'build differs',a[0],b[0]))
        continue
    stats['built']+=1
    args=[str(ROOT/'fw/console.yap') if x=='RVSRC' else (str(ROOT/x) if x.endswith('.yap') else x) for x in corp[name]]
    stdin=bytes(rng.randrange(256) for _ in range(64))
    ra=run(['./old']+args,case,stdin)
    ea=(case/'o.elf').read_bytes() if (case/'o.elf').exists() else b''
    rb=run(['./new']+args,case,stdin)
    eb=(case/'o.elf').read_bytes() if (case/'o.elf').exists() else b''
    if ea!=eb: bad.append((k,name,'elf differs'))
    if ra[0] is None or rb[0] is None:
        stats['timeout']+=1
        if (ra[0] is None)!=(rb[0] is None): bad.append((k,name,'timeout differs'))
        continue
    fa=(case/'o.elf').read_bytes() if (case/'o.elf').exists() else b''
    if ra[0]==rb[0] and ra[1]==rb[1]: stats['same']+=1
    else:
        stats['diff']+=1; bad.append((k,name,'run differs',ra[0],rb[0],ra[1][:80],rb[1][:80],str(case)))
print(stats)
for x in bad[:20]: print(x)
