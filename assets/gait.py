from pathlib import Path
import numpy as np
from scipy.spatial.transform import Rotation as R
from hashlib import sha256
from urllib.request import urlopen
from scipy.ndimage import gaussian_filter1d


def capture(name):
    expected={'07':'f8d82ea6ed1aab0cb7d9ee680f476b65471e2322e1da84add8a8527a2cb0b9a2','09':'90641ccca814b9d8d59f63576a548bb5612477364462d142a9f741268fbe3b78'}
    path=Path('.play',name+'.bvh')
    url=f'https://raw.githubusercontent.com/una-dinosauria/cmu-mocap/master/data/0{name}/{name}_01.bvh'
    data=path.read_bytes() if path.exists() else urlopen(url,timeout=30).read()
    if sha256(data).hexdigest()!=expected[name]:raise ValueError(name)
    header,motion=data.decode().split('MOTION')
    data=np.loadtxt(motion.strip().splitlines()[2:])
    stack=[]
    points={}
    rotations={}
    column=3
    for line in header.splitlines():
        words=line.split()
        if not words:continue
        if words[0] in ('ROOT','JOINT','End'):
            joint=words[1]
        if words[0]=='{':stack.append(joint)
        if words[0]=='}':stack.pop()
        if words[0]=='OFFSET':offset=np.array(words[1:],float)
        if words[0]!='CHANNELS':continue
        assert words[-3:]==['Zrotation','Yrotation','Xrotation']
        rot=R.from_euler('ZYX',data[:,column:column+3],degrees=True)
        column+=3
        if len(stack)>1:
            parent=stack[-2]
            points[joint]=points[parent]+rotations[parent].apply(offset)
            rot=rotations[parent]*rot
        else:points[joint]=data[:,:3]
        rotations[joint]=rot
    return points,rotations


def swing(d):
    d=d/np.linalg.norm(d,axis=1,keepdims=True)
    axis=np.column_stack((-d[:,2],np.zeros(len(d)),d[:,0],1-d[:,1]))
    return R.from_quat(axis)*R.from_euler('x',np.pi)


def cycle(name,start,end):
    p,r=capture(name)
    frames=np.arange(start,end)
    t=np.linspace(0,len(frames),96,endpoint=False)
    def sample(points):
        data=points[frames]
        filtered=gaussian_filter1d(data,2,axis=0,mode='wrap')
        return np.stack([np.interp(t,np.arange(len(frames)),c,period=len(frames)) for c in filtered.T],axis=1)
    def joint(k):
        rotations=r[k]*r[k][0].inv()
        return R.from_rotvec(sample(rotations.as_rotvec()))
    hips=joint('Hips')
    chest=joint('Spine1')
    angles=[hips,hips.inv()*chest,chest.inv()*joint('Head')]
    for side in ['Left','Right']:
        arm=sample(p[side+'ForeArm']-p[side+'Arm'])
        arm[:,0]+= .42 if side=='Left' else -.42
        upper=swing(arm)
        fore=swing(sample(p[side+'Hand']-p[side+'ForeArm']))
        angles.extend([chest.inv()*upper,upper.inv()*fore])
    floor=[]
    for side in ['Left','Right']:
        thigh=swing(sample(p[side+'Leg']-p[side+'UpLeg']))
        calf=swing(sample(p[side+'Foot']-p[side+'Leg']))
        foot=joint(side+'Foot')*R.from_quat([0,1,1,0])
        angles.extend([hips.inv()*thigh,thigh.inv()*calf,calf.inv()*foot])
        ankle=hips.apply([86 if side=='Left' else -86,-19,-2])+thigh.apply([0,442,0])+calf.apply([0,419,0])
        toe=ankle+joint(side+'Foot').apply([0,-154,155])
        heel=ankle+joint(side+'Foot').apply([0,-152,-25])
        floor.append(-np.minimum(toe[:,1],heel[:,1]))
    at=sample(p['Hips'])
    result=np.zeros((96,56))
    result[:,0]=(at[:,0]-at[:,0].mean())*58
    result[:,1]=np.maximum(floor[0],floor[1])-120
    if name=='09':result[:,1]=np.maximum(result[:,1],865+54*(at[:,1]-at[:,1].mean()))
    result[:,1]=gaussian_filter1d(result[:,1],1.2,mode='wrap')
    result[:,4:]=np.column_stack([a.as_quat()*1000 for a in angles])
    return np.rint(result).astype('<i4')


walk=cycle('07',55,186)
run=cycle('09',35,124)
np.vstack((walk,run)).tofile('assets/gait.bin')
