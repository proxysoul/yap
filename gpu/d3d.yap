-- DirectX 12 module: device, pipelines, textures, meshes and one frame of the scanned-rock scene; dx12.yap and dx12-fly.yap drive it
use windows.yap
tape d3d 8
tape dxgi 8
tape dcomp 8
tape fdevice 8
tape fserial 8
tape ffactory 8
tape fcompile 8
tape factory 8
tape adapter 8
tape adesc 312
tape device 8
tape queue 8
tape alloc 8
tape list 8
tape fence 8
tape qdesc 16
tape rsdesc 40
tape rparams 64
tape ranges 20
tape samplers 104
tape rsblob 8
tape rserr 8
tape bptr 8
tape bsize 8
tape rootsig 8
tape hlsl 16384
tape names 256
tape blob 8
tape blobs 64
tape eblob 8
tape eptr 8
tape pso 656
tape elems 96
tape sems 48
tape psos 32
tape hdesc 16
tape rtvheap 8
tape dsvheap 8
tape srvheap 8
tape rtvh 8
tape dsvh 8
tape shvh 8
tape scpu 8
tape sgpu 8
tape hprop 20
tape rdesc 56
tape clear 20
tape rt 8
tape depth 8
tape resolved 8
tape readback 8
tape shadow 8
tape dsvdesc 24
tape srvdesc 40
tape upload 8
tape upptr 8
tape tex 8
tape texs 56
tape dloc 48
tape sloc 48
tape bar 32
tape mres 8
tape mptr 8
tape vbv 64
tape vcur 16
tape vtmp 8
tape dc 96
tape vp 24
tape sc 16
tape vpsh 24
tape scsh 16
tape clearc 16
tape rbptr 8
tape outname 16
stash camx
stash camy
stash camz
stash tgx
stash tgy
stash tgz
row vcount 4
stash step
stash fv
stash rtvinc
stash dsvinc
stash srvinc
stash hlen
stash ti
stash fmt
stash lw
stash lofs
stash lev
stash tbase
stash bb
stash ba
stash mi
stash oi
stash mk
stash bk
stash frames
stash fi
stash full
stash vram
-- setup: plug into Windows, pick the fastest GPU, build everything once
vibe dx12_setup
set width 1920
set height 1080
set camx 0
set camy 1650
set camz 0
sub camz 2500
set tgx 500
set tgy 1300
set tgz 10000
yap yap gpu: DirectX 12, offscreen 1920x1080, 4x MSAA, sun shadows
do win_plugs
plug d3d d3d12.dll
hook fdevice d3d D3D12CreateDevice
hook fserial d3d D3D12SerializeRootSignature
plug dxgi dxgi.dll
hook ffactory dxgi CreateDXGIFactory2
plug dcomp d3dcompiler_47.dll
hook fcompile dcomp D3DCompile
set wa 0
ink what wa factory
ring ffactory r 0 ids.0 factory
do check
set wa 0
ink what wa adapter
poke factory 29 r 0 2 ids.16 adapter
do check
poke adapter 10 r adesc
do check
do adapter_name
set wa 0
ink what wa device
ring fdevice r *adapter 0xC000 ids.32 device
do check
do say
poke device 8 r qdesc ids.48 queue
do check
poke device 9 r 0 ids.64 alloc
do check
poke device 12 r 0 0 *alloc 0 ids.80 list
do check
poke device 36 r 0 0 ids.96 fence
do check
set wa 0
ink what wa queue, list, fence
do say
do root_signature
do shaders
do pipelines
do heaps
do targets
do textures
do meshes
do views
poke list 9 r
poke queue 10 r 1 list
do wait
set wa 0
ink what wa uploads on the GPU
do say
done
-- benchmark 120 frames, then write one full frame to dx12.bmp
vibe dx12_bench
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
set at 0
ink outname at dx12.bmp\0
do readback_bmp
done
-- 150 frames with the camera moving through the stones, written as fly000.bmp to fly149.bmp
vibe dx12_fly
set fi 0
vibe fly_next
set camx fi
mul camx 9000
div camx 149
sub camx 6000
set hv fi
mul hv 700
div hv 149
set camy 2200
sub camy hv
set camz fi
mul camz 10500
div camz 149
sub camz 7000
set tgx fi
mul tgx 2500
div tgx 149
set hv fi
mul hv 100
div hv 149
set tgy 1200
sub tgy hv
set tgz fi
mul tgz 2000
div tgz 149
add tgz 12000
set full 1
do frame
set at 0
ink outname at fly
if fi >= 100 fly_two
push outname at 48
if fi >= 10 fly_two
push outname at 48
vibe fly_two
num outname at fi
ink outname at .bmp\0
do readback_bmp
add fi 1
if fi < 150 fly_next
done
-- adapter description: UTF-16 name and dedicated memory
vibe adapter_name
set at 0
ink out at \s\sGPU\s
set wi 0
vibe an_loop
grab wc adesc wi
if wc = 0 an_end
push out at wc
add wi 2
if wi < 256 an_loop
vibe an_end
unpack vram adesc 272
shr vram 20
unpack hv adesc 276
shl hv 12
add vram hv
ink out at ,\s
num out at vram
ink out at \sMB dedicated\n
spill out at
done
vibe wait
add fv 1
poke queue 14 r *fence fv
poke fence 9 r fv *event
ring fwait r *event 0xFFFFFFFF
done
-- root signature: 24 root constants at b0, one table of 4 textures at t0, two static samplers
vibe root_signature
set at 0
pack rsdesc at 2
pack rsdesc at 0
aim rsdesc.8 rparams
set at 16
pack rsdesc at 2
pack rsdesc at 0
aim rsdesc.24 samplers
set at 32
pack rsdesc at 1
set at 0
pack rparams at 1
pack rparams at 0
pack rparams at 0
pack rparams at 0
pack rparams at 24
pack rparams at 0
pack rparams at 0
pack rparams at 0
pack rparams at 0
pack rparams at 0
pack rparams at 1
pack rparams at 0
aim rparams.48 ranges
set at 56
pack rparams at 0
set at 0
pack ranges at 0
pack ranges at 4
pack ranges at 0
pack ranges at 0
pack ranges at 0xFFFFFFFF
set at 0
pack samplers at 0x55
pack samplers at 1
pack samplers at 1
pack samplers at 1
pack samplers at 0
pack samplers at 16
pack samplers at 1
pack samplers at 0
pack samplers at 0
pack samplers at 0x7F7FFFFF
pack samplers at 0
pack samplers at 0
pack samplers at 0
pack samplers at 0x94
pack samplers at 4
pack samplers at 4
pack samplers at 4
pack samplers at 0
pack samplers at 1
pack samplers at 4
pack samplers at 2
pack samplers at 0
pack samplers at 0x7F7FFFFF
pack samplers at 1
pack samplers at 0
pack samplers at 0
set wa 0
ink what wa root signature
ring fserial r rsdesc 1 rsblob rserr
do check
poke rsblob 3 bptr
poke rsblob 4 bsize
poke device 16 r 0 *bptr *bsize ids.112 rootsig
do check
do say
done
-- HLSL from scene.hlsl, compiled by Windows' own d3dcompiler_47.dll
vibe shaders
set at 0
ink fname at scene.hlsl\0
slurp hlsl fname hlen
set r 0
if hlen != 0xFFFFFFFF sh_read
set r 1
vibe sh_read
set wa 0
ink what wa read scene.hlsl
do check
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
set at 112
ink names at vs_5_1\0
set at 128
ink names at ps_5_1\0
set wa 0
ink what wa shader vsSky
ring fcompile r hlsl hlen 0 0 0 names.0 names.112 0x8000 0 blobs.0 eblob
do shader_check
set wa 0
ink what wa shader psSky
ring fcompile r hlsl hlen 0 0 0 names.16 names.128 0x8000 0 blobs.8 eblob
do shader_check
set wa 0
ink what wa shader vsGround
ring fcompile r hlsl hlen 0 0 0 names.32 names.112 0x8000 0 blobs.16 eblob
do shader_check
set wa 0
ink what wa shader psGround
ring fcompile r hlsl hlen 0 0 0 names.48 names.128 0x8000 0 blobs.24 eblob
do shader_check
set wa 0
ink what wa shader vsMesh
ring fcompile r hlsl hlen 0 0 0 names.64 names.112 0x8000 0 blobs.32 eblob
do shader_check
set wa 0
ink what wa shader psMesh
ring fcompile r hlsl hlen 0 0 0 names.80 names.128 0x8000 0 blobs.40 eblob
do shader_check
set wa 0
ink what wa shader vsShadow
ring fcompile r hlsl hlen 0 0 0 names.96 names.112 0x8000 0 blobs.48 eblob
do shader_check
set wa 0
ink what wa 7 shaders from one HLSL file
do say
done
vibe shader_check
if r = 0 sc_ok
poke eblob 3 eptr
poke eblob 4 hv
if hv < 8000 sc_len
set hv 8000
vibe sc_len
ring fmove r out *eptr hv
spill out hv
do check
vibe sc_ok
done
-- pipelines: sky, ground, mesh, shadow
vibe pipelines
set at 0
ink sems at POSITION\0
set at 16
ink sems at NORMAL\0
set at 32
ink sems at TEXCOORD\0
aim elems.0 sems.0
set at 12
pack elems at 6
aim elems.32 sems.16
set at 44
pack elems at 6
pack elems at 0
pack elems at 12
aim elems.64 sems.32
set at 76
pack elems at 16
pack elems at 0
pack elems at 24
aim pso.0 *rootsig
set at 120
pack pso at 0
pack pso at 0
pack pso at 0
pack pso at 0
pack pso at 2
pack pso at 1
pack pso at 1
pack pso at 2
pack pso at 1
pack pso at 1
pack pso at 4
pack pso at 15
set at 448
pack pso at 0xFFFFFFFF
pack pso at 3
pack pso at 1
pack pso at 0
pack pso at 0
pack pso at 0
pack pso at 0
pack pso at 1
pack pso at 1
set at 548
set at 572
pack pso at 3
pack pso at 1
pack pso at 91
set at 612
pack pso at 40
pack pso at 4
pack pso at 0
set at 512
pack pso at 0x0000FFFF
pack pso at 1
pack pso at 1
pack pso at 1
pack pso at 8
pack pso at 1
pack pso at 1
pack pso at 1
pack pso at 8
do pso_nodepth
set wa 0
ink what wa pipeline sky
do pso_shaders_sky
poke device 10 r pso ids.128 psos.0
do check
do pso_depth
do pso_ground
set wa 0
ink what wa pipeline ground
poke device 10 r pso ids.128 psos.8
do check
aim pso.552 elems
set at 560
pack pso at 3
do pso_mesh
set wa 0
ink what wa pipeline mesh
poke device 10 r pso ids.128 psos.16
do check
do pso_shadow
set wa 0
ink what wa pipeline shadow
poke device 10 r pso ids.128 psos.24
do check
set wa 0
ink what wa 4 pipelines
do say
done
vibe pso_nodepth
set at 496
pack pso at 0
pack pso at 0
pack pso at 8
done
vibe pso_depth
set at 496
pack pso at 1
pack pso at 1
pack pso at 2
done
vibe pso_shaders_sky
poke blobs.0 3 pso.8
poke blobs.0 4 pso.16
poke blobs.8 3 pso.24
poke blobs.8 4 pso.32
done
vibe pso_ground
poke blobs.16 3 pso.8
poke blobs.16 4 pso.16
poke blobs.24 3 pso.24
poke blobs.24 4 pso.32
done
vibe pso_mesh
poke blobs.32 3 pso.8
poke blobs.32 4 pso.16
poke blobs.40 3 pso.24
poke blobs.40 4 pso.32
done
vibe pso_shadow
poke blobs.48 3 pso.8
poke blobs.48 4 pso.16
aim pso.24 0
aim pso.32 0
set at 576
pack pso at 0
pack pso at 0
set at 616
pack pso at 1
set at 464
pack pso at 1200
pack pso at 0
pack pso at 0x40000000
done
-- descriptor heaps
vibe heaps
set at 0
pack hdesc at 2
pack hdesc at 1
pack hdesc at 0
set wa 0
ink what wa heaps
poke device 14 r hdesc ids.160 rtvheap
do check
set at 0
pack hdesc at 3
pack hdesc at 2
poke device 14 r hdesc ids.160 dsvheap
do check
set at 0
pack hdesc at 0
pack hdesc at 20
pack hdesc at 1
poke device 14 r hdesc ids.160 srvheap
do check
poke device 15 rtvinc 2
poke device 15 dsvinc 3
poke device 15 srvinc 0
poke rtvheap 9 r rtvh
poke dsvheap 9 r dsvh
set hat 0
copy shvh hat dsvh 0 8
set hat 0
copy hw hat dsvh 0 8
set hadd dsvinc
do hw_add
set hat 0
copy shvh hat hw 0 8
poke srvheap 9 r scpu
poke srvheap 10 r sgpu
done
-- render targets: 4x MSAA color and depth, a resolve target, a readback buffer and a 4096 shadow map
vibe heap_default
set at 0
pack hprop at 1
pack hprop at 0
pack hprop at 0
pack hprop at 1
pack hprop at 1
done
vibe heap_kind
set at 0
pack hprop at bb
done
vibe tex_desc
set at 0
pack rdesc at 3
pack rdesc at 0
pack rdesc at 0
pack rdesc at 0
pack rdesc at lw
pack rdesc at 0
pack rdesc at ba
set hv lev
shl hv 16
or hv 1
pack rdesc at hv
pack rdesc at fmt
pack rdesc at mk
pack rdesc at 0
pack rdesc at 0
pack rdesc at bk
done
vibe buf_desc
set at 0
pack rdesc at 1
pack rdesc at 0
pack rdesc at 0
pack rdesc at 0
pack rdesc at lw
pack rdesc at 0
pack rdesc at 1
pack rdesc at 0x00010001
pack rdesc at 0
pack rdesc at 1
pack rdesc at 0
pack rdesc at 1
pack rdesc at 0
done
vibe targets
do heap_default
set lw width
set ba height
set lev 1
set fmt 91
set mk 4
set bk 1
do tex_desc
set at 0
pack clear at 91
pack clear at 0
pack clear at 0
pack clear at 0
pack clear at 0x3F800000
set wa 0
ink what wa color target
poke device 27 r hprop 0 rdesc 4 clear ids.144 rt
do check
poke device 20 r *rt 0 *rtvh
set fmt 40
set bk 2
do tex_desc
set at 0
pack clear at 40
pack clear at 0x3F800000
pack clear at 0
set wa 0
ink what wa depth target
poke device 27 r hprop 0 rdesc 0x10 clear ids.144 depth
do check
poke device 21 r *depth 0 *dsvh
set fmt 91
set mk 1
set bk 0
do tex_desc
set wa 0
ink what wa resolve target
poke device 27 r hprop 0 rdesc 0x1000 0 ids.144 resolved
do check
set lw 4096
set ba 4096
set fmt 39
set bk 2
do tex_desc
set at 0
pack clear at 40
pack clear at 0x3F800000
set wa 0
ink what wa shadow map
poke device 27 r hprop 0 rdesc 0x10 clear ids.144 shadow
do check
set at 0
pack dsvdesc at 40
pack dsvdesc at 3
pack dsvdesc at 0
pack dsvdesc at 0
poke device 21 r *shadow dsvdesc *shvh
set bb 3
do heap_kind
set lw width
mul lw height
mul lw 4
do buf_desc
set wa 0
ink what wa readback buffer
poke device 27 r hprop 0 rdesc 0x400 0 ids.144 readback
do check
set bb 2
do heap_kind
set lw 22364160
mul lw 7
do buf_desc
set wa 0
ink what wa texture upload buffer
poke device 27 r hprop 0 rdesc 0xAC3 0 ids.144 upload
do check
poke upload 8 r 0 0 upptr
do check
set wa 0
ink what wa targets 1920x1080 4x MSAA, shadow 4096
do say
done
-- textures: 7 photo scans decoded by WIC, 6 mip levels each, copied to the GPU
vibe textures
set wa 0
ink what wa imaging
set ti 0
set at 0
ink fname at boulder.png\0
set fmt 29
do texup
set at 0
ink fname at stump.png\0
set fmt 29
do texup
set at 0
ink fname at mossbank.png\0
set fmt 29
do texup
set at 0
ink fname at outcrop.png\0
set fmt 29
do texup
set at 0
ink fname at forest_leaves_02-color.jpg\0
set fmt 29
do texup
set at 0
ink fname at forest_leaves_02-normal.jpg\0
set fmt 28
do texup
set at 0
ink fname at forest_leaves_02-arm.jpg\0
set fmt 28
do texup
poke upload 9 r 0 0
set wa 0
ink what wa 7 textures, 2048 with 6 mips
do say
done
vibe texup
do texload
set tbase ti
mul tbase 22364160
set hat 0
copy hw hat upptr 0 8
set hadd tbase
do hw_add
ring fmove r *hw mip0 16777216
set hadd 16777216
do hw_add
ring fmove r *hw mipr 5586944
do heap_default
set lw 2048
set ba 2048
set lev 6
set mk 1
set bk 0
do tex_desc
set wa 0
ink what wa texture
poke device 27 r hprop 0 rdesc 0x400 0 ids.144 tex
do check
set hv ti
mul hv 8
copy texs hv tex 0 8
aim dloc.0 *tex
set at 8
pack dloc at 0
aim sloc.0 *upload
set at 8
pack sloc at 1
set lev 0
set lw 2048
set lofs tbase
vibe tu_level
set at 16
pack dloc at lev
set at 16
pack sloc at lofs
pack sloc at 0
pack sloc at fmt
pack sloc at lw
pack sloc at lw
pack sloc at 1
set hv lw
mul hv 4
pack sloc at hv
poke list 16 r dloc 0 0 0 sloc 0
set hv lw
mul hv lw
mul hv 4
add lofs hv
shr lw 1
add lev 1
if lev < 6 tu_level
aim bar.8 *tex
set bb 0x400
set ba 0x80
do barrier
add ti 1
done
vibe barrier
set at 0
pack bar at 0
pack bar at 0
set at 16
pack bar at 0xFFFFFFFF
pack bar at bb
pack bar at ba
poke list 26 r 1 bar
done
-- meshes: four photogrammetry scans as vertex buffers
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
copy what wa fname 0 12
slurp meshdata fname got
set r 0
if got != 0xFFFFFFFF mu_read
set r 1
vibe mu_read
do check
set bb 2
do heap_kind
set lw got
do buf_desc
poke device 27 r hprop 0 rdesc 0xAC3 0 ids.144 mres
do check
poke mres 8 r 0 0 mptr
do check
ring fmove r *mptr meshdata got
poke mres 9 r 0 0
poke mres 11 vtmp
set hv mi
mul hv 16
copy vbv hv vtmp 0 8
pack vbv hv got
pack vbv hv 32
set hv got
div hv 32
drop vcount mi hv
add mi 1
done
-- shader views: 5 blocks of 4 (ground, then one per rock texture), shadow map in slot 3 of each
vibe views
set at 0
pack srvdesc at 0
pack srvdesc at 4
pack srvdesc at 0x1688
pack srvdesc at 0
pack srvdesc at 0
pack srvdesc at 0xFFFFFFFF
set bk 0
set ti 4
do view_put
set ti 5
do view_put
set ti 6
do view_put
do shadow_put
set mk 0
vibe vw_rock
set ti mk
do view_put
set ti mk
do view_put
set ti mk
do view_put
do shadow_put
add mk 1
if mk < 4 vw_rock
done
vibe view_put
set hv ti
mul hv 8
set hat 0
copy tex hat texs hv 8
set fmt 29
if ti < 5 vp_fmt
set fmt 28
vibe vp_fmt
set at 0
pack srvdesc at fmt
set hat 0
copy hw hat scpu 0 8
set hadd bk
mul hadd srvinc
do hw_add
poke device 18 r *tex srvdesc *hw
add bk 1
done
vibe shadow_put
set at 0
pack srvdesc at 41
pack srvdesc at 4
pack srvdesc at 0x1688
pack srvdesc at 0
pack srvdesc at 0
pack srvdesc at 1
set hat 0
copy hw hat scpu 0 8
set hadd bk
mul hadd srvinc
do hw_add
poke device 18 r *shadow srvdesc *hw
set at 20
pack srvdesc at 0xFFFFFFFF
add bk 1
done
-- one frame: shadow pass, then sky, ground and rocks into the MSAA target
vibe frame
poke alloc 8 r
poke list 10 r *alloc 0
poke list 28 r 1 srvheap
poke list 30 r *rootsig
poke list 20 r 4
do consts_camera
aim bar.8 *shadow
set bb 0x80
set ba 0x10
if fv = 1 fr_noshadowbarrier
do barrier
vibe fr_noshadowbarrier
poke list 47 r *shvh 1 %0x3F800000 0 0 0
poke list 46 r 0 0 0 shvh
set at 0
pack vpsh at 0
pack vpsh at 0
pack vpsh at 0x45800000
pack vpsh at 0x45800000
pack vpsh at 0
pack vpsh at 0x3F800000
set at 0
pack scsh at 0
pack scsh at 0
pack scsh at 4096
pack scsh at 4096
poke list 21 r 1 vpsh
poke list 22 r 1 scsh
poke list 25 r *psos.24
do draw_objects
aim bar.8 *shadow
set bb 0x10
set ba 0x80
do barrier
set at 0
pack vp at 0
pack vp at 0
pack vp at 0x44F00000
pack vp at 0x44870000
pack vp at 0
pack vp at 0x3F800000
set at 0
pack sc at 0
pack sc at 0
pack sc at width
pack sc at height
poke list 21 r 1 vp
poke list 22 r 1 sc
poke list 46 r 1 rtvh 0 dsvh
poke list 48 r *rtvh clearc 0 0
poke list 47 r *dsvh 1 %0x3F800000 0 0 0
poke list 25 r *psos.0
set hat 0
copy hw hat sgpu 0 8
poke list 32 r 1 *hw
poke list 36 r 0 24 dc 0
poke list 12 r 3 1 0 0
poke list 25 r *psos.8
poke list 36 r 0 24 dc 0
poke list 12 r 960000 1 0 0
poke list 25 r *psos.16
do draw_objects
if full = 0 fr_close
aim bar.8 *rt
set bb 4
set ba 0x2000
do barrier
poke list 19 r *resolved 0 *rt 0 91
aim bar.8 *resolved
set bb 0x1000
set ba 0x800
do barrier
aim dloc.0 *readback
set at 8
pack dloc at 1
set at 16
pack dloc at 0
pack dloc at 0
pack dloc at 91
pack dloc at width
pack dloc at height
pack dloc at 1
set hv width
mul hv 4
pack dloc at hv
aim sloc.0 *resolved
set at 8
pack sloc at 0
set at 16
pack sloc at 0
poke list 16 r dloc 0 0 0 sloc 0
aim bar.8 *rt
set bb 0x2000
set ba 4
do barrier
aim bar.8 *resolved
set bb 0x800
set ba 0x1000
do barrier
vibe fr_close
poke list 9 r
poke queue 10 r 1 list
do wait
done
vibe consts_camera
set at 0
pack dc at camx
pack dc at camy
pack dc at camz
pack dc at 873
pack dc at tgx
pack dc at tgy
pack dc at tgz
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
set bk 0
set hat 0
copy hw hat sgpu 0 8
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
set hat 0
copy hw hat sgpu 0 8
set hadd bk
mul hadd 4
mul hadd srvinc
do hw_add
poke list 32 r 1 *hw
poke list 36 r 0 24 dc 0
grab mk om oi
set hv mk
mul hv 16
set hat 0
copy vcur hat vbv hv 16
poke list 44 r 0 1 vcur
grab hv vcount mk
poke list 12 r hv 1 0 0
add oi 1
slide do_next
vibe do_end
done
-- read the resolved frame back and write dx12.bmp
vibe readback_bmp
poke readback 8 r 0 0 rbptr
set wa 0
ink what wa map readback
do check
set hv width
mul hv height
mul hv 4
ring fmove r img.54 *rbptr hv
poke readback 9 r 0 0
do bmp_header
set hv width
mul hv height
mul hv 4
add hv 54
dump img hv outname ok
set at 0
ink out at \s\swrote\s
copy out at outname 0 12
ink out at ,\s
num out at hv
ink out at \sbytes\n
spill out at
done
