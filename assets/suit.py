from pathlib import Path
import struct,json,hashlib
import sys
path=Path(sys.argv[1])
b=path.read_bytes()
if hashlib.sha256(b).hexdigest()!='2f1eada701a685331db9b3a85c0c60dbdcd403a1b7b708eef3a97ae155e3e91b':
    raise SystemExit('This rig profile needs the supplied 36,303,592-byte GLB.')
magic,version,size,js,typ=struct.unpack_from('<5I',b)
assert magic==0x46546c67 and version==2 and size==len(b) and typ==0x4e4f534a and js<8*1024*1024
j=json.loads(b[20:20+js]);start=28+js
assert all('uri' not in s for s in j['images']+j['buffers'])
assert len(j['buffers'])==1 and len(b)>=start+j['buffers'][0]['byteLength']
assert not any(x.get('byteOffset',0)<0 or x['byteLength']<0 or x.get('byteOffset',0)+x['byteLength']>len(b)-start for x in j['bufferViews'])
import numpy as np
from io import BytesIO
from PIL import Image

def access(i):
 a=j['accessors'][i];v=j['bufferViews'][a['bufferView']];dtype={5126:'<f4',5121:'u1',5123:'<u2',5125:'<u4'}[a['componentType']];d={'VEC3':3,'VEC4':4,'VEC2':2,'SCALAR':1,'MAT4':16}[a['type']]
 return np.ndarray((a['count'],d),dtype=dtype,buffer=b,offset=start+v.get('byteOffset',0)+a.get('byteOffset',0),strides=(v.get('byteStride',np.dtype(dtype).itemsize*d),np.dtype(dtype).itemsize))
def texture(i):
 v=j['bufferViews'][j['images'][j['textures'][i]['source']]['bufferView']];s=start+v['byteOffset'];return Image.open(BytesIO(b[s:s+v['byteLength']]))
names=[j['nodes'][n]['name'].replace('CC_Base_','').rsplit('_0',1)[0] for n in j['skins'][0]['joints']]
from scipy.spatial.transform import Rotation,Slerp
nodes=j['nodes']
skin=j['skins'][0]
channels=j['animations'][0]
inv=access(skin['inverseBindMatrices']).reshape(-1,4,4).transpose(0,2,1).astype(float)
transforms={}
for channel in channels['channels']:
    target=channel['target']
    sample=channels['samplers'][channel['sampler']]
    assert sample['interpolation']=='LINEAR'
    transforms[target['node'],target['path']]=access(sample['input']).ravel(),access(sample['output'])

def pose(times):
    absolute={}
    def visit(i,parent):
        n=nodes[i]
        if 'matrix' in n:
            local=np.array(n['matrix']).reshape(4,4).T
        else:
            def value(k,default):
                if (i,k) not in transforms or times is None:
                    return np.asarray(n.get(k,default))
                t,v=transforms[i,k]
                if k=='rotation':return Slerp(t,Rotation.from_quat(v))(np.clip(times,t[0],t[-1])).as_quat()
                return np.stack([np.interp(times,t,a) for a in v.T],axis=1)
            local=np.tile(np.eye(4),(1 if times is None else len(times),1,1))
            local[:,:3,3]=value('translation',[0,0,0])
            local[:,:3,:3]=Rotation.from_quat(value('rotation',[0,0,0,1])).as_matrix()*value('scale',[1,1,1])[...,None,:]
        absolute[i]=parent@local
        for child in n.get('children',[]):visit(child,absolute[i])
    visit(0,np.eye(4))
    return np.stack([absolute[i] for i in skin['joints']],axis=1)
rest=pose(None)[0]
times=np.unique(np.round(np.concatenate([t for t,v in transforms.values()])*1000)).astype('<u4')
assert len(times)==2559 and times[-1]==39280 and len(names)==102
frames=pose(times/1000)
import SceneKit as sc, Foundation as ns, AppKit as ak
def url(p):return ns.NSURL.fileURLWithPath_(str(Path(p).resolve()))
def load(p):
 scene,error=sc.SCNScene.sceneWithURL_options_error_(url(p),None,None)
 if error:raise ValueError(error)
 return scene
