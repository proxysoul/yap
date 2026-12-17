from pathlib import Path
from hashlib import md5
from urllib.request import urlopen
from PIL import Image,ImageEnhance,ImageDraw,ImageFilter
import numpy as np
import json
import Foundation as ns
import AppKit as ak
import SceneKit as sc

scans={
  "wall-color": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/2k/mossy_stone_wall/mossy_stone_wall_diff_2k.jpg",
    "1f0ff600e455874379c78ab97c7680b4"
  ],
  "wall-normal": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/2k/mossy_stone_wall/mossy_stone_wall_nor_gl_2k.jpg",
    "0c40b1b9b731c404bd499389322fffb1"
  ],
  "wall-arm": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/2k/mossy_stone_wall/mossy_stone_wall_arm_2k.jpg",
    "106e0815da1a746ee9e464a90fb26645"
  ],
  "floor-color": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/2k/forest_ground_04/forest_ground_04_diff_2k.jpg",
    "f6ce9c8af4316c2627a4b3fbab8ad944"
  ],
  "floor-normal": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/2k/forest_ground_04/forest_ground_04_nor_gl_2k.jpg",
    "5fa9256955e7bfa40a0269b4965ce646"
  ],
  "floor-arm": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/2k/forest_ground_04/forest_ground_04_arm_2k.jpg",
    "c688030cc91fbaab71cbc71fc6b280fe"
  ],
  "timber-color": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/weathered_brown_planks/weathered_brown_planks_diff_1k.jpg",
    "e2fbdf7ed402e272e33e3f7ba707cf69"
  ],
  "timber-normal": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/weathered_brown_planks/weathered_brown_planks_nor_gl_1k.jpg",
    "1180a2ce3566529b25128252e02bd049"
  ],
  "timber-arm": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/weathered_brown_planks/weathered_brown_planks_arm_1k.jpg",
    "be352d1156f18f438a44b290b494192e"
  ],
  "oxide-color": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/rusty_metal_04/rusty_metal_04_diff_1k.jpg",
    "91832efd8e5896387e2af18a5b49b895"
  ],
  "oxide-normal": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/rusty_metal_04/rusty_metal_04_nor_gl_1k.jpg",
    "25f7f28b3546391532a5567b86e65aeb"
  ],
  "oxide-arm": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/rusty_metal_04/rusty_metal_04_arm_1k.jpg",
    "279a6d62861e32e4ee43cce84b932e43"
  ],
  "ledge-color": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/rock_face_03/rock_face_03_diff_1k.jpg",
    "e4c34abb1aad5befe12754fad507147a"
  ],
  "ledge-normal": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/rock_face_03/rock_face_03_nor_gl_1k.jpg",
    "cbd30858439ece391480c5e67e09de89"
  ],
  "ledge-arm": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/rock_face_03/rock_face_03_arm_1k.jpg",
    "351c58daba868568fb5a191194aa5302"
  ],
  "sky": [
    "https://dl.polyhaven.org/file/ph-assets/HDRIs/extra/Tonemapped%20JPG/kloppenheim_06_puresky.jpg",
    "958a8792cecb20d602dab110ebc23e06"
  ]
}


