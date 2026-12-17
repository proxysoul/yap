-- Vulkan on Windows: the same forest scene, same HLSL, rendered offscreen at 1920x1080 with 4x MSAA and sun shadows, read back to vulkan.bmp
use windows.yap
tape vCreateInstance 8
tape vEnumeratePhysicalDevices 8
tape vGetPhysicalDeviceProperties 8
tape vGetPhysicalDeviceMemoryProperties 8
tape vCreateDevice 8
tape vGetDeviceQueue 8
tape vCreateCommandPool 8
tape vAllocateCommandBuffers 8
tape vCreateFence 8
tape vBeginCommandBuffer 8
tape vEndCommandBuffer 8
tape vQueueSubmit 8
tape vWaitForFences 8
tape vResetFences 8
tape vCreateImage 8
tape vGetImageMemoryRequirements 8
tape vAllocateMemory 8
tape vBindImageMemory 8
tape vCreateImageView 8
tape vCreateBuffer 8
tape vGetBufferMemoryRequirements 8
tape vBindBufferMemory 8
tape vMapMemory 8
tape vUnmapMemory 8
tape vCreateSampler 8
tape vCreateDescriptorSetLayout 8
tape vCreatePipelineLayout 8
tape vCreateDescriptorPool 8
tape vAllocateDescriptorSets 8
tape vUpdateDescriptorSets 8
tape vCreateShaderModule 8
tape vCreateGraphicsPipelines 8
tape vCmdPipelineBarrier 8
tape vCmdCopyBufferToImage 8
tape vCmdCopyImageToBuffer 8
tape vCmdBeginRendering 8
tape vCmdEndRendering 8
tape vCmdSetViewport 8
tape vCmdSetScissor 8
tape vCmdBindPipeline 8
tape vCmdBindDescriptorSets 8
tape vCmdPushConstants 8
tape vCmdBindVertexBuffers 8
tape vCmdDraw 8
tape vk 8
tape inst 8
tape pdev 8
tape pdevs 64
tape device 8
tape queue 8
tape pool 8
tape cmd 8
tape fence 8
tape vimg 8
tape vmem 8
tape vview 8
tape vbuf 8
tape vptr 8
tape sampler 8
tape shsampler 8
tape setlayout 8
tape playout 8
tape dpool 8
tape cmdlist 8
tape appinfo 48
tape ici 64
tape props 824
tape memprops 520
tape prio 4
tape qci 40
tape feat13 80
tape feats 220
tape dci 72
tape cpci 24
tape cbai 32
tape fci 24
tape cbbi 32
tape subi 72
tape imci 88
tape mreq 24
tape mai 32
tape ivci 80
tape bci 56
tape smci 80
tape binds 96
tape dslci 32
tape pcr 12
tape plci 48
tape psizes 16
tape dpci 40
tape layouts 40
tape dsai 40
tape sets 40
tape iinfo 96
tape writes 128
tape spv 32768
tape mods 56
tape stages 96
tape vibd 12
tape viad 48
tape vis 48
tape ias 32
tape vps 48
tape rs 64
tape ms 48
tape dss 104
tape cba 32
tape cbs 56
tape dyn 8
tape dys 32
tape prc 40
tape cfmt 4
tape gpci 144
tape pipes 32
tape images 96
tape mems 96
tape views 96
tape vbufs 32
tape staging 8
tape stmem 8
tape stptr 8
tape rbbuf 8
tape rbmem 8
tape rbptr 8
tape imb 72
tape regions 336
tape cpy 56
tape catt 72
tape datt 72
tape rinfo 72
tape vport 24
tape rect 16
tape dc 96
tape vcur 8
tape zero8 8
tape outname 16
tape names 128
row vcount 4
stash vtype
stash mbits
stash mwant
stash mtype
stash mi2
stash mcount
stash ii
stash fmt
stash lw
stash lh
stash lev
stash samp
stash usage
stash aspect
stash slot
stash tbase
stash lofs
stash ti
stash mi
stash oi
stash mk
stash bk
stash frames
stash fi
stash full
stash spvlen
stash olay
stash nlay
stash rbsize
set width 1920
set height 1080
yap yap gpu: Vulkan 1.3, offscreen 1920x1080, 4x MSAA, sun shadows
do win_plugs
plug vk vulkan-1.dll
hook vCreateInstance vk vkCreateInstance
hook vEnumeratePhysicalDevices vk vkEnumeratePhysicalDevices
hook vGetPhysicalDeviceProperties vk vkGetPhysicalDeviceProperties
hook vGetPhysicalDeviceMemoryProperties vk vkGetPhysicalDeviceMemoryProperties
hook vCreateDevice vk vkCreateDevice
hook vGetDeviceQueue vk vkGetDeviceQueue
hook vCreateCommandPool vk vkCreateCommandPool
hook vAllocateCommandBuffers vk vkAllocateCommandBuffers
hook vCreateFence vk vkCreateFence
hook vBeginCommandBuffer vk vkBeginCommandBuffer
hook vEndCommandBuffer vk vkEndCommandBuffer
hook vQueueSubmit vk vkQueueSubmit
hook vWaitForFences vk vkWaitForFences
hook vResetFences vk vkResetFences
hook vCreateImage vk vkCreateImage
hook vGetImageMemoryRequirements vk vkGetImageMemoryRequirements
hook vAllocateMemory vk vkAllocateMemory
hook vBindImageMemory vk vkBindImageMemory
hook vCreateImageView vk vkCreateImageView
hook vCreateBuffer vk vkCreateBuffer
hook vGetBufferMemoryRequirements vk vkGetBufferMemoryRequirements
hook vBindBufferMemory vk vkBindBufferMemory
hook vMapMemory vk vkMapMemory
hook vUnmapMemory vk vkUnmapMemory
hook vCreateSampler vk vkCreateSampler
hook vCreateDescriptorSetLayout vk vkCreateDescriptorSetLayout
hook vCreatePipelineLayout vk vkCreatePipelineLayout
hook vCreateDescriptorPool vk vkCreateDescriptorPool
hook vAllocateDescriptorSets vk vkAllocateDescriptorSets
hook vUpdateDescriptorSets vk vkUpdateDescriptorSets
hook vCreateShaderModule vk vkCreateShaderModule
hook vCreateGraphicsPipelines vk vkCreateGraphicsPipelines
hook vCmdPipelineBarrier vk vkCmdPipelineBarrier
hook vCmdCopyBufferToImage vk vkCmdCopyBufferToImage
hook vCmdCopyImageToBuffer vk vkCmdCopyImageToBuffer
hook vCmdBeginRendering vk vkCmdBeginRendering
hook vCmdEndRendering vk vkCmdEndRendering
hook vCmdSetViewport vk vkCmdSetViewport
hook vCmdSetScissor vk vkCmdSetScissor
hook vCmdBindPipeline vk vkCmdBindPipeline
hook vCmdBindDescriptorSets vk vkCmdBindDescriptorSets
hook vCmdPushConstants vk vkCmdPushConstants
hook vCmdBindVertexBuffers vk vkCmdBindVertexBuffers
hook vCmdDraw vk vkCmdDraw
do instance
do devices
do commands
do targets
do upload_textures
do meshes
do descriptors
do shaders
do pipelines
set full 0
do frame
set frames 120
do clock_start
set fi 0
vibe timed
do frame
add fi 1
if fi < frames timed
do clock_stop
div micros frames
set at 0
ink out at \s\sframe time\s
num out at micros
ink out at \sus average over\s
num out at frames
ink out at \sframes, shadow pass + main pass, CPU wall clock incl. GPU wait\n
spill out at
set full 1
do frame
do readback_bmp
dip 0
vibe instance
set at 0
ink names at yap\0
set at 0
pack appinfo at 0
aim appinfo.16 names
set at 44
pack appinfo at 0x403000
set at 0
pack ici at 1
aim ici.24 appinfo
set wa 0
ink what wa instance
ring vCreateInstance r ici 0 inst
do check
done
vibe devices
set at 0
pack names at 4
ring vEnumeratePhysicalDevices r *inst names pdevs
do check
set ii 0
vibe dv_next
set hv ii
mul hv 8
set hat 0
copy pdev hat pdevs hv 8
ring vGetPhysicalDeviceProperties r *pdev props
unpack hv props 16
if hv = 2 dv_found
add ii 1
unpack hv names 0
if ii < hv dv_next
set r 1
set wa 0
ink what wa discrete GPU
do check
vibe dv_found
set at 0
ink out at \s\sGPU\s
set wi 20
vibe dv_name
grab wc props wi
if wc = 0 dv_named
push out at wc
add wi 1
slide dv_name
vibe dv_named
ring vGetPhysicalDeviceMemoryProperties r *pdev memprops
unpack mcount memprops 0
ink out at ,\s
num out at mcount
ink out at \smemory types\n
spill out at
set at 0
pack prio at 0x3F800000
set at 0
pack qci at 2
set at 24
pack qci at 1
aim qci.32 prio
set at 0
pack feat13 at 53
set at 64
pack feat13 at 1
set at 76
pack feats at 1
set at 0
pack dci at 3
aim dci.8 feat13
set at 20
pack dci at 1
aim dci.24 qci
aim dci.64 feats
set wa 0
ink what wa device
ring vCreateDevice r *pdev dci 0 device
do check
ring vGetDeviceQueue r *device 0 0 queue
do say
done
vibe commands
set at 0
pack cpci at 39
set at 16
pack cpci at 2
set wa 0
ink what wa command pool
ring vCreateCommandPool r *device cpci 0 pool
do check
set at 0
pack cbai at 40
aim cbai.16 *pool
set at 28
pack cbai at 1
ring vAllocateCommandBuffers r *device cbai cmd
do check
set at 0
pack fci at 8
ring vCreateFence r *device fci 0 fence
do check
set at 0
pack cbbi at 42
set at 16
pack cbbi at 1
set at 0
pack subi at 4
set at 40
pack subi at 1
aim subi.48 cmd
set wa 0
ink what wa queue, commands, fence
do say
done
vibe begin
ring vBeginCommandBuffer r *cmd cbbi
done
vibe submit
ring vEndCommandBuffer r *cmd
ring vQueueSubmit r *queue 1 subi *fence
set wa 0
ink what wa submit
do check
ring vWaitForFences r *device 1 fence 1 0xFFFFFFFF
ring vResetFences r *device 1 fence
done
-- memory type with all bits of mwant among mbits
vibe memtype
set mi2 0
vibe mt_loop
if mi2 >= mcount mt_fail
set hv mbits
shr hv mi2
and hv 1
if hv = 0 mt_next
set hs mi2
mul hs 8
add hs 4
unpack hv memprops hs
and hv mwant
if hv = mwant mt_found
vibe mt_next
add mi2 1
slide mt_loop
vibe mt_fail
set r 1
set wa 0
ink what wa memory type
do check
vibe mt_found
set mtype mi2
done
-- image slot with memory and a view
vibe image
set at 0
pack imci at 14
set at 20
pack imci at 1
set at 24
pack imci at fmt
pack imci at lw
pack imci at lh
pack imci at 1
set at 40
pack imci at lev
pack imci at 1
pack imci at samp
pack imci at 0
pack imci at usage
set wa 0
ink what wa image
ring vCreateImage r *device imci 0 vimg
do check
ring vGetImageMemoryRequirements r *device *vimg mreq
set at 0
pack mai at 5
set hat 0
set hv 16
copy mai hv mreq 0 8
unpack mbits mreq 16
set mwant 1
do memtype
set at 24
pack mai at mtype
ring vAllocateMemory r *device mai 0 vmem
do check
ring vBindImageMemory r *device *vimg *vmem 0
do check
set at 0
pack ivci at 15
aim ivci.24 *vimg
set at 32
pack ivci at 1
pack ivci at fmt
set at 56
pack ivci at aspect
pack ivci at 0
pack ivci at lev
pack ivci at 0
pack ivci at 1
ring vCreateImageView r *device ivci 0 vview
do check
set hv slot
mul hv 8
set hs hv
copy images hs vimg 0 8
set hs hv
copy mems hs vmem 0 8
set hs hv
copy views hs vview 0 8
done
-- host-visible buffer in vbuf/vmem, mapped to vptr
vibe buffer
set at 0
pack bci at 12
set at 24
pack bci at lw
pack bci at 0
set at 32
pack bci at usage
set wa 0
ink what wa buffer
ring vCreateBuffer r *device bci 0 vbuf
do check
ring vGetBufferMemoryRequirements r *device *vbuf mreq
set at 0
pack mai at 5
set hat 0
set hv 16
copy mai hv mreq 0 8
unpack mbits mreq 16
set mwant 6
do memtype
set at 24
pack mai at mtype
ring vAllocateMemory r *device mai 0 vmem
do check
ring vBindBufferMemory r *device *vbuf *vmem 0
do check
ring vMapMemory r *device *vmem 0 lw 0 vptr
do check
done
vibe targets
set slot 0
set fmt 50
set lw width
set lh height
set lev 1
set samp 4
set usage 0x10
set aspect 1
do image
set slot 1
set fmt 126
set usage 0x20
set aspect 2
do image
set slot 2
set fmt 50
set samp 1
set usage 0x11
set aspect 1
do image
set slot 3
set fmt 126
set lw 4096
set lh 4096
set usage 0x24
set aspect 2
do image
set lw width
mul lw height
mul lw 4
set rbsize lw
set usage 2
do buffer
set hat 0
copy rbbuf hat vbuf 0 8
set hat 0
copy rbmem hat vmem 0 8
set hat 0
copy rbptr hat vptr 0 8
set wa 0
ink what wa targets 1920x1080 4x MSAA, shadow 4096
do say
done
-- textures: 7 photo scans through WIC into a staging buffer, then copied to device images with 6 mips
vibe upload_textures
set lw 22364160
mul lw 7
set usage 1
do buffer
set hat 0
copy staging hat vbuf 0 8
set hat 0
copy stptr hat vptr 0 8
do begin
set ti 0
set at 0
ink fname at boulder.png\0
set fmt 43
do texup
set at 0
ink fname at stump.png\0
set fmt 43
do texup
set at 0
ink fname at mossbank.png\0
set fmt 43
do texup
set at 0
ink fname at outcrop.png\0
set fmt 43
do texup
set at 0
ink fname at forest_leaves_02-color.jpg\0
set fmt 43
do texup
set at 0
ink fname at forest_leaves_02-normal.jpg\0
set fmt 37
do texup
set at 0
ink fname at forest_leaves_02-arm.jpg\0
set fmt 37
do texup
do submit
set wa 0
ink what wa 7 textures, 2048 with 6 mips
do say
done
vibe texup
do texload
set tbase ti
mul tbase 22364160
set hat 0
copy hw hat stptr 0 8
set hadd tbase
do hw_add
ring fmove r *hw mip0 16777216
set hadd 16777216
do hw_add
ring fmove r *hw mipr 5586944
set slot ti
add slot 4
set lw 2048
set lh 2048
set lev 6
set samp 1
set usage 6
set aspect 1
do image
set olay 0
set nlay 7
do barrier_all
set lev 0
set lw 2048
set lofs tbase
set hs 0
vibe tu_level
set at hs
pack regions at lofs
pack regions at 0
pack regions at 0
pack regions at 0
pack regions at 1
pack regions at lev
pack regions at 0
pack regions at 1
pack regions at 0
pack regions at 0
pack regions at 0
pack regions at lw
pack regions at lw
pack regions at 1
add hs 56
set hv lw
mul hv lw
mul hv 4
add lofs hv
shr lw 1
add lev 1
if lev < 6 tu_level
ring vCmdCopyBufferToImage r *cmd *staging *vimg 7 6 regions
set olay 7
set nlay 5
do barrier_all
add ti 1
done
-- one image barrier on vimg covering every mip, from olay to nlay
vibe barrier_all
set at 0
pack imb at 45
set at 16
pack imb at 0x18000
pack imb at 0x18000
pack imb at olay
pack imb at nlay
pack imb at 0xFFFFFFFF
pack imb at 0xFFFFFFFF
aim imb.40 *vimg
set at 48
pack imb at aspect
pack imb at 0
pack imb at 6
pack imb at 0
pack imb at 1
ring vCmdPipelineBarrier r *cmd 0x10000 0x10000 0 0 0 0 0 1 imb
done
vibe barrier_slot
set hv slot
mul hv 8
set hat 0
copy vimg hat images hv 8
set lev 1
set at 0
pack imb at 45
set at 16
pack imb at 0x18000
pack imb at 0x18000
pack imb at olay
pack imb at nlay
pack imb at 0xFFFFFFFF
pack imb at 0xFFFFFFFF
aim imb.40 *vimg
set at 48
pack imb at aspect
pack imb at 0
pack imb at 1
pack imb at 0
pack imb at 1
ring vCmdPipelineBarrier r *cmd 0x10000 0x10000 0 0 0 0 0 1 imb
done
vibe meshes
set mi 0
set at 0
ink fname at boulder.mesh\0
do meshup
set at 0
ink fname at stump.mesh\0
do meshup
set at 0
ink fname at mossbank.mesh\0
do meshup
set at 0
ink fname at outcrop.mesh\0
do meshup
set wa 0
ink what wa 4 scanned meshes
do say
done
vibe meshup
set wa 0
set hat 0
copy what wa fname 0 12
slurp meshdata fname got
set r 0
if got != 0xFFFFFFFF mu_read
set r 1
vibe mu_read
do check
set lw got
set usage 0x80
do buffer
ring fmove r *vptr meshdata got
set hv mi
mul hv 8
copy vbufs hv vbuf 0 8
set hv got
div hv 32
drop vcount mi hv
add mi 1
done
-- descriptors: wrap and shadow samplers baked into one layout, 5 sets of 4 textures
vibe descriptors
set at 0
pack smci at 31
set at 20
pack smci at 1
pack smci at 1
pack smci at 1
pack smci at 0
pack smci at 0
pack smci at 0
pack smci at 0
set at 48
pack smci at 1
pack smci at 0x41800000
set at 68
pack smci at 0x447A0000
set wa 0
ink what wa samplers
ring vCreateSampler r *device smci 0 sampler
do check
set at 28
pack smci at 0
pack smci at 3
pack smci at 3
pack smci at 3
pack smci at 0
pack smci at 0
pack smci at 0
pack smci at 1
pack smci at 3
pack smci at 0
pack smci at 0
pack smci at 3
ring vCreateSampler r *device smci 0 shsampler
do check
set at 0
pack binds at 0
pack binds at 2
pack binds at 3
pack binds at 0x11
set at 24
pack binds at 1
pack binds at 2
pack binds at 1
pack binds at 0x11
set at 48
pack binds at 2
pack binds at 0
pack binds at 1
pack binds at 0x11
aim binds.64 sampler
set at 72
pack binds at 3
pack binds at 0
pack binds at 1
pack binds at 0x11
aim binds.88 shsampler
set at 0
pack dslci at 32
set at 20
pack dslci at 4
aim dslci.24 binds
set wa 0
ink what wa set layout
ring vCreateDescriptorSetLayout r *device dslci 0 setlayout
do check
set at 0
pack pcr at 0x11
pack pcr at 0
pack pcr at 96
set at 0
pack plci at 30
set at 20
pack plci at 1
aim plci.24 setlayout
set at 32
pack plci at 1
aim plci.40 pcr
ring vCreatePipelineLayout r *device plci 0 playout
do check
set at 0
pack psizes at 2
pack psizes at 20
pack psizes at 0
pack psizes at 10
set at 0
pack dpci at 33
set at 20
pack dpci at 5
pack dpci at 2
aim dpci.32 psizes
ring vCreateDescriptorPool r *device dpci 0 dpool
do check
set hs 0
vibe ds_layouts
set hat hs
copy layouts hat setlayout 0 8
add hs 8
if hs < 40 ds_layouts
set at 0
pack dsai at 34
aim dsai.16 *dpool
set at 24
pack dsai at 5
aim dsai.32 layouts
set wa 0
ink what wa descriptor sets
ring vAllocateDescriptorSets r *device dsai sets
do check
set bk 0
set ti 4
set mk 5
set lev 6
do set_write
set bk 1
vibe ds_rock
set ti bk
sub ti 1
set mk ti
set lev ti
do set_write
add bk 1
if bk < 5 ds_rock
set wa 0
ink what wa 5 descriptor sets
do say
done
vibe set_write
set hs ti
add hs 4
mul hs 8
set hat 8
copy iinfo hat views hs 8
set at 16
pack iinfo at 5
set hs mk
add hs 4
mul hs 8
set hat 32
copy iinfo hat views hs 8
set at 40
pack iinfo at 5
set hs lev
add hs 4
mul hs 8
set hat 56
copy iinfo hat views hs 8
set at 64
pack iinfo at 5
set hat 80
copy iinfo hat views 24 8
set at 88
pack iinfo at 5
set hs bk
mul hs 8
set at 0
pack writes at 35
set hat 16
copy writes hat sets hs 8
set at 24
pack writes at 0
pack writes at 0
pack writes at 3
pack writes at 2
aim writes.40 iinfo
set at 64
pack writes at 35
set hat 80
copy writes hat sets hs 8
set at 88
pack writes at 1
pack writes at 0
pack writes at 1
pack writes at 2
aim writes.104 iinfo.72
ring vUpdateDescriptorSets r *device 2 writes 0 0
done
-- SPIR-V: one module, scene.spv, written by gpu/spirv.yap from gpu/scene.spvasm, seven entry points
vibe shaders
set at 0
ink fname at scene.spv\0
set slot 0
do module
set at 0
ink fname at scene.spv\0
set slot 1
do module
set at 0
ink fname at scene.spv\0
set slot 2
do module
set at 0
ink fname at scene.spv\0
set slot 3
do module
set at 0
ink fname at scene.spv\0
set slot 4
do module
set at 0
ink fname at scene.spv\0
set slot 5
do module
set at 0
ink fname at scene.spv\0
set slot 6
do module
set wa 0
ink what wa 7 stages from scene.spv, SPIR-V written by yap
do say
done
vibe module
slurp spv fname spvlen
set r 0
if spvlen != 0xFFFFFFFF md_read
set r 1
vibe md_read
set wa 0
ink what wa read SPIR-V
do check
set at 0
pack ivci at 16
set at 8
pack ivci at 0
pack ivci at 0
pack ivci at 0
pack ivci at 0
set at 24
pack ivci at spvlen
pack ivci at 0
aim ivci.32 spv
ring vCreateShaderModule r *device ivci 0 vview
do check
set hv slot
mul hv 8
copy mods hv vview 0 8
done
-- pipelines: sky, ground, mesh, shadow, with dynamic rendering
vibe pipelines
set at 0
ink names at vsSky\0
set at 16
ink names at psSky\0
set at 32
ink names at vsGround\0
set at 48
ink names at psGround\0
set at 64
ink names at vsMesh\0
set at 80
ink names at psMesh\0
set at 96
ink names at vsShadow\0
set at 0
pack stages at 18
set at 20
pack stages at 1
set at 48
pack stages at 18
set at 68
pack stages at 16
set at 0
pack vibd at 0
pack vibd at 32
pack vibd at 0
set at 0
pack viad at 0
pack viad at 0
pack viad at 106
pack viad at 0
pack viad at 1
pack viad at 0
pack viad at 106
pack viad at 12
pack viad at 2
pack viad at 0
pack viad at 103
pack viad at 24
set at 0
pack vis at 19
set at 0
pack ias at 20
set at 20
pack ias at 3
set at 0
pack vps at 22
set at 20
pack vps at 1
set at 32
pack vps at 1
set at 0
pack rs at 23
set at 56
pack rs at 0x3F800000
set at 0
pack ms at 24
set at 20
pack ms at 4
set at 0
pack dss at 25
set at 28
pack cba at 15
set at 0
pack cbs at 26
set at 28
pack cbs at 1
aim cbs.32 cba
set at 0
pack dyn at 0
pack dyn at 1
set at 0
pack dys at 27
set at 20
pack dys at 2
aim dys.24 dyn
set at 0
pack cfmt at 50
set at 0
pack prc at 1000044002
set at 20
pack prc at 1
aim prc.24 cfmt
set at 32
pack prc at 126
set at 0
pack gpci at 28
aim gpci.8 prc
set at 20
pack gpci at 2
aim gpci.24 stages
aim gpci.32 vis
aim gpci.40 ias
aim gpci.56 vps
aim gpci.64 rs
aim gpci.72 ms
aim gpci.80 dss
aim gpci.88 cbs
aim gpci.96 dys
aim gpci.104 *playout
set at 20
pack dss at 0
pack dss at 0
pack dss at 7
aim stages.24 *mods.0
aim stages.32 names.0
aim stages.72 *mods.8
aim stages.80 names.16
set wa 0
ink what wa pipeline sky
ring vCreateGraphicsPipelines r *device 0 1 gpci 0 pipes.0
do check
set at 20
pack dss at 1
pack dss at 1
pack dss at 1
aim stages.24 *mods.16
aim stages.32 names.32
aim stages.72 *mods.24
aim stages.80 names.48
set wa 0
ink what wa pipeline ground
ring vCreateGraphicsPipelines r *device 0 1 gpci 0 pipes.8
do check
set at 20
pack vis at 1
aim vis.24 vibd
set at 32
pack vis at 3
aim vis.40 viad
aim stages.24 *mods.32
aim stages.32 names.64
aim stages.72 *mods.40
aim stages.80 names.80
set wa 0
ink what wa pipeline mesh
ring vCreateGraphicsPipelines r *device 0 1 gpci 0 pipes.16
do check
set at 20
pack gpci at 1
aim stages.24 *mods.48
aim stages.32 names.96
set at 20
pack ms at 1
set at 40
pack rs at 1
set at 44
pack rs at 0x40000000
set at 52
pack rs at 0x40000000
set at 20
pack prc at 0
set at 28
pack cbs at 0
set wa 0
ink what wa pipeline shadow
ring vCreateGraphicsPipelines r *device 0 1 gpci 0 pipes.24
do check
set wa 0
ink what wa 4 pipelines
do say
done
-- one frame: shadow pass, then sky, ground and rocks into the MSAA target resolved by the pass itself
vibe frame
do begin
set aspect 2
set slot 3
set olay 0
set nlay 3
do barrier_slot
set aspect 1
set slot 0
set nlay 2
do barrier_slot
set slot 2
do barrier_slot
set aspect 2
set slot 1
set nlay 3
do barrier_slot
do consts_camera
set at 0
pack datt at 1000044001
set hat 16
copy datt hat views 24 8
set at 24
pack datt at 3
set at 44
pack datt at 1
pack datt at 0
pack datt at 0x3F800000
set at 0
pack rinfo at 1000044000
set at 20
pack rinfo at 0
pack rinfo at 0
pack rinfo at 4096
pack rinfo at 4096
set at 36
pack rinfo at 1
set at 44
pack rinfo at 0
aim rinfo.56 datt
ring vCmdBeginRendering r *cmd rinfo
set at 0
pack vport at 0
pack vport at 0
pack vport at 0x45800000
pack vport at 0x45800000
pack vport at 0
pack vport at 0x3F800000
set at 0
pack rect at 0
pack rect at 0
pack rect at 4096
pack rect at 4096
ring vCmdSetViewport r *cmd 0 1 vport
ring vCmdSetScissor r *cmd 0 1 rect
ring vCmdBindPipeline r *cmd 0 *pipes.24
ring vCmdBindDescriptorSets r *cmd 0 *playout 0 1 sets 0 0
do draw_objects
ring vCmdEndRendering r *cmd
set aspect 2
set slot 3
set olay 3
set nlay 5
do barrier_slot
set at 0
pack catt at 1000044001
set hat 16
copy catt hat views 0 8
set at 24
pack catt at 2
pack catt at 2
set hat 32
copy catt hat views 16 8
set at 40
pack catt at 2
set at 44
pack catt at 1
pack catt at 0
set hat 16
copy datt hat views 8 8
set at 28
pack rinfo at width
pack rinfo at height
set at 44
pack rinfo at 1
aim rinfo.48 catt
ring vCmdBeginRendering r *cmd rinfo
set at 0
pack vport at 0
pack vport at 0
pack vport at 0x44F00000
pack vport at 0x44870000
set at 8
pack rect at width
pack rect at height
ring vCmdSetViewport r *cmd 0 1 vport
ring vCmdSetScissor r *cmd 0 1 rect
ring vCmdBindPipeline r *cmd 0 *pipes.0
ring vCmdBindDescriptorSets r *cmd 0 *playout 0 1 sets 0 0
ring vCmdPushConstants r *cmd *playout 0x11 0 96 dc
ring vCmdDraw r *cmd 3 1 0 0
ring vCmdBindPipeline r *cmd 0 *pipes.8
ring vCmdDraw r *cmd 960000 1 0 0
ring vCmdBindPipeline r *cmd 0 *pipes.16
do draw_objects
ring vCmdEndRendering r *cmd
if full = 0 fr_submit
set aspect 1
set slot 2
set olay 2
set nlay 6
do barrier_slot
set at 0
pack cpy at 0
pack cpy at 0
pack cpy at 0
pack cpy at 0
pack cpy at 1
pack cpy at 0
pack cpy at 0
pack cpy at 1
pack cpy at 0
pack cpy at 0
pack cpy at 0
pack cpy at width
pack cpy at height
pack cpy at 1
set hat 0
copy vimg hat images 16 8
ring vCmdCopyImageToBuffer r *cmd *vimg 6 *rbbuf 1 cpy
vibe fr_submit
do submit
done
vibe consts_camera
set at 0
pack dc at 0
pack dc at 1650
set hv 0
sub hv 2500
pack dc at hv
pack dc at 873
pack dc at 500
pack dc at 1300
pack dc at 10000
pack dc at 1778
set at 64
set hv 0
sub hv 800
pack dc at hv
pack dc at 450
pack dc at 200
pack dc at 0
set at 60
pack dc at width
set at 92
pack dc at height
done
vibe draw_objects
set oi 0
vibe do_next
if oi >= objects do_end
set at 32
grab hv ox oi
pack dc at hv
grab hv oy oi
pack dc at hv
grab hv oz oi
pack dc at hv
grab hv ow oi
pack dc at hv
grab hv osx oi
pack dc at hv
grab hv osy oi
pack dc at hv
grab hv osz oi
pack dc at hv
set at 80
grab hv oa oi
pack dc at hv
grab hv orr oi
pack dc at hv
grab bk ob oi
set hv bk
mul hv 8
set hat 0
copy vcur hat sets hv 8
ring vCmdBindDescriptorSets r *cmd 0 *playout 0 1 vcur 0 0
ring vCmdPushConstants r *cmd *playout 0x11 0 96 dc
grab mk om oi
set hv mk
mul hv 8
set hat 0
copy vcur hat vbufs hv 8
ring vCmdBindVertexBuffers r *cmd 0 1 vcur zero8
grab hv vcount mk
ring vCmdDraw r *cmd hv 1 0 0
add oi 1
slide do_next
vibe do_end
done
vibe readback_bmp
set hv width
mul hv height
mul hv 4
ring fmove r img.54 *rbptr hv
do bmp_header
set hv width
mul hv height
mul hv 4
add hv 54
set at 0
ink outname at vulkan.bmp\0
dump img hv outname ok
set at 0
ink out at \s\swrote vulkan.bmp,\s
num out at hv
ink out at \sbytes\n
spill out at
done
