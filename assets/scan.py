from pathlib import Path
import bpy
import numpy as np

folder=Path(__file__).resolve().parent
for name,label,budget in [('rock_photogrammetry','boulder',14500),('tree_stump_in_a_german_forest','stump',9200),('moss_covered_rock_pile','mossbank',18000),('rock_terrain_4','outcrop',26000)]:
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.gltf(filepath=str(folder/(name+'.glb')))
    objects=[o for o in bpy.context.scene.objects if o.type=='MESH']
    for ob in objects:ob.select_set(True)
    bpy.context.view_layer.objects.active=max(objects,key=lambda ob:len(ob.data.vertices))
    bpy.ops.object.join()
    model=bpy.context.object
    bpy.ops.object.transform_apply(location=True,rotation=True,scale=True)
    mesh=model.data
    print(name,len(mesh.polygons),model.dimensions[:],len(mesh.materials))
    images=[node.image for mat in mesh.materials if mat and mat.node_tree for node in mat.node_tree.nodes if node.type=='TEX_IMAGE' and node.image and node.image.colorspace_settings.name=='sRGB']
    assert len(set(images))==1,[(i.name,i.colorspace_settings.name) for i in bpy.data.images]
    img=images[0]
    img.file_format='PNG'
    img.filepath_raw=str(folder/(label+'.png'))
    img.save()
    bpy.ops.object.mode_set(mode='EDIT')
    bpy.ops.mesh.select_all(action='SELECT')
    bpy.ops.mesh.remove_doubles(threshold=max(model.dimensions)*.00001)
    bpy.ops.object.mode_set(mode='OBJECT')
    mod=model.modifiers.new('Runtime','DECIMATE')
    mod.ratio=budget/len(mesh.polygons)
    mod.use_collapse_triangulate=True
    bpy.ops.object.modifier_apply(modifier=mod.name)
    mesh.calc_loop_triangles()
    uv=mesh.uv_layers.active.data
    rows=[]
    for tri in mesh.loop_triangles:
        for k in tri.loops:
            v=mesh.vertices[mesh.loops[k].vertex_index]
            x,y,z=v.co
            a,b,c=v.normal
            u,t=uv[k].uv
            rows.append([x,z,-y,a,c,-b,u,1-t])
    data=np.array(rows,dtype='<f4')
    p=data[:,:3]
    p-=(p.min(0)+p.max(0))/2
    p/=np.ptp(p,axis=0)
    assert np.isfinite(data).all()
    data.tofile(folder/(label+'.mesh'))
    print(label,len(rows)//3)