scans.update({
  "pine_bark-color": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/2k/pine_bark/pine_bark_diff_2k.jpg",
    "d10980446d36a65a73081cf61bc84992"
  ],
  "pine_bark-normal": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/2k/pine_bark/pine_bark_nor_gl_2k.jpg",
    "ee1de039967165665060653a0e12e571"
  ],
  "pine_bark-arm": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/2k/pine_bark/pine_bark_arm_2k.jpg",
    "e8a438551d14ac7dccbaee5cc2c5fe45"
  ],
  "snow_02-color": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/2k/snow_02/snow_02_diff_2k.jpg",
    "5541e5601951b071691238ddc70632c0"
  ],
  "snow_02-normal": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/2k/snow_02/snow_02_nor_gl_2k.jpg",
    "ef128fbdf1b31932c792eb6472c84574"
  ],
  "snow_02-arm": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/2k/snow_02/snow_02_arm_2k.jpg",
    "888201f385b78e06ddd205a352c8ce7d"
  ],
  "forest_leaves_02-color": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/2k/forest_leaves_02/forest_leaves_02_diffuse_2k.jpg",
    "b7837ba1c51fb0e11af36d6b4e225c20"
  ],
  "forest_leaves_02-normal": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/2k/forest_leaves_02/forest_leaves_02_nor_gl_2k.jpg",
    "f974000a2ddc7dcd22bc84c37aa5d7ce"
  ],
  "forest_leaves_02-arm": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/2k/forest_leaves_02/forest_leaves_02_arm_2k.jpg",
    "4b476f0e4b633b2aef621afda5209baf"
  ],
  "rock_face_04-color": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/2k/rock_face_04/rock_face_04_diff_2k.jpg",
    "f36bdad56238f317d953b7a30047d7d1"
  ],
  "rock_face_04-normal": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/2k/rock_face_04/rock_face_04_nor_gl_2k.jpg",
    "7ad16065485924612421054a1a0422dc"
  ],
  "rock_face_04-arm": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/2k/rock_face_04/rock_face_04_arm_2k.jpg",
    "44a64a0ce0e34314436b4c9a67b7e45a"
  ],
  "rocky_terrain_02-color": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/2k/rocky_terrain_02/rocky_terrain_02_diff_2k.jpg",
    "68f9c94575ff3c3512be9b010eb03f0e"
  ],
  "rocky_terrain_02-normal": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/2k/rocky_terrain_02/rocky_terrain_02_nor_gl_2k.jpg",
    "672bfdf5e7835fa369da6a5d1209026a"
  ],
  "rocky_terrain_02-arm": [
    "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/2k/rocky_terrain_02/rocky_terrain_02_arm_2k.jpg",
    "d86dcfb1f4dcd8bc2c49f5cf28dd6cce"
  ],
  "moss.gltf": [
    "https://dl.polyhaven.org/file/ph-assets/Models/gltf/2k/rock_moss_set_01/rock_moss_set_01_2k.gltf",
    "c45cebb55c848a11233126f691557ca0"
  ],
  "rock_moss_set_01.bin": [
    "https://dl.polyhaven.org/file/ph-assets/Models/gltf/8k/rock_moss_set_01/rock_moss_set_01.bin",
    "207a51c9f56d34732e9814bbf9cc07b1"
  ],
  "rock_moss_set_01_diff_2k.jpg": [
    "https://dl.polyhaven.org/file/ph-assets/Models/jpg/2k/rock_moss_set_01/rock_moss_set_01_diff_2k.jpg",
    "d3e1292c9e34bd6b4a236698a1b41290"
  ],
  "rock_moss_set_01_nor_gl_2k.jpg": [
    "https://dl.polyhaven.org/file/ph-assets/Models/jpg/2k/rock_moss_set_01/rock_moss_set_01_nor_gl_2k.jpg",
    "88be6d9cf2927a09182e2bfccc9b8b56"
  ],
  "rock_moss_set_01_rough_2k.jpg": [
    "https://dl.polyhaven.org/file/ph-assets/Models/jpg/2k/rock_moss_set_01/rock_moss_set_01_rough_2k.jpg",
    "f7b3045b503fbde038598f8586ac25ef"
  ]
})


def resource(name):
    url,checksum=scans[name]
    path=Path('.play')/(name if '.' in name else name+'.jpg')
    if not path.exists():
        data=urlopen(url,timeout=45).read()
        if md5(data).hexdigest()!=checksum: raise ValueError(name)
        path.write_bytes(data)
    if md5(path.read_bytes()).hexdigest()!=checksum: raise ValueError(name)
    return path