scene=load('assets/courier.scn');root=scene.rootNode();hero=root.childNodeWithName_recursively_('runner',True)

relic=hero.childNodeWithName_recursively_('relic',True)
relic.removeFromParentNode()
for child in list(hero.childNodes()):child.removeFromParentNode()

def node(parent,name):
    obj=sc.SCNNode.node()
    obj.setName_(name)
    parent.addChildNode_(obj)
    return obj

def aligned(a,b):
    direction=b-a
    direction/=np.linalg.norm(direction)
    x=np.cross(direction,[0,0,-1])
    x/=np.linalg.norm(x)
    return np.column_stack((x,direction,np.cross(x,direction)))


def basis(name):
    i=names.index(name)
    return rest[i,:3,3]


def game_skeleton():
    parents={c:p for p,n in enumerate(nodes) for c in n.get('children',[])}
    order=skin['joints']
    indices={k:i for i,k in enumerate(order)}
    roles={'Hip':'hips','Spine01':'chest','Head':'head'}
    axes={}
    for side in ('L','R'):
        prefix=side+'_'
        for start,end,alias in [('Upperarm','Forearm','arm'),('Forearm','Hand','elbow'),('Thigh','Calf','thigh'),('Calf','Foot','shin'),('Hand','Mid1','hand')]:
            roles[prefix+start]=alias+'.'+side
            axes[prefix+start]=aligned(basis(prefix+start),basis(prefix+end))
        roles[prefix+'Foot']='foot.'+side
        axes[prefix+'Foot']=Rotation.from_quat([0,1,1,0]).as_matrix()
        for digit,alias in [('Index','IndexF'),('Mid','MiddleF'),('Ring','RingF'),('Pinky','PinkyF'),('Thumb','Thumb')]:
            for k in range(1,4):
                roles[prefix+digit+str(k)]=alias+str(k)+'.'+side
    built={}
    drivers={}
    space={}
    for i,index in enumerate(order):
        p=parents.get(index)
        while p is not None and p not in indices:p=parents.get(p)
        parent=drivers[p] if p is not None else hero
        parent_space=space[p] if p is not None else np.eye(4)
        world=rest[i].copy()
        world[:3,:3]*=100
        key=names[i]
        if key in roles:
            control=node(parent,roles[key])
            frame=np.eye(4)
            frame[:3,:3]=axes.get(key,parent_space[:3,:3])
            frame[:3,3]=world[:3,3]
            control.setTransform_(matrix_value(np.linalg.solve(parent_space,frame)).SCNMatrix4Value())
            parent=control
            parent_space=frame
        obj=node(parent,nodes[index]['name'])
        obj.setTransform_(matrix_value(np.linalg.solve(parent_space,world)).SCNMatrix4Value())
        built[index]=obj
        neutral=node(obj,'axis_'+key)
        neutral.setTransform_(matrix_value(np.linalg.solve(world,parent_space)).SCNMatrix4Value())
        drivers[index]=neutral
        space[index]=parent_space
    return [built[k] for k in order]

playback=node(root,'performance')
playback.setHidden_(True)
original=[node(playback,'take'+str(i)) for i in range(len(names))]
def matrix_value(m):
    value=sc.SCNMatrix4MakeTranslation(0,0,0)
    for r in range(4):
        for c in range(4):setattr(value,f'm{r+1}{c+1}',float(m[c,r]))
    return ns.NSValue.valueWithSCNMatrix4_(value)

scaled=inv.copy()
scaled[:,:3,3]/=100
source_inverse=[matrix_value(value) for value in scaled]
bones=game_skeleton()
hero.childNodeWithName_recursively_('hand.R',True).addChildNode_(relic)
relic.setPosition_((-.008,.043,-.021))
hero.setHidden_(True)

def as_data(data):
    return ns.NSData.dataWithBytes_length_(data,len(data))

