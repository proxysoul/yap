from pathlib import Path
import sys
import numpy as np
import SceneKit as sc
import Foundation as ns

url = ns.NSURL.fileURLWithPath_(str(Path('.play/suit.scn').resolve()))
scene, error = sc.SCNScene.sceneWithURL_options_error_(url, None, None)
assert not error, error

def layer(name):
    return scene.rootNode().childNodeWithName_recursively_(name,True).skinner()

def array(s):
    kind = 'f' if s.floatComponents() else 'u'
    width = s.bytesPerComponent()
    return np.ndarray((s.vectorCount(),s.componentsPerVector()),dtype=f'<{kind}{width}',buffer=bytes(s.data()),offset=s.dataOffset(),strides=(s.dataStride(),width)).copy()

count=0
for i in range(10):
    game,clip=layer(f'layer{i}'),layer(f'clip{i}')
    assert len(clip.bones())==len(game.bones())==102
    for a,b in zip(game.boneInverseBindTransforms(),clip.boneInverseBindTransforms()):
        np.testing.assert_array_equal(tuple(a.SCNMatrix4Value()),tuple(b.SCNMatrix4Value()))
    for getter in ['boneWeights','boneIndices']:
        np.testing.assert_array_equal(array(getattr(game,getter)()),array(getattr(clip,getter)()))
    def positions(skin):
        return array(skin.baseGeometry().geometrySourcesForSemantic_(sc.SCNGeometrySourceSemanticVertex)[0])
    np.testing.assert_array_equal(positions(game),positions(clip))
    count+=len(positions(game))
print(count,'vertices; 102 joints; identical positions, bind matrices, indices and weights')
if len(sys.argv)>1:
    trace=np.fromfile(sys.argv[1],dtype='<i4').reshape(-1,55)
    assert trace[0,0]==1 and trace[-1,0]==150 and trace[:,2].max()>1900
    for label,col in [('left wrist',43),('right wrist',49),('left ankle',31),('right ankle',40)]:
        distance=np.linalg.norm(np.diff(trace[:,col:col+3],axis=0),axis=1)
        print(label,'peak step',round(distance.max(),1),'mm')
        assert 10<distance.max()<225
