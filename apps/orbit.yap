-- yap orbit: a 3D marble game drawn straight with Metal; Yap keeps the game in whole centimetres, the GPU does the floats
-- ./orbit        play: arrows or WASD to roll, collect the gold gems
-- ./orbit auto   the marble drives itself to the nearest gem
window 1000 625 yap orbit
tape msl 6000
tape text 128
tape lc 8
tape objc 8
tape metal 8
tape fn 8
tape qc 8
tape ak 8
tape selreg 8
tape getcls 8
tape msg 8
tape arpush 8
tape arpop 8
tape mkdev 8
tape app 8
tape win 8
tape view 8
tape layer 8
tape dev 8
tape queue 8
tape lib 8
tape vfn 8
tape ffn 8
tape pdesc 8
tape cas 8
tape ca0 8
tape pso 8
tape ddesc 8
tape dss 8
tape tdesc 8
tape depth 8
tape err 8
tape nsstr 8
tape cstr 8
tape pool 8
tape drw 8
tape tex 8
tape rpd 8
tape da 8
tape cb 8
tape enc 8
tape sky 32
tape oned 8
tape vtmp 8
tape cam 32
tape cubes 1024
tape balls 512
tape modearg 16
tape title 64
tape s_nextDrawable 8
tape s_texture 8
tape s_newCommandQueue 8
tape s_commandBuffer 8
tape s_renderCommandEncoderWithDescriptor 8
tape s_setRenderPipelineState 8
tape s_setDepthStencilState 8
tape s_setVertexBytes_length_atIndex 8
tape s_setFragmentBytes_length_atIndex 8
tape s_drawPrimitives_vertexStart_vertexCount_instanceCount 8
tape s_endEncoding 8
tape s_presentDrawable 8
tape s_commit 8
tape s_renderPassDescriptor 8
tape s_colorAttachments 8
tape s_objectAtIndexedSubscript 8
tape s_setTexture 8
tape s_setLoadAction 8
tape s_setStoreAction 8
tape s_setClearColor 8
tape s_depthAttachment 8
tape s_setClearDepth 8
tape s_layer 8
tape s_setDevice 8
tape s_setPixelFormat 8
tape s_setDrawableSize 8
tape s_setContentsScale 8
tape s_windows 8
tape s_firstObject 8
tape s_contentView 8
tape s_setWantsLayer 8
tape s_setLayer 8
tape s_newLibraryWithSource_options_error 8
tape s_newFunctionWithName 8
tape s_alloc 8
tape s_init 8
tape s_setVertexFunction 8
tape s_setFragmentFunction 8
tape s_setDepthAttachmentPixelFormat 8
tape s_newRenderPipelineStateWithDescriptor_error 8
tape s_setDepthCompareFunction 8
tape s_setDepthWriteEnabled 8
tape s_newDepthStencilStateWithDescriptor 8
tape s_texture2DDescriptorWithPixelFormat_width_height_mipmapped 8
tape s_setUsage 8
tape s_setStorageMode 8
tape s_newTextureWithDescriptor 8
tape s_stringWithUTF8String 8
tape s_setTitle 8
tape s_localizedDescription 8
tape s_UTF8String 8
tape s_setFramebufferOnly 8
tape c_CAMetalLayer 8
tape c_MTLRenderPassDescriptor 8
tape c_MTLRenderPipelineDescriptor 8
tape c_MTLDepthStencilDescriptor 8
tape c_MTLTextureDescriptor 8
tape c_NSString 8
row sint 256
row plx 14
row plz 14
row plhx 14
row plhz 14
row gx 6
row gz 6
stash r
stash at
stash t
stash u
stash v
stash i
stash k
stash got
stash auto
stash ncubes
stash nballs
stash px
stash pz
stash vx
stash vz
stash yaw
stash roll
stash kup
stash kdown
stash kleft
stash kright
stash ev
stash ex
stash ey
stash score
stash shown
stash frame
stash seed
stash dx
stash dz
stash adx
stash adz
stash ox
stash oz
stash fx
stash fz
stash best
stash bi
stash cross
stash stuck
stash ms
stash spd
stash lpx
stash lpz
drop sint 0 0
drop sint 1 25
drop sint 2 50
drop sint 3 75
drop sint 4 100
drop sint 5 125
drop sint 6 150
drop sint 7 175
drop sint 8 200
drop sint 9 224
drop sint 10 249
drop sint 11 273
drop sint 12 297
drop sint 13 321
drop sint 14 345
drop sint 15 369
drop sint 16 392
drop sint 17 415
drop sint 18 438
drop sint 19 460
drop sint 20 483
drop sint 21 505
drop sint 22 526
drop sint 23 548
drop sint 24 569
drop sint 25 590
drop sint 26 610
drop sint 27 630
drop sint 28 650
drop sint 29 669
drop sint 30 688
drop sint 31 706
drop sint 32 724
drop sint 33 742
drop sint 34 759
drop sint 35 775
drop sint 36 792
drop sint 37 807
drop sint 38 822
drop sint 39 837
drop sint 40 851
drop sint 41 865
drop sint 42 878
drop sint 43 891
drop sint 44 903
drop sint 45 915
drop sint 46 926
drop sint 47 936
drop sint 48 946
drop sint 49 955
drop sint 50 964
drop sint 51 972
drop sint 52 980
drop sint 53 987
drop sint 54 993
drop sint 55 999
drop sint 56 1004
drop sint 57 1009
drop sint 58 1013
drop sint 59 1016
drop sint 60 1019
drop sint 61 1021
drop sint 62 1023
drop sint 63 1024
drop sint 64 1024
drop sint 65 1024
drop sint 66 1023
drop sint 67 1021
drop sint 68 1019
drop sint 69 1016
drop sint 70 1013
drop sint 71 1009
drop sint 72 1004
drop sint 73 999
drop sint 74 993
drop sint 75 987
drop sint 76 980
drop sint 77 972
drop sint 78 964
drop sint 79 955
drop sint 80 946
drop sint 81 936
drop sint 82 926
drop sint 83 915
drop sint 84 903
drop sint 85 891
drop sint 86 878
drop sint 87 865
drop sint 88 851
drop sint 89 837
drop sint 90 822
drop sint 91 807
drop sint 92 792
drop sint 93 775
drop sint 94 759
drop sint 95 742
drop sint 96 724
drop sint 97 706
drop sint 98 688
drop sint 99 669
drop sint 100 650
drop sint 101 630
drop sint 102 610
drop sint 103 590
drop sint 104 569
drop sint 105 548
drop sint 106 526
drop sint 107 505
drop sint 108 483
drop sint 109 460
drop sint 110 438
drop sint 111 415
drop sint 112 392
drop sint 113 369
drop sint 114 345
drop sint 115 321
drop sint 116 297
drop sint 117 273
drop sint 118 249
drop sint 119 224
drop sint 120 200
drop sint 121 175
drop sint 122 150
drop sint 123 125
drop sint 124 100
drop sint 125 75
drop sint 126 50
drop sint 127 25
drop sint 128 0
drop sint 129 4294967271
drop sint 130 4294967246
drop sint 131 4294967221
drop sint 132 4294967196
drop sint 133 4294967171
drop sint 134 4294967146
drop sint 135 4294967121
drop sint 136 4294967096
drop sint 137 4294967072
drop sint 138 4294967047
drop sint 139 4294967023
drop sint 140 4294966999
drop sint 141 4294966975
drop sint 142 4294966951
drop sint 143 4294966927
drop sint 144 4294966904
drop sint 145 4294966881
drop sint 146 4294966858
drop sint 147 4294966836
drop sint 148 4294966813
drop sint 149 4294966791
drop sint 150 4294966770
drop sint 151 4294966748
drop sint 152 4294966727
drop sint 153 4294966706
drop sint 154 4294966686
drop sint 155 4294966666
drop sint 156 4294966646
drop sint 157 4294966627
drop sint 158 4294966608
drop sint 159 4294966590
drop sint 160 4294966572
drop sint 161 4294966554
drop sint 162 4294966537
drop sint 163 4294966521
drop sint 164 4294966504
drop sint 165 4294966489
drop sint 166 4294966474
drop sint 167 4294966459
drop sint 168 4294966445
drop sint 169 4294966431
drop sint 170 4294966418
drop sint 171 4294966405
drop sint 172 4294966393
drop sint 173 4294966381
drop sint 174 4294966370
drop sint 175 4294966360
drop sint 176 4294966350
drop sint 177 4294966341
drop sint 178 4294966332
drop sint 179 4294966324
drop sint 180 4294966316
drop sint 181 4294966309
drop sint 182 4294966303
drop sint 183 4294966297
drop sint 184 4294966292
drop sint 185 4294966287
drop sint 186 4294966283
drop sint 187 4294966280
drop sint 188 4294966277
drop sint 189 4294966275
drop sint 190 4294966273
drop sint 191 4294966272
drop sint 192 4294966272
drop sint 193 4294966272
drop sint 194 4294966273
drop sint 195 4294966275
drop sint 196 4294966277
drop sint 197 4294966280
drop sint 198 4294966283
drop sint 199 4294966287
drop sint 200 4294966292
drop sint 201 4294966297
drop sint 202 4294966303
drop sint 203 4294966309
drop sint 204 4294966316
drop sint 205 4294966324
drop sint 206 4294966332
drop sint 207 4294966341
drop sint 208 4294966350
drop sint 209 4294966360
drop sint 210 4294966370
drop sint 211 4294966381
drop sint 212 4294966393
drop sint 213 4294966405
drop sint 214 4294966418
drop sint 215 4294966431
drop sint 216 4294966445
drop sint 217 4294966459
drop sint 218 4294966474
drop sint 219 4294966489
drop sint 220 4294966504
drop sint 221 4294966521
drop sint 222 4294966537
drop sint 223 4294966554
drop sint 224 4294966572
drop sint 225 4294966590
drop sint 226 4294966608
drop sint 227 4294966627
drop sint 228 4294966646
drop sint 229 4294966666
drop sint 230 4294966686
drop sint 231 4294966706
drop sint 232 4294966727
drop sint 233 4294966748
drop sint 234 4294966770
drop sint 235 4294966791
drop sint 236 4294966813
drop sint 237 4294966836
drop sint 238 4294966858
drop sint 239 4294966881
drop sint 240 4294966904
drop sint 241 4294966927
drop sint 242 4294966951
drop sint 243 4294966975
drop sint 244 4294966999
drop sint 245 4294967023
drop sint 246 4294967047
drop sint 247 4294967072
drop sint 248 4294967096
drop sint 249 4294967121
drop sint 250 4294967146
drop sint 251 4294967171
drop sint 252 4294967196
drop sint 253 4294967221
drop sint 254 4294967246
drop sint 255 4294967271
drop plx 0 700
drop plz 0 800
drop plhx 0 96
drop plhz 0 166
drop plx 1 1500
drop plz 1 600
drop plhx 1 163
drop plhz 1 134
drop plx 2 2600
drop plz 2 700
drop plhx 2 126
drop plhz 2 197
drop plx 3 3300
drop plz 3 1000
drop plhx 3 115
drop plhz 3 168
drop plx 4 900
drop plz 4 1800
drop plhx 4 120
drop plhz 4 188
drop plx 5 1800
drop plz 5 1500
drop plhx 5 140
drop plhz 5 129
drop plx 6 3000
drop plz 6 1800
drop plhx 6 93
drop plhz 6 165
drop plx 7 600
drop plz 7 2900
drop plhx 7 110
drop plhz 7 104
drop plx 8 1400
drop plz 8 2500
drop plhx 8 118
drop plhz 8 189
drop plx 9 2300
drop plz 9 2300
drop plhx 9 146
drop plhz 9 144
drop plx 10 3200
drop plz 10 2700
drop plhx 10 122
drop plhz 10 180
drop plx 11 1000
drop plz 11 3400
drop plhx 11 120
drop plhz 11 140
drop plx 12 2100
drop plz 12 3300
drop plhx 12 96
drop plhz 12 133
drop plx 13 3000
drop plz 13 3500
drop plhx 13 107
drop plhz 13 102
set at 0
pack sky at 0x66666666
pack sky at 0x3FE66666
pack sky at 0x8F5C28F6
pack sky at 0x3FE8F5C2
pack sky at 0xC28F5C29
pack sky at 0x3FEC28F5
pack sky at 0x0
pack sky at 0x3FF00000
set at 0
pack oned at 0x0
pack oned at 0x3FF00000
arg modearg 1 got
grab t modearg 0
if t != 'a manual
set auto 1
vibe manual
plug lc /usr/lib/libSystem.B.dylib
plug objc /usr/lib/libobjc.A.dylib
plug metal /System/Library/Frameworks/Metal.framework/Metal
plug qc /System/Library/Frameworks/QuartzCore.framework/QuartzCore
plug ak /System/Library/Frameworks/AppKit.framework/AppKit
hook selreg objc sel_registerName
hook getcls objc objc_getClass
hook msg objc objc_msgSend
hook arpush objc objc_autoreleasePoolPush
hook arpop objc objc_autoreleasePoolPop
hook mkdev metal MTLCreateSystemDefaultDevice
set at 0
ink text at nextDrawable\0
ring selreg s_nextDrawable.0 text
set at 0
ink text at texture\0
ring selreg s_texture.0 text
set at 0
ink text at newCommandQueue\0
ring selreg s_newCommandQueue.0 text
set at 0
ink text at commandBuffer\0
ring selreg s_commandBuffer.0 text
set at 0
ink text at renderCommandEncoderWithDescriptor:\0
ring selreg s_renderCommandEncoderWithDescriptor.0 text
set at 0
ink text at setRenderPipelineState:\0
ring selreg s_setRenderPipelineState.0 text
set at 0
ink text at setDepthStencilState:\0
ring selreg s_setDepthStencilState.0 text
set at 0
ink text at setVertexBytes:length:atIndex:\0
ring selreg s_setVertexBytes_length_atIndex.0 text
set at 0
ink text at setFragmentBytes:length:atIndex:\0
ring selreg s_setFragmentBytes_length_atIndex.0 text
set at 0
ink text at drawPrimitives:vertexStart:vertexCount:instanceCount:\0
ring selreg s_drawPrimitives_vertexStart_vertexCount_instanceCount.0 text
set at 0
ink text at endEncoding\0
ring selreg s_endEncoding.0 text
set at 0
ink text at presentDrawable:\0
ring selreg s_presentDrawable.0 text
set at 0
ink text at commit\0
ring selreg s_commit.0 text
set at 0
ink text at renderPassDescriptor\0
ring selreg s_renderPassDescriptor.0 text
set at 0
ink text at colorAttachments\0
ring selreg s_colorAttachments.0 text
set at 0
ink text at objectAtIndexedSubscript:\0
ring selreg s_objectAtIndexedSubscript.0 text
set at 0
ink text at setTexture:\0
ring selreg s_setTexture.0 text
set at 0
ink text at setLoadAction:\0
ring selreg s_setLoadAction.0 text
set at 0
ink text at setStoreAction:\0
ring selreg s_setStoreAction.0 text
set at 0
ink text at setClearColor:\0
ring selreg s_setClearColor.0 text
set at 0
ink text at depthAttachment\0
ring selreg s_depthAttachment.0 text
set at 0
ink text at setClearDepth:\0
ring selreg s_setClearDepth.0 text
set at 0
ink text at layer\0
ring selreg s_layer.0 text
set at 0
ink text at setDevice:\0
ring selreg s_setDevice.0 text
set at 0
ink text at setPixelFormat:\0
ring selreg s_setPixelFormat.0 text
set at 0
ink text at setDrawableSize:\0
ring selreg s_setDrawableSize.0 text
set at 0
ink text at setContentsScale:\0
ring selreg s_setContentsScale.0 text
set at 0
ink text at windows\0
ring selreg s_windows.0 text
set at 0
ink text at firstObject\0
ring selreg s_firstObject.0 text
set at 0
ink text at contentView\0
ring selreg s_contentView.0 text
set at 0
ink text at setWantsLayer:\0
ring selreg s_setWantsLayer.0 text
set at 0
ink text at setLayer:\0
ring selreg s_setLayer.0 text
set at 0
ink text at newLibraryWithSource:options:error:\0
ring selreg s_newLibraryWithSource_options_error.0 text
set at 0
ink text at newFunctionWithName:\0
ring selreg s_newFunctionWithName.0 text
set at 0
ink text at alloc\0
ring selreg s_alloc.0 text
set at 0
ink text at init\0
ring selreg s_init.0 text
set at 0
ink text at setVertexFunction:\0
ring selreg s_setVertexFunction.0 text
set at 0
ink text at setFragmentFunction:\0
ring selreg s_setFragmentFunction.0 text
set at 0
ink text at setDepthAttachmentPixelFormat:\0
ring selreg s_setDepthAttachmentPixelFormat.0 text
set at 0
ink text at newRenderPipelineStateWithDescriptor:error:\0
ring selreg s_newRenderPipelineStateWithDescriptor_error.0 text
set at 0
ink text at setDepthCompareFunction:\0
ring selreg s_setDepthCompareFunction.0 text
set at 0
ink text at setDepthWriteEnabled:\0
ring selreg s_setDepthWriteEnabled.0 text
set at 0
ink text at newDepthStencilStateWithDescriptor:\0
ring selreg s_newDepthStencilStateWithDescriptor.0 text
set at 0
ink text at texture2DDescriptorWithPixelFormat:width:height:mipmapped:\0
ring selreg s_texture2DDescriptorWithPixelFormat_width_height_mipmapped.0 text
set at 0
ink text at setUsage:\0
ring selreg s_setUsage.0 text
set at 0
ink text at setStorageMode:\0
ring selreg s_setStorageMode.0 text
set at 0
ink text at newTextureWithDescriptor:\0
ring selreg s_newTextureWithDescriptor.0 text
set at 0
ink text at stringWithUTF8String:\0
ring selreg s_stringWithUTF8String.0 text
set at 0
ink text at setTitle:\0
ring selreg s_setTitle.0 text
set at 0
ink text at localizedDescription\0
ring selreg s_localizedDescription.0 text
set at 0
ink text at UTF8String\0
ring selreg s_UTF8String.0 text
set at 0
ink text at setFramebufferOnly:\0
ring selreg s_setFramebufferOnly.0 text
set at 0
ink text at CAMetalLayer\0
ring getcls c_CAMetalLayer.0 text
set at 0
ink text at MTLRenderPassDescriptor\0
ring getcls c_MTLRenderPassDescriptor.0 text
set at 0
ink text at MTLRenderPipelineDescriptor\0
ring getcls c_MTLRenderPipelineDescriptor.0 text
set at 0
ink text at MTLDepthStencilDescriptor\0
ring getcls c_MTLDepthStencilDescriptor.0 text
set at 0
ink text at MTLTextureDescriptor\0
ring getcls c_MTLTextureDescriptor.0 text
set at 0
ink text at NSString\0
ring getcls c_NSString.0 text
ring arpush pool.0
-- Metal: device, queue, a CAMetalLayer in place of the window's view layer, depth texture, shaders compiled by the OS
ring mkdev dev.0
ring msg queue.0 *dev.0 *s_newCommandQueue.0
set at 0
ink text at NSApp\0
hook vtmp ak NSApp
hook fn lc memcpy
ring fn r app.0 *vtmp.0 8
ring msg win.0 *app.0 *s_windows.0
ring msg win.0 *win.0 *s_firstObject.0
ring msg view.0 *win.0 *s_contentView.0
ring msg layer.0 *c_CAMetalLayer.0 *s_layer.0
ring msg r *layer.0 *s_setDevice.0 *dev.0
ring msg r *layer.0 *s_setPixelFormat.0 80
ring msg r *layer.0 *s_setFramebufferOnly.0 1
ring msg r *layer.0 *s_setContentsScale.0 ~2
ring msg r *layer.0 *s_setDrawableSize.0 ~2000 ~1250
ring msg r *view.0 *s_setWantsLayer.0 1
ring msg r *view.0 *s_setLayer.0 *layer.0
ring msg tdesc.0 *c_MTLTextureDescriptor.0 *s_texture2DDescriptorWithPixelFormat_width_height_mipmapped.0 252 2000 1250 0
ring msg r *tdesc.0 *s_setUsage.0 4
ring msg r *tdesc.0 *s_setStorageMode.0 2
ring msg depth.0 *dev.0 *s_newTextureWithDescriptor.0 *tdesc.0
set at 0
ink msl at #include <metal_stdlib>\n
ink msl at using namespace metal;\n
ink msl at struct Inst { int4 p; int4 s; };\n
ink msl at struct Cam { int4 a; int4 b; };\n
ink msl at struct VOut { float4 pos [[position]]; float3 n; float3 wp; float3 col; float kind; };\n
ink msl at constant float3 cpos[8] = { float3(-1,-1,-1), float3(1,-1,-1), float3(1,1,-1), float3(-1,1,-1), float3(-1,-1,1), float3(1,-1,1), float3(1,1,1), float3(-1,1,1) };\n
ink msl at constant ushort cidx[36] = { 0,2,1, 0,3,2, 4,5,6, 4,6,7, 0,1,5, 0,5,4, 3,7,6, 3,6,2, 0,4,7, 0,7,3, 1,2,6, 1,6,5 };\n
ink msl at constant float3 cnrm[6] = { float3(0,0,-1), float3(0,0,1), float3(0,-1,0), float3(0,1,0), float3(-1,0,0), float3(1,0,0) };\n
ink msl at constant float3 pal[8] = { float3(0.42,0.45,0.50), float3(0.80,0.42,0.30), float3(0.30,0.62,0.78), float3(0.95,0.78,0.30), float3(0.55,0.90,0.60), float3(0.93,0.93,0.97), float3(0.62,0.48,0.85), float3(0.35,0.30,0.28) };\n
ink msl at vertex VOut vmain(uint vid [[vertex_id]], uint iid [[instance_id]], constant Inst* inst [[buffer(0)]], constant Cam& cam [[buffer(1)]]) {\n
ink msl at Inst I = inst[iid];\n
ink msl at int kind = I.p.w;\n
ink msl at float3 c = float3(I.p.xyz) / 100.0;\n
ink msl at float3 h = float3(I.s.xyz) / 100.0;\n
ink msl at float t = float(cam.b.y) / 1000.0;\n
ink msl at float3 p; float3 n;\n
ink msl at if (kind == 1 || kind == 3 || kind == 4) {\n
ink msl at uint q = vid / 6; uint k = vid % 6;\n
ink msl at uint di = (k == 1 || k == 2 || k == 4) ? 1 : 0;\n
ink msl at uint dj = (k == 2 || k == 4 || k == 5) ? 1 : 0;\n
ink msl at float lat = float(q / 24 + di) / 16.0 * M_PI_F;\n
ink msl at float lon = float(q % 24 + dj) / 24.0 * 2.0 * M_PI_F;\n
ink msl at n = float3(sin(lat) * cos(lon), cos(lat), sin(lat) * sin(lon));\n
ink msl at if (kind == 3) { c.y += 0.25 * sin(t * 2.5 + float(iid)); }\n
ink msl at if (kind == 4) { float a = float(cam.b.w) / 1000.0; float ca = cos(a); float sa = sin(a); n = float3(n.x, n.y * ca - n.z * sa, n.y * sa + n.z * ca); }\n
ink msl at p = c + n * h.x;\n
ink msl at if (kind == 4) { float a = float(cam.b.w) / 1000.0; float ca = cos(-a); float sa = sin(-a); n = float3(n.x, n.y * ca - n.z * sa, n.y * sa + n.z * ca); }\n
ink msl at } else {\n
ink msl at p = c + cpos[cidx[vid]] * h;\n
ink msl at n = cnrm[vid / 6];\n
ink msl at }\n
ink msl at float3 eye = float3(cam.a.xyz) / 100.0;\n
ink msl at float yaw = float(cam.a.w) / 1000.0;\n
ink msl at float pitch = float(cam.b.x) / 1000.0;\n
ink msl at float3 fwd = float3(sin(yaw) * cos(pitch), sin(pitch), cos(yaw) * cos(pitch));\n
ink msl at float3 right = normalize(cross(float3(0,1,0), fwd));\n
ink msl at float3 up = cross(fwd, right);\n
ink msl at float3 d = p - eye;\n
ink msl at float3 v = float3(dot(d, right), dot(d, up), dot(d, fwd));\n
ink msl at float f = 1.0 / tan(0.55);\n
ink msl at float aspect = float(cam.b.z) / 1000.0;\n
ink msl at VOut o;\n
ink msl at o.pos = float4(v.x * f / aspect, v.y * f, v.z * (300.0 / 299.9) - 0.1 * 300.0 / 299.9, v.z);\n
ink msl at o.n = n; o.wp = p; o.col = pal[I.s.w & 7]; o.kind = float(kind);\n
ink msl at return o;\n
ink msl at }\n
ink msl at fragment float4 fmain(VOut in [[stage_in]], constant Cam& cam [[buffer(1)]]) {\n
ink msl at float3 n = normalize(in.n);\n
ink msl at float3 sun = normalize(float3(0.45, 0.85, 0.30));\n
ink msl at float3 eye = float3(cam.a.xyz) / 100.0;\n
ink msl at float3 V = normalize(eye - in.wp);\n
ink msl at float3 base = in.col;\n
ink msl at if (in.kind > 1.5 && in.kind < 2.5) {\n
ink msl at float2 g = floor(in.wp.xz / 2.0);\n
ink msl at float ch = fmod(abs(g.x + g.y), 2.0);\n
ink msl at base = mix(float3(0.30,0.33,0.36), float3(0.40,0.43,0.46), ch);\n
ink msl at float2 fr = abs(fract(in.wp.xz / 2.0) - 0.5);\n
ink msl at base *= 0.85 + 0.15 * smoothstep(0.47, 0.5, max(fr.x, fr.y));\n
ink msl at }\n
ink msl at float diff = max(dot(n, sun), 0.0);\n
ink msl at float hemi = 0.5 + 0.5 * n.y;\n
ink msl at float3 col = base * (0.30 * mix(float3(0.35,0.30,0.28), float3(0.55,0.65,0.80), hemi) + 0.95 * diff * float3(1.0,0.95,0.86));\n
ink msl at float3 H = normalize(sun + V);\n
ink msl at float spec = pow(max(dot(n, H), 0.0), 48.0);\n
ink msl at if (in.kind > 0.5 && in.kind != 2.0) { col += 0.6 * spec; }\n
ink msl at if (in.kind > 2.5 && in.kind < 3.5) { col = base * (0.6 + 0.5 * diff) + float3(0.35,0.30,0.05) + 0.8 * spec; }\n
ink msl at float dist = length(eye - in.wp);\n
ink msl at float fog = 1.0 - exp(-dist * 0.018);\n
ink msl at float3 sky = mix(float3(0.78,0.84,0.92), float3(0.42,0.55,0.75), clamp(V.y * -1.5 + 0.3, 0.0, 1.0));\n
ink msl at col = mix(col, float3(0.70,0.78,0.88), fog * 0.85);\n
ink msl at return float4(pow(col, float3(1.0/1.1)), 1.0);\n
ink msl at }\n
push msl at 0
ring msg nsstr.0 *c_NSString.0 *s_stringWithUTF8String.0 msl
aim err.0 0
ring msg lib.0 *dev.0 *s_newLibraryWithSource_options_error.0 *nsstr.0 0 err
unpack t lib 0
if t = 0 shader_error
set at 0
ink text at vmain\0
ring msg nsstr.0 *c_NSString.0 *s_stringWithUTF8String.0 text
ring msg vfn.0 *lib.0 *s_newFunctionWithName.0 *nsstr.0
set at 0
ink text at fmain\0
ring msg nsstr.0 *c_NSString.0 *s_stringWithUTF8String.0 text
ring msg ffn.0 *lib.0 *s_newFunctionWithName.0 *nsstr.0
ring msg pdesc.0 *c_MTLRenderPipelineDescriptor.0 *s_alloc.0
ring msg pdesc.0 *pdesc.0 *s_init.0
ring msg r *pdesc.0 *s_setVertexFunction.0 *vfn.0
ring msg r *pdesc.0 *s_setFragmentFunction.0 *ffn.0
ring msg cas.0 *pdesc.0 *s_colorAttachments.0
ring msg ca0.0 *cas.0 *s_objectAtIndexedSubscript.0 0
ring msg r *ca0.0 *s_setPixelFormat.0 80
ring msg r *pdesc.0 *s_setDepthAttachmentPixelFormat.0 252
ring msg pso.0 *dev.0 *s_newRenderPipelineStateWithDescriptor_error.0 *pdesc.0 err
unpack t pso 0
if t = 0 shader_error
ring msg ddesc.0 *c_MTLDepthStencilDescriptor.0 *s_alloc.0
ring msg ddesc.0 *ddesc.0 *s_init.0
ring msg r *ddesc.0 *s_setDepthCompareFunction.0 1
ring msg r *ddesc.0 *s_setDepthWriteEnabled.0 1
ring msg dss.0 *dev.0 *s_newDepthStencilStateWithDescriptor.0 *ddesc.0
ring arpop r *pool.0
set at 0
pack cubes at 2000
pack cubes at 0
pack cubes at 2000
pack cubes at 2
pack cubes at 2000
pack cubes at 1
pack cubes at 2000
pack cubes at 0
pack cubes at 2000
pack cubes at 60
pack cubes at 4294967256
pack cubes at 0
pack cubes at 2080
pack cubes at 60
pack cubes at 40
pack cubes at 7
pack cubes at 2000
pack cubes at 60
pack cubes at 4040
pack cubes at 0
pack cubes at 2080
pack cubes at 60
pack cubes at 40
pack cubes at 7
pack cubes at 4294967256
pack cubes at 60
pack cubes at 2000
pack cubes at 0
pack cubes at 40
pack cubes at 60
pack cubes at 2000
pack cubes at 7
pack cubes at 4040
pack cubes at 60
pack cubes at 2000
pack cubes at 0
pack cubes at 40
pack cubes at 60
pack cubes at 2000
pack cubes at 7
pack cubes at 700
pack cubes at 175
pack cubes at 800
pack cubes at 0
pack cubes at 96
pack cubes at 175
pack cubes at 166
pack cubes at 1
pack cubes at 1500
pack cubes at 156
pack cubes at 600
pack cubes at 0
pack cubes at 163
pack cubes at 156
pack cubes at 134
pack cubes at 2
pack cubes at 2600
pack cubes at 386
pack cubes at 700
pack cubes at 0
pack cubes at 126
pack cubes at 386
pack cubes at 197
pack cubes at 3
pack cubes at 3300
pack cubes at 316
pack cubes at 1000
pack cubes at 0
pack cubes at 115
pack cubes at 316
pack cubes at 168
pack cubes at 6
pack cubes at 900
pack cubes at 508
pack cubes at 1800
pack cubes at 0
pack cubes at 120
pack cubes at 508
pack cubes at 188
pack cubes at 7
pack cubes at 1800
pack cubes at 496
pack cubes at 1500
pack cubes at 0
pack cubes at 140
pack cubes at 496
pack cubes at 129
pack cubes at 1
pack cubes at 3000
pack cubes at 415
pack cubes at 1800
pack cubes at 0
pack cubes at 93
pack cubes at 415
pack cubes at 165
pack cubes at 2
pack cubes at 600
pack cubes at 369
pack cubes at 2900
pack cubes at 0
pack cubes at 110
pack cubes at 369
pack cubes at 104
pack cubes at 3
pack cubes at 1400
pack cubes at 456
pack cubes at 2500
pack cubes at 0
pack cubes at 118
pack cubes at 456
pack cubes at 189
pack cubes at 6
pack cubes at 2300
pack cubes at 249
pack cubes at 2300
pack cubes at 0
pack cubes at 146
pack cubes at 249
pack cubes at 144
pack cubes at 7
pack cubes at 3200
pack cubes at 590
pack cubes at 2700
pack cubes at 0
pack cubes at 122
pack cubes at 590
pack cubes at 180
pack cubes at 1
pack cubes at 1000
pack cubes at 287
pack cubes at 3400
pack cubes at 0
pack cubes at 120
pack cubes at 287
pack cubes at 140
pack cubes at 2
pack cubes at 2100
pack cubes at 301
pack cubes at 3300
pack cubes at 0
pack cubes at 96
pack cubes at 301
pack cubes at 133
pack cubes at 3
pack cubes at 3000
pack cubes at 369
pack cubes at 3500
pack cubes at 0
pack cubes at 107
pack cubes at 369
pack cubes at 102
pack cubes at 6
set ncubes 19