def source(data,semantic):
    count,dim=data.shape
    return sc.SCNGeometrySource.geometrySourceWithData_semantic_vectorCount_floatComponents_componentsPerVector_bytesPerComponent_dataOffset_dataStride_(as_data(data.tobytes()),semantic,count,data.dtype.kind=='f',dim,data.itemsize,0,data.itemsize*dim)

def bitmap(img):
    data=BytesIO()
    img.save(data,format='PNG')
    return ak.NSImage.alloc().initWithData_(as_data(data.getvalue()))

def material(i):
    info=j['materials'][i]
    m=sc.SCNMaterial.material()
    m.setName_(info['name'])
    m.setDoubleSided_(True)
    m.setLightingModelName_(sc.SCNLightingModelBlinn)
    m.setShininess_(.54)
    surface=info['pbrMetallicRoughness']
    if 'baseColorTexture' in surface:
        img=texture(surface['baseColorTexture']['index'])
        m.diffuse().setContents_(bitmap(img))
    else:
        rgb=np.array(surface['baseColorFactor'][:3])**.4545
        m.diffuse().setContents_(ak.NSColor.colorWithSRGBRed_green_blue_alpha_(*rgb,1))
    if 'normalTexture' in info:
        m.normal().setContents_(bitmap(texture(info['normalTexture']['index'])))
        m.normal().setIntensity_(.44 if i==2 else .68)
    mask=texture(surface['metallicRoughnessTexture']['index']).convert('RGB')
    m.roughness().setContents_(bitmap(mask.getchannel(1)))
    m.metalness().setContents_(bitmap(mask.getchannel(2)))
    rough=np.asarray(mask.getchannel(1),float)/255
    metal=np.asarray(mask.getchannel(2),float)/255
    specular=.07+.12*(1.-rough)+.32*metal
    if i in (0,2):specular*=.55
    if i==6:specular*=.33
    m.specular().setContents_(bitmap(Image.fromarray((specular*255).astype('uint8')).convert('RGB')))
    if i==6:
        m.roughness().setContents_(.48)
        m.setShaderModifiers_({sc.SCNShaderModifierEntryPointFragment:'''#pragma body
float3 n=normalize(_surface.normal),v=normalize(_surface.view);
float spec=pow(1.-abs(n.y-.16),12.);
_output.color.rgb+=float3(.042,.032,.031)*spec+float3(.052,.045,.045)*pow(1.-abs(dot(v,n)),3.);'''})
    if i==2:
        m.metalness().setContents_(0.)
        m.roughness().setContents_(.57)
        m.emission().setContents_(m.diffuse().contents())
        m.emission().setIntensity_(.22)
    if i in (0,8,9):
        m.setShaderModifiers_({sc.SCNShaderModifierEntryPointFragment:'''#pragma body
float3 n=normalize(_surface.normal),v=normalize(_surface.view);
float3 r=reflect(-v,n);
float edge=pow(1.-saturate(dot(v,n)),3.);
float strip=pow(saturate(1.-abs(.81*r.x+.56*r.y+.15*r.z-.27)),16.);
_output.color.rgb+=float3(.73,.82,.96)*(.21*strip+.19*edge)*(.32+sqrt(max(_surface.diffuse.rgb,float3(.001))));'''})
    return m

