-- Shared Windows GPU helpers: OS plugs, WIC texture decode with mip chains, the scene, timing and BMP output
tape k32 8
tape ole 8
tape fmove 8
tape fevent 8
tape fwait 8
tape fqpc 8
tape fqpf 8
tape fcoinit 8
tape fcocreate 8
tape wic 8
tape wdec 8
tape wframe 8
tape wconv 8
tape wscale 8
tape wname 512
tape fname 256
tape ids 256
tape out 8192
tape what 64
tape mip0 16777216
tape mipr 5586944
tape wbmp 8
tape meshdata 2500000
tape hw 8
tape qpc0 8
tape qpc1 8
tape qpf 8
tape img 8294454
tape event 8
row om 16
row ob 16
row ox 16
row oy 16
row oz 16
row ow 16
row osx 16
row osy 16
row osz 16
row oa 16
row orr 16
stash r
stash at
stash wa
stash hs
stash hv
stash hat
stash hlo
stash hhi
stash hadd
stash wi
stash wj
stash wc
stash objects
stash width
stash height
stash ticks
stash freq
stash micros
stash ok
stash got
-- plug into kernel32 and ole32
vibe win_plugs
plug k32 kernel32.dll
hook fmove k32 RtlMoveMemory
hook fevent k32 CreateEventA
hook fwait k32 WaitForSingleObject
hook fqpc k32 QueryPerformanceCounter
hook fqpf k32 QueryPerformanceFrequency
plug ole ole32.dll
hook fcoinit ole CoInitializeEx
hook fcocreate ole CoCreateInstance
do ids_fill
do scene_fill
ring fevent event 0 0 0 0
ring fcoinit r 0 0
set wa 0
ink what wa imaging factory
ring fcocreate r ids.176 0 1 ids.192 wic
do check
done
-- stop with the step name and the HRESULT when a call fails
vibe check
if r = 0 ck_ok
set at 0
ink out at yap gpu:\s
copy out at what 0 wa
ink out at \sfailed\s0x
do hex
ink out at \n
spill out at
dip 1
vibe ck_ok
done
vibe say
set at 0
ink out at \s\sok\s
copy out at what 0 wa
ink out at \n
spill out at
done
vibe hex
set hs 28
vibe hx_loop
set hv r
shr hv hs
and hv 15
add hv 48
if hv <= 57 hx_put
add hv 39
vibe hx_put
push out at hv
if hs = 0 hx_end
sub hs 4
slide hx_loop
vibe hx_end
done
-- add hadd to the 64-bit value in hw
vibe hw_add
unpack hlo hw 0
unpack hhi hw 4
add hlo hadd
if hlo >= hadd hw_store
add hhi 1
vibe hw_store
set hat 0
pack hw hat hlo
pack hw hat hhi
done
-- fname (ASCII, NUL-ended) to wname (UTF-16)
vibe widen
set wi 0
set wj 0
vibe wd_loop
grab wc fname wi
drop wname wj wc
add wj 1
drop wname wj 0
add wj 1
add wi 1
if wc != 0 wd_loop
done
-- decode fname with WIC into a cached RGBA bitmap, then 6 high-quality cubic levels from 2048 down to 64
vibe texload
do widen
set wc wi
sub wc 1
set wa 0
copy what wa fname 0 wc
poke wic 3 r wname 0 0x80000000 0 wdec
do check
poke wdec 13 r 0 wframe
do check
poke wic 10 r wconv
do check
poke wconv 8 r *wframe ids.208 0 0 0 0
do check
poke wic 18 r *wconv 2 wbmp
do check
poke wic 11 r wscale
poke wscale 8 r *wbmp 2048 2048 4
poke wscale 7 r 0 8192 16777216 mip0
do check
poke wscale 2 r
poke wic 11 r wscale
poke wscale 8 r *wbmp 1024 1024 4
poke wscale 7 r 0 4096 4194304 mipr.0
do check
poke wscale 2 r
poke wic 11 r wscale
poke wscale 8 r *wbmp 512 512 4
poke wscale 7 r 0 2048 1048576 mipr.4194304
do check
poke wscale 2 r
poke wic 11 r wscale
poke wscale 8 r *wbmp 256 256 4
poke wscale 7 r 0 1024 262144 mipr.5242880
do check
poke wscale 2 r
poke wic 11 r wscale
poke wscale 8 r *wbmp 128 128 4
poke wscale 7 r 0 512 65536 mipr.5505024
do check
poke wscale 2 r
poke wic 11 r wscale
poke wscale 8 r *wbmp 64 64 4
poke wscale 7 r 0 256 16384 mipr.5570560
do check
poke wscale 2 r
poke wbmp 2 r
poke wconv 2 r
poke wframe 2 r
poke wdec 2 r
done
-- wall-clock timing with the performance counter
vibe clock_start
ring fqpf r qpf
ring fqpc r qpc0
done
vibe clock_stop
ring fqpc r qpc1
unpack ticks qpc1 0
unpack hlo qpc0 0
sub ticks hlo
unpack freq qpf 0
div freq 1000000
set micros ticks
div micros freq
done
-- 32-bit top-down BMP header in img, pixels follow at byte 54
vibe bmp_header
set at 0
push img at 66
push img at 77
set hv width
mul hv height
mul hv 4
add hv 54
pack img at hv
pack img at 0
pack img at 54
pack img at 40
pack img at width
set hv 0
sub hv height
pack img at hv
pack img at 0x00200001
pack img at 0
pack img at 0
pack img at 2835
pack img at 2835
pack img at 0
pack img at 0
done
vibe ids_fill
set at 0
pack ids at 0xC1B6694F
pack ids at 0x44A9FF09
pack ids at 0x90773CB0
pack ids at 0x171D0A0A
pack ids at 0x29038F61
pack ids at 0x46263839
pack ids at 0x6808FD91
pack ids at 0x51A0179
pack ids at 0x189819F1
pack ids at 0x4B571DB6
pack ids at 0x211854BE
pack ids at 0xF7859B33
pack ids at 0xEC870A6
pack ids at 0x4C225D7E
pack ids at 0xAA5BFC8C
pack ids at 0xED1676E0
pack ids at 0x6102DEE4
pack ids at 0x4B09AF59
pack ids at 0x4DB499B9
pack ids at 0x249BF073
pack ids at 0x5B160D0F
pack ids at 0x4185AC1B
pack ids at 0xAEB3A88B
pack ids at 0x55A4A542
pack ids at 0xA753DCF
pack ids at 0x4B91C4D8
pack ids at 0x5ABEF6AD
pack ids at 0x765AD960
pack ids at 0xC54A6B66
pack ids at 0x4EE872DF
pack ids at 0x46A9E58B
pack ids at 0x149242A1
pack ids at 0x765A30F3
pack ids at 0x4C6FF624
pack ids at 0xE9AC28A8
pack ids at 0x45246248
pack ids at 0x696442BE
pack ids at 0x4059A72E
pack ids at 0x5C5B79BC
pack ids at 0xAD0F0498
pack ids at 0x8EFB471D
pack ids at 0x4F49616C
pack ids at 0x7B12F790
pack ids at 0x51FA63B7
pack ids at 0xCACAF262
pack ids at 0x46159370
pack ids at 0x559F3BA1
pack ids at 0xA4CDA39
pack ids at 0xEC5EC8A9
pack ids at 0x4314C395
pack ids at 0xD754779C
pack ids at 0x70FF35A9
pack ids at 0xF5C7AD2D
pack ids at 0x43DD6A8D
pack ids at 0x99A2A8A7
pack ids at 0xE91A2635
done
vibe scene_fill
drop om 0 0
drop ob 0 1
drop ox 0 1800
drop oy 0 0xFFFFFED4
drop oz 0 7000
drop ow 0 900
drop osx 0 2800
drop osy 0 1900
drop osz 0 2500
drop oa 0 640
drop orr 0 780
drop om 1 0
drop ob 1 1
drop ox 1 0xFFFFF380
drop oy 1 0xFFFFFF06
drop oz 1 9500
drop ow 1 2600
drop osx 1 3600
drop osy 1 2300
drop osz 1 3200
drop oa 1 640
drop orr 1 780
drop om 2 0
drop ob 2 1
drop ox 2 0xFFFFDCD8
drop oy 2 0xFFFFFDA8
drop oz 2 16000
drop ow 2 4100
drop osx 2 6500
drop osy 2 4200
drop osz 2 5800
drop oa 2 600
drop orr 2 800
drop om 3 0
drop ob 3 1
drop ox 3 7500
drop oy 3 0xFFFFFE0C
drop oz 3 15000
drop ow 3 300
drop osx 3 5200
drop osy 3 3300
drop osz 3 4600
drop oa 3 600
drop orr 3 800
drop om 4 0
drop ob 4 1
drop ox 4 4200
drop oy 4 0xFFFFFF6A
drop oz 4 9500
drop ow 4 5100
drop osx 4 1100
drop osy 4 700
drop osz 4 900
drop oa 4 640
drop orr 4 780
drop om 5 0
drop ob 5 1
drop ox 5 0xFFFFFB50
drop oy 5 0xFFFFFF9C
drop oz 5 5200
drop ow 5 1500
drop osx 5 900
drop osy 5 550
drop osz 5 800
drop oa 5 640
drop orr 5 780
drop om 6 0
drop ob 6 1
drop ox 6 16000
drop oy 6 0xFFFFFC7C
drop oz 6 30000
drop ow 6 1800
drop osx 6 9000
drop osy 6 6000
drop osz 6 8000
drop oa 6 600
drop orr 6 800
drop om 7 0
drop ob 7 1
drop ox 7 0xFFFFB1E0
drop oy 7 0xFFFFFB50
drop oz 7 36000
drop ow 7 700
drop osx 7 12000
drop osy 7 7500
drop osz 7 10000
drop oa 7 600
drop orr 7 800
drop om 8 0
drop ob 8 1
drop ox 8 2500
drop oy 8 0xFFFFFA24
drop oz 8 48000
drop ow 8 2200
drop osx 8 16000
drop osy 8 9000
drop osz 8 13000
drop oa 8 600
drop orr 8 800
drop om 9 1
drop ob 9 2
drop ox 9 0xFFFFF5D8
drop oy 9 0xFFFFFFB0
drop oz 9 6200
drop ow 9 300
drop osx 9 1300
drop osy 9 800
drop osz 9 1300
drop oa 9 900
drop orr 9 900
drop om 10 0
drop ob 10 1
drop ox 10 11000
drop oy 10 0xFFFFFED4
drop oz 10 21000
drop ow 10 3500
drop osx 10 3000
drop osy 10 2000
drop osz 10 2700
drop oa 10 620
drop orr 10 780
drop om 11 0
drop ob 11 1
drop ox 11 0xFFFFE890
drop oy 11 0xFFFFFF38
drop oz 11 24000
drop ow 11 5600
drop osx 11 2400
drop osy 11 1500
drop osz 11 2100
drop oa 11 620
drop orr 11 780
set objects 12
done