def scan(name):
    return Image.open(resource(name)).convert('RGB')


def dress(scene,bitmap):
    root=scene.rootNode()
    def prefab(n):return root.childNodeWithName_recursively_('prefab'+str(n),True)
    def material(name,repeat=1):
        mat=sc.SCNMaterial.material()
        mat.setLightingModelName_(sc.SCNLightingModelBlinn)
        color=scan(name+'-color')
        surface=scan(name+'-arm')
        for channel,img in [(mat.diffuse(),color),(mat.normal(),scan(name+'-normal')),(mat.ambientOcclusion(),surface.getchannel(0)),(mat.specular(),surface.getchannel(1).point(lambda x:(255-x)*.24))]:
            img.thumbnail((1600,1600))
            channel.setContents_(bitmap(img.convert('RGB')))
            channel.setWrapS_(sc.SCNWrapModeRepeat)
            channel.setWrapT_(sc.SCNWrapModeRepeat)
            channel.setContentsTransform_(sc.SCNMatrix4MakeScale(1,repeat,1))
            channel.setMinificationFilter_(sc.SCNFilterModeLinear)
            channel.setMipFilter_(sc.SCNFilterModeLinear)
            channel.setMaxAnisotropy_(8)
        mat.normal().setIntensity_(.77)
        return mat
    prefab(3).geometry().setMaterials_([material('rock_face_04')])
    prefab(2).geometry().setMaterials_([material('rocky_terrain_02')])
    prefab(6).geometry().setMaterials_([material('pine_bark',5)])
    def shape(n,geometry,mat):
        obj=sc.SCNNode.nodeWithGeometry_(geometry)
        geometry.setMaterials_([mat])
        obj.setName_('prefab'+str(n))
        obj.setHidden_(True)
        root.addChildNode_(obj)
    moss=json.loads(resource('moss.gltf').read_bytes())
    blob=resource('rock_moss_set_01.bin').read_bytes()
    def channel(index):
        a=moss['accessors'][index]
        v=moss['bufferViews'][a['bufferView']]
        dtype={5126:'<f4',5123:'<u2',5125:'<u4'}[a['componentType']]
        width={'VEC3':3,'VEC2':2,'SCALAR':1}[a['type']]
        return np.frombuffer(blob,dtype,offset=v.get('byteOffset',0)+a.get('byteOffset',0),count=a['count']*width).reshape(-1,width)
    def source(array,semantic):
        raw=array.astype('<f4').tobytes()
        buf=ns.NSData.dataWithBytes_length_(raw,len(raw))
        return sc.SCNGeometrySource.geometrySourceWithData_semantic_vectorCount_floatComponents_componentsPerVector_bytesPerComponent_dataOffset_dataStride_(buf,semantic,len(array),True,array.shape[1],4,0,array.shape[1]*4)
    mossMat=sc.SCNMaterial.material()
    mossMat.setLightingModelName_(sc.SCNLightingModelBlinn)
    for prop,label in [(mossMat.diffuse(),'diff'),(mossMat.normal(),'nor_gl'),(mossMat.roughness(),'rough')]:
        prop.setContents_(bitmap(scan('rock_moss_set_01_'+label+'_2k.jpg')))
        prop.setMipFilter_(sc.SCNFilterModeLinear)
        prop.setMaxAnisotropy_(8)
    mossMat.normal().setIntensity_(.77)
    for i,mesh in enumerate(moss['meshes']):
        prim=mesh['primitives'][0]
        attrs=prim['attributes']
        pos=channel(attrs['POSITION']).copy()
        pos-=(pos.max(0)+pos.min(0))/2
        pos/=np.ptp(pos,axis=0)
        streams=[source(pos,sc.SCNGeometrySourceSemanticVertex),source(channel(attrs['NORMAL']),sc.SCNGeometrySourceSemanticNormal),source(channel(attrs['TEXCOORD_0']),sc.SCNGeometrySourceSemanticTexcoord)]
        indices=channel(prim['indices']).ravel()
        assert indices.max()<len(pos) and len(indices)%3==0
        data=indices.astype('<u4').tobytes()
        element=sc.SCNGeometryElement.geometryElementWithData_primitiveType_primitiveCount_bytesPerIndex_(ns.NSData.dataWithBytes_length_(data,len(data)),sc.SCNGeometryPrimitiveTypeTriangles,len(indices)//3,4)
        shape(18+i,sc.SCNGeometry.geometryWithSources_elements_(streams,[element]),mossMat)
    for index,name in enumerate(('boulder','stump','mossbank','outcrop'),14):
        data=Path('.play',name+'.mesh').read_bytes()
        if name in ('mossbank','outcrop'):
            triangles=np.frombuffer(data,'<f4').reshape(-1,3,8)
            span=np.ptp(triangles[:,:,:3],axis=1)
            keep=(span[:,0]<.13)&(span[:,2]<.13)&(span[:,1]<.28)
            data=triangles[keep].tobytes()
        count=len(data)//32
        assert 0<count<100000 and count%3==0 and len(data)==count*32
        buffer=ns.NSData.dataWithBytes_length_(data,len(data))
        def stream(kind,width,offset):
            return sc.SCNGeometrySource.geometrySourceWithData_semantic_vectorCount_floatComponents_componentsPerVector_bytesPerComponent_dataOffset_dataStride_(buffer,kind,count,True,width,4,offset,32)
        coords=[stream(sc.SCNGeometrySourceSemanticVertex,3,0),stream(sc.SCNGeometrySourceSemanticNormal,3,12),stream(sc.SCNGeometrySourceSemanticTexcoord,2,24)]
        indices=np.arange(count,dtype='<u4').tobytes()
        elem=sc.SCNGeometryElement.geometryElementWithData_primitiveType_primitiveCount_bytesPerIndex_(ns.NSData.dataWithBytes_length_(indices,len(indices)),sc.SCNGeometryPrimitiveTypeTriangles,count//3,4)
        geo=sc.SCNGeometry.geometryWithSources_elements_(coords,[elem])
        mat=sc.SCNMaterial.material()
        mat.setDoubleSided_(True)
        image=Image.open(Path('.play',name+'.png'))
        image.thumbnail((3072,3072))
        if name=='boulder':image=ImageEnhance.Brightness(image).enhance(.58)
        mat.diffuse().setContents_(bitmap(image))
        mat.diffuse().setMipFilter_(sc.SCNFilterModeLinear)
        mat.diffuse().setMaxAnisotropy_(8)
        mat.specular().setContents_(ak.NSColor.colorWithWhite_alpha_(.13,1))
        shape(index,geo,mat)
    lightning=sc.SCNNode.node()
    lightning.setName_('lightning')
    light=sc.SCNLight.light()
    light.setType_(sc.SCNLightTypeDirectional)
    light.setIntensity_(1520)
    light.setColor_(ak.NSColor.colorWithSRGBRed_green_blue_alpha_(.69,.8,1,1))
    lightning.setLight_(light)
    lightning.setEulerAngles_((-.83,-.44,0))
    lightning.setHidden_(True)
    root.addChildNode_(lightning)
    trail=material('forest_leaves_02')
    cover=sc.SCNMaterialProperty.materialPropertyWithContents_(bitmap(scan('snow_02-color')))
    cover.setWrapS_(sc.SCNWrapModeRepeat)
    cover.setWrapT_(sc.SCNWrapModeRepeat)
    trail.setValue_forKey_(cover,'snowMap')
    trail.setShaderModifiers_({sc.SCNShaderModifierEntryPointSurface:'''#pragma arguments
texture2d<float> snowMap;
#pragma body
constexpr sampler snowSampler(coord::normalized, address::repeat, filter::linear, mip_filter::linear);
float2 stuv=_surface.diffuseTexcoord;
float3 ice=snowMap.sample(snowSampler,stuv*.8).rgb;
float2 wp=stuv*3.03;
float seam=abs(wp.x-wp.y*(1.2-wp.y*wp.y/32.768)/3.);
float clump=sin(wp.x*1.6+cos(wp.y*1.8))+.62*cos(wp.y*3.+sin(wp.x*4.))+.16*sin(wp.x*19.+wp.y*12.);
float frost=smoothstep(.86,1.56,clump+ice.r*.46)*smoothstep(.48,1.64,seam);
float damp=1.-smoothstep(.08,.51,abs(clump)+seam*.1);
_surface.diffuse.rgb=mix(_surface.diffuse.rgb*float3(.74,.82,.92)*(1.-damp*.34),ice*float3(.55,.65,.76),frost*.86);
_surface.specular.rgb=float3(.05+damp*.43);'''})
    root.childNodeWithName_recursively_('island',True).childNodes()[0].geometry().setMaterials_([trail])
    sky=ImageEnhance.Color(scan('sky')).enhance(.25)
    sky.thumbnail((3072,1536))
    scene.background().setContents_(bitmap(ImageEnhance.Brightness(sky).enhance(.56)))
    def color(r,g,b,a=1):return ak.NSColor.colorWithSRGBRed_green_blue_alpha_(r,g,b,a)
    scene.setFogColor_(color(.38,.47,.525))
    scene.setFogStartDistance_(2.6)
    scene.setFogDensityExponent_(1.36)
    scene.setFogEndDistance_(26.)
    for obj in root.childNodes():
        light=obj.light()
        if not light:continue
        if light.castsShadow():
            light.setShadowMapSize_((2048,2048))
            light.setShadowRadius_(2.5)
            light.setColor_(color(.73,.85,1.))
            light.setIntensity_(1340)
        if light.type()==sc.SCNLightTypeAmbient:
            light.setIntensity_(240)
            light.setColor_(color(.53,.69,.84))
        if obj.name()=='fill':
            light.setColor_(color(.91,.94,1))
            light.setIntensity_(1140)
            light.setAttenuationEndDistance_(3.25)
    for n in [0,1,4,5]:
        mat=prefab(n).geometry().firstMaterial()
        mat.diffuse().setIntensity_(.58)
    for index,(rate,speed,size,stretch) in enumerate([(5700,9,.007,.006),(100,.62,.009,0)]):
        rain=sc.SCNParticleSystem.particleSystem()
        rain.setEmitterShape_(sc.SCNBox.boxWithWidth_height_length_chamferRadius_(21,.08,21,0))
        rain.setBirthRate_(rate)
        rain.setBirthDirection_(sc.SCNParticleBirthDirectionConstant)
        rain.setEmittingDirection_((.12,-.99,.04))
        rain.setParticleVelocity_(speed)
        rain.setParticleVelocityVariation_(speed*.16)
        rain.setSpreadingAngle_(3 if index==0 else 21)
        rain.setParticleLifeSpan_(10/speed)
        rain.setParticleColor_(color(.71,.85,1,.28 if index==0 else .52))
        sprite=Image.new('RGBA',(64,64),(255,255,255,0))
        ImageDraw.Draw(sprite).ellipse((12,4,52,60),fill=(255,255,255,225))
        rain.setParticleImage_(bitmap(sprite.filter(ImageFilter.GaussianBlur(6))))
        rain.setParticleSize_(size)
        rain.setParticleSizeVariation_(size*.35)
        rain.setStretchFactor_(stretch)
        rain.setBlendMode_(sc.SCNParticleBlendModeAlpha)
        rain.setLoops_(True)
        emitter=sc.SCNNode.node()
        emitter.setPosition_((-.7,8,0))
        emitter.addParticleSystem_(rain)
        root.addChildNode_(emitter)