def build(parent,label,pos,norm,uv,tri,mat,rig,binds,ids,weights):
    assert np.isfinite(pos).all() and np.isfinite(norm).all() and np.isfinite(weights).all()
    assert tri.max()<len(pos) and len(pos)==len(uv)==len(ids)==len(weights) and ids.max()<len(rig)
    assert np.allclose(weights.sum(1),1,atol=.0002) and len(tri)%3==0
    element=sc.SCNGeometryElement.geometryElementWithData_primitiveType_primitiveCount_bytesPerIndex_(as_data(tri.astype('<u4').tobytes()),sc.SCNGeometryPrimitiveTypeTriangles,len(tri)//3,4)
    mesh=sc.SCNGeometry.geometryWithSources_elements_([source(pos.astype('<f4'),sc.SCNGeometrySourceSemanticVertex),source(norm.astype('<f4'),sc.SCNGeometrySourceSemanticNormal),source(uv.astype('<f4'),sc.SCNGeometrySourceSemanticTexcoord)],[element])
    mesh.setMaterials_([mat])
    obj=node(parent,label)
    obj.setGeometry_(mesh)
    if label=='layer6':
        x,y,z=pos.T
        length=np.clip((1.60-y)/1.33,0,1)*np.clip((-z-.075)/.06,0,1)
        targets=[]
        for pivot in [0,.32,.64]:
            lever=np.maximum(0,length-pivot)
            for axis in [(0,.039,-.14),(.123,.012,-.008),(-.123,.012,-.008)]:
                target=lever[:,None]*np.array(axis)
                stream=source(target.astype('<f4'),sc.SCNGeometrySourceSemanticVertex)
                targets.append(sc.SCNGeometry.geometryWithSources_elements_([stream],[element]))
        morph=sc.SCNMorpher.morpher()
        morph.setCalculationMode_(sc.SCNMorpherCalculationModeAdditive)
        morph.setTargets_(targets)
        morph.setShouldMorphNormals_(False)
        obj.setMorpher_(morph)
    obj.setSkinner_(sc.SCNSkinner.skinnerWithBaseGeometry_bones_boneInverseBindTransforms_boneWeights_boneIndices_(mesh,rig,binds,source(weights.astype('<f4'),sc.SCNGeometrySourceSemanticBoneWeights),source(ids.astype('u1'),sc.SCNGeometrySourceSemanticBoneIndices)))

for part in j['meshes']:
    pr=part['primitives'][0]
    i=pr['material']
    a=pr['attributes']
    pos=access(a['POSITION'])/100
    norm=access(a['NORMAL'])
    uv=access(a['TEXCOORD_0'])
    tri=access(pr['indices']).ravel()
    ids=access(a['JOINTS_0'])
    weights=access(a['WEIGHTS_0'])
    mat=material(i)
    build(playback,'clip'+str(i),pos,norm,uv,tri,mat,original,source_inverse,ids,weights)
    build(hero,'layer'+str(i),pos,norm,uv,tri,mat,bones,source_inverse,ids,weights)

camera=root.childNodeWithName_recursively_('lens',True).camera()
camera.setContrast_(.085)
camera.setSaturation_(1.10)
camera.setExposureOffset_(.17)
camera.setBloomIntensity_(.42)
camera.setBloomThreshold_(1.14)
scene.setFogStartDistance_(5.1)
scene.setFogDensityExponent_(1.46)
for obj in root.childNodes():
    if obj.light() and obj.light().castsShadow():obj.light().setIntensity_(2120)
    if obj.name()=='fill':obj.light().setIntensity_(900)
from landscape import dress
dress(scene,bitmap)
folder=Path('.play')
folder.mkdir(exist_ok=True)
output=folder/'suit.scn'
assert scene.writeToURL_options_delegate_progressHandler_(url(output),None,None,None)
check=load(output)
for tag in ['performance','runner']:
    obj=check.rootNode().childNodeWithName_recursively_(tag,True)
    skins=[n.skinner() for n in obj.childNodes() if n.skinner()]
    assert len(skins)==10 and all(len(s.bones())==len(names) for s in skins)
    if tag=='runner':
        for bone,expected in zip(skins[0].bones(),rest):
            assert np.allclose(bone.worldPosition(),expected[:3,3],atol=.00001),bone.name()
    print(tag,len(skins),len(skins[0].bones()))
matrices=frames.copy()
matrices[:,:,:3,:3]*=100
assert np.isfinite(matrices).all()
with (folder/'take.bin').open('wb') as out:
    times.tofile(out)
    matrices.transpose(0,1,3,2).astype('<f4').tofile(out)
print('samples',len(times),'length',(folder/'take.bin').stat().st_size)
