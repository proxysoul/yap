from pathlib import Path
import struct, subprocess as sp, tempfile, selectors
import Quartz as cg
import AppKit as ak

fields='stepNo focus keyState modeState held px py pz animation aim crouch cooldown inspection motion takePaused takeSlow mouse help quality statsOn yaw phase disabled'.split()
with tempfile.TemporaryDirectory() as work:
    base=Path(work)
    for src in Path('games/hood').glob('*.yap'):
        if src.name!='hood.yap': (base/src.name).symlink_to(src.resolve())
    src=Path('games/hood/hood.yap').read_text()
    taps='tape report 256\nstash reported\nset reported 0\n'+''.join('pack report reported '+f+'\n' for f in fields)+'spill report reported\n'
    assert src.count('add stepNo 1')==1
    (base/'hood.yap').write_text(src.replace('add stepNo 1',taps+'add stepNo 1'))
    sp.run(['./yap',base/'hood.yap',base/'input-check'],check=True)
    suit='suit' if Path('.play/suit.scn').is_file() else 'base'
    app=sp.Popen([base/'input-check',suit,''],stdout=sp.PIPE,bufsize=0)
    ready=selectors.DefaultSelector()
    ready.register(app.stdout,selectors.EVENT_READ)
    samples=[]
    def frames(count):
        data=[]
        for _ in range(count):
            if not ready.select(18): raise RuntimeError('No frame arrived')
            packet=app.stdout.read(len(fields)*4)
            if len(packet)!=len(fields)*4: raise RuntimeError((packet,app.poll()))
            s=dict(zip(fields,struct.unpack('<'+'i'*len(fields),packet)))
            data.append(s); samples.append(s)
        return data
    def send(code,down):
        event=cg.CGEventCreateKeyboardEvent(None,code,down)
        cg.CGEventSetFlags(event,0)
        cg.CGEventPostToPid(app.pid,event)
    def press(code,n=5):
        send(code,True);take=frames(n);send(code,False);take+=frames(4);return take
    try:
        baseline=frames(7)[-1]
        print('focus',baseline['focus'],'initial',baseline['px'],baseline['pz'],flush=True)
        appObj=ak.NSRunningApplication.runningApplicationWithProcessIdentifier_(app.pid)
        if appObj and not appObj.isActive():appObj.activateWithOptions_(ak.NSApplicationActivateIgnoringOtherApps)
        frames(4)
        failures=[]
        for name,code,axis,sign in [('W',13,'pz',-1),('A',0,'px',-1),('S',1,'pz',1),('D',2,'px',1)]:
            before=samples[-1][axis];a=press(code,12);moved=a[-1][axis]-before
            print(name,moved,'mm',sorted(set(p['keyState'] for p in a)),'released',a[-1]['held'],'focus',a[-1]['focus'],flush=True)
            if moved*sign<150 or a[-1]['held'] or a[-2][axis]!=a[-1][axis]:failures.append(name)
        for key,code,field in [('jump',49,'animation'),('aim',38,'aim'),('crouch',12,'crouch'),('fire',3,'cooldown'),('inspect',8,'inspection'),('help',4,'help'),('spring',11,'disabled'),('turn',124,'yaw')]:
            before=samples[-1][field];a=press(code,6);peak=max(v[field] for v in a)
            if not any(v[field]!=before for v in a):failures.append(key)
            print(key,before,peak,flush=True)
            if key=='jump':frames(48)
            if key=='inspect':press(code)
        press(15)
        pose=press(35,12)
        assert any(p['phase']>=1000 and p['inspection'] for p in pose)
        press(8)
        if suit=='suit':
            for k,field in [(46,'motion'),(49,'takePaused'),(37,'takeSlow'),(46,'motion')]:
                before=samples[-1][field];a=press(k)
                if a[-1][field]==before:failures.append(field)
        print('failures',failures,flush=True)
        assert not failures,failures
    finally:
        if app.poll() is None:
            send(53,True);send(53,False)
            try:app.wait(timeout=3)
            except sp.TimeoutExpired:app.terminate();app.wait(timeout=3)