set px 2000
set pz 2600
set yaw 128
set seed 7
set i 0
vibe gem_init
if i >= 6 gems_set
do place_gem
add i 1
slide gem_init
vibe gems_set
do show_score
-- the game loop: events, physics in centimetres, then one Metal frame
vibe loop
feel ev ex ey
if ev = 9 quit
if ev = 1 keydown
if ev = 4 keyup
if ev != 0 loop
if auto = 0 steer_done
do autopilot
vibe steer_done
do physics
do frame_draw
add frame 1
slide loop
vibe quit
dip 0
vibe keydown
set t 1
slide key_set
vibe keyup
set t 0
vibe key_set
if ex = 0xF700 k_up
if ex = 'w k_up
if ex = 0xF701 k_down
if ex = 's k_down
if ex = 0xF702 k_left
if ex = 'a k_left
if ex = 0xF703 k_right
if ex = 'd k_right
if ex = 'q quit
slide loop
vibe k_up
set kup t
slide loop
vibe k_down
set kdown t
slide loop
vibe k_left
set kleft t
slide loop
vibe k_right
set kright t
slide loop
vibe physics
if kleft = 0 ph_r
sub yaw 3
vibe ph_r
if kright = 0 ph_turned
add yaw 3
vibe ph_turned
and yaw 255
grab fx sint yaw
set t yaw
add t 64
and t 255
grab fz sint t
if kup = 0 ph_back
set t fx
mul t 26
sar t 10
add vx t
set t fz
mul t 26
sar t 10
add vz t
vibe ph_back
if kdown = 0 ph_fric
set t fx
mul t 10
sar t 10
sub vx t
set t fz
mul t 10
sar t 10
sub vz t
vibe ph_fric
set t vx
sar t 3
sub vx t
set t vz
sar t 3
sub vz t
set t vx
sar t 4
add px t
set t vz
sar t 4
add pz t
set t vx
sar t 2
add roll t
set t vz
sar t 2
add roll t
if px > 0x80000000 ph_xlo
if px <= 3940 ph_x2
set px 3940
set vx 0
slide ph_x2
vibe ph_xlo
set px 60
set vx 0
vibe ph_x2
if px >= 60 ph_z
set px 60
set vx 0
vibe ph_z
if pz > 0x80000000 ph_zlo
if pz <= 3940 ph_z2
set pz 3940
set vz 0
slide ph_z2
vibe ph_zlo
set pz 60
set vz 0
vibe ph_z2
if pz >= 60 ph_pillars
set pz 60
set vz 0
vibe ph_pillars
set i 0
vibe ph_pl
if i >= 14 ph_gems
grab ox plx i
grab oz plz i
set dx px
sub dx ox
set adx dx
if dx < 0x80000000 ph_ax
set adx 0
sub adx dx
vibe ph_ax
set dz pz
sub dz oz
set adz dz
if dz < 0x80000000 ph_az
set adz 0
sub adz dz
vibe ph_az
grab t plhx i
add t 60
if adx >= t ph_next
set u t
sub u adx
grab t plhz i
add t 60
if adz >= t ph_next
set v t
sub v adz
if u < v ph_pushx
if dz < 0x80000000 ph_pzp
sub pz v
slide ph_pzd
vibe ph_pzp
add pz v
vibe ph_pzd
set vz 0
slide ph_next
vibe ph_pushx
if dx < 0x80000000 ph_pxp
sub px u
slide ph_pxd
vibe ph_pxp
add px u
vibe ph_pxd
set vx 0
vibe ph_next
add i 1
slide ph_pl
vibe ph_gems
set i 0
vibe ph_g
if i >= 6 ph_end
grab ox gx i
grab oz gz i
set dx px
sub dx ox
set adx dx
if dx < 0x80000000 ph_gx
set adx 0
sub adx dx
vibe ph_gx
set dz pz
sub dz oz
set adz dz
if dz < 0x80000000 ph_gz
set adz 0
sub adz dz
vibe ph_gz
if adx >= 110 ph_gnext
if adz >= 110 ph_gnext
add score 1
do place_gem
do show_score
vibe ph_gnext
add i 1
slide ph_g
vibe ph_end
done
-- a gem lands on a free spot: a small random walk over the arena that avoids every pillar
vibe place_gem
mul seed 1103515245
add seed 12345
set t seed
shr t 16
mod t 3400
add t 300
set ox t
mul seed 1103515245
add seed 12345
set t seed
shr t 16
mod t 3400
add t 300
set oz t
set k 0
vibe pg_check
if k >= 14 pg_ok
grab t plx k
set dx ox
sub dx t
if dx < 0x80000000 pg_ax
set dx 0
sub dx ox
add dx t
vibe pg_ax
grab t plhx k
add t 120
if dx >= t pg_next
grab t plz k
set dz oz
sub dz t
if dz < 0x80000000 pg_az
set dz 0
sub dz oz
add dz t
vibe pg_az
grab t plhz k
add t 120
if dz >= t pg_next
slide place_gem
vibe pg_next
add k 1
slide pg_check
vibe pg_ok
drop gx i ox
drop gz i oz
done
vibe show_score
set at 0
ink title at yap orbit - Metal - gems\s
num title at score
push title at 0
ring msg nsstr.0 *c_NSString.0 *s_stringWithUTF8String.0 title
ring msg r *win.0 *s_setTitle.0 *nsstr.0
done
-- autopilot: turn toward the nearest gem by the sign of a cross product, push forward, back off when stuck
vibe autopilot
set kup 1
set kleft 0
set kright 0
set best 0xFFFFFFFF
set i 0
vibe ap_g
if i >= 6 ap_have
grab ox gx i
grab oz gz i
set dx ox
sub dx px
set adx dx
if dx < 0x80000000 ap_x
set adx 0
sub adx dx
vibe ap_x
set dz oz
sub dz pz
set adz dz
if dz < 0x80000000 ap_z
set adz 0
sub adz dz
vibe ap_z
set t adx
add t adz
if t >= best ap_next
set best t
set bi i
vibe ap_next
add i 1
slide ap_g
vibe ap_have
grab ox gx bi
grab oz gz bi
set dx ox
sub dx px
set dz oz
sub dz pz
grab fx sint yaw
set t yaw
add t 64
and t 255
grab fz sint t
set cross fx
mul cross dz
set t fz
mul t dx
sub cross t
if stuck = 0 ap_steer
sub stuck 1
set kup 0
set kdown 1
set kright 1
done
vibe ap_steer
set kdown 0
add ms 1
if ms < 40 ap_turn
set ms 0
set spd px
sub spd lpx
if spd < 0x80000000 ap_s1
set spd 0
sub spd px
add spd lpx
vibe ap_s1
set t pz
sub t lpz
if t < 0x80000000 ap_s2
set t 0
sub t pz
add t lpz
vibe ap_s2
add spd t
set lpx px
set lpz pz
if spd >= 60 ap_turn
set stuck 30
done
vibe ap_turn
if cross < 0x80000000 ap_left
set kright 1
done
vibe ap_left
set kleft 1
done
-- one frame: camera behind the marble, cubes and spheres as instances, everything else on the GPU
vibe frame_draw
ring arpush pool.0
grab fx sint yaw
set t yaw
add t 64
and t 255
grab fz sint t
set at 0
set t fx
mul t 900
sar t 10
set u px
sub u t
pack cam at u
pack cam at 760
set t fz
mul t 900
sar t 10
set u pz
sub u t
pack cam at u
set t yaw
mul t 6283
shr t 8
pack cam at t
set t 0
sub t 520
pack cam at t
set t frame
mul t 16
pack cam at t
pack cam at 1600
pack cam at roll
set at 0
pack balls at px
pack balls at 60
pack balls at pz
pack balls at 4
pack balls at 60
pack balls at 60
pack balls at 60
pack balls at 1
set i 0
vibe fd_g
if i >= 6 fd_gd
grab t gx i
pack balls at t
pack balls at 110
grab t gz i
pack balls at t
pack balls at 3
pack balls at 40
pack balls at 40
pack balls at 40
pack balls at 3
add i 1
slide fd_g
vibe fd_gd
set nballs 7
ring msg drw.0 *layer.0 *s_nextDrawable.0
unpack t drw 0
if t = 0 fd_skip
ring msg tex.0 *drw.0 *s_texture.0
ring msg rpd.0 *c_MTLRenderPassDescriptor.0 *s_renderPassDescriptor.0
ring msg cas.0 *rpd.0 *s_colorAttachments.0
ring msg ca0.0 *cas.0 *s_objectAtIndexedSubscript.0 0
ring msg r *ca0.0 *s_setTexture.0 *tex.0
ring msg r *ca0.0 *s_setLoadAction.0 2
ring msg r *ca0.0 *s_setStoreAction.0 1
ring msg r *ca0.0 *s_setClearColor.0 ^sky.0 ^sky.8 ^sky.16 ^sky.24
ring msg da.0 *rpd.0 *s_depthAttachment.0
ring msg r *da.0 *s_setTexture.0 *depth.0
ring msg r *da.0 *s_setLoadAction.0 2
ring msg r *da.0 *s_setStoreAction.0 0
ring msg r *da.0 *s_setClearDepth.0 ^oned.0
ring msg cb.0 *queue.0 *s_commandBuffer.0
ring msg enc.0 *cb.0 *s_renderCommandEncoderWithDescriptor.0 *rpd.0
ring msg r *enc.0 *s_setRenderPipelineState.0 *pso.0
ring msg r *enc.0 *s_setDepthStencilState.0 *dss.0
ring msg r *enc.0 *s_setVertexBytes_length_atIndex.0 cam 32 1
ring msg r *enc.0 *s_setFragmentBytes_length_atIndex.0 cam 32 1
set t ncubes
mul t 32
ring msg r *enc.0 *s_setVertexBytes_length_atIndex.0 cubes t 0
ring msg r *enc.0 *s_drawPrimitives_vertexStart_vertexCount_instanceCount.0 3 0 36 ncubes
set t nballs
mul t 32
ring msg r *enc.0 *s_setVertexBytes_length_atIndex.0 balls t 0
ring msg r *enc.0 *s_drawPrimitives_vertexStart_vertexCount_instanceCount.0 3 0 2304 nballs
ring msg r *enc.0 *s_endEncoding.0
ring msg r *cb.0 *s_presentDrawable.0 *drw.0
ring msg r *cb.0 *s_commit.0
vibe fd_skip
ring arpop r *pool.0
done
vibe shader_error
unpack t err 0
if t = 0 se_plain
ring msg nsstr.0 *err.0 *s_localizedDescription.0
ring msg cstr.0 *nsstr.0 *s_UTF8String.0
hook fn lc strlen
ring fn u *cstr.0
hook fn lc write
ring fn r 2 *cstr.0 u
vibe se_plain
yap yap orbit: Metal refused the shader or pipeline
dip 1
