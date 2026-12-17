-- yap call: a video and voice call between two windows, camera and microphone through AVFoundation, frames and sound over a TCP socket
-- ./call host 7790          wait for the other side
-- ./call guest 7790         call the host
-- add a number of seconds as a third argument to hang up by itself
window 800 500 yap call
tape lc 8
tape objc 8
tape avf 8
tape cv 8
tape cm 8
tape cf 8
tape fn 8
tape cpy 8
tape tmp 8
tape selreg 8
tape getcls 8
tape msg 8
tape classof 8
tape impof 8
tape addm 8
tape mainq 8
tape rloop 8
tape rmode 8
tape text 128
tape title 96
tape types 16
tape s_alloc 8
tape s_init 8
tape s_setSessionPreset 8
tape s_defaultDeviceWithMediaType 8
tape s_deviceInputWithDevice_error 8
tape s_addInput 8
tape s_addOutput 8
tape s_setVideoSettings 8
tape s_setAudioSettings 8
tape s_setAlwaysDiscardsLateVideoFrames 8
tape s_setSampleBufferDelegate_queue 8
tape s_startRunning 8
tape s_stopRunning 8
tape s_strongToStrongObjectsMapTable 8
tape s_keyEnumerator 8
tape s_nextObject 8
tape s_objectForKey 8
tape s_removeAllObjects 8
tape s_numberWithUnsignedInt 8
tape s_numberWithDouble 8
tape s_numberWithBool 8
tape s_dictionaryWithObjects_forKeys_count 8
tape s_setObject_forKey 8
tape s_captureOutput_didOutputSampleBuffer_fromConnection 8
tape s_canAddInput 8
tape s_canAddOutput 8
tape s_windows 8
tape s_firstObject 8
tape s_setTitle 8
tape s_stringWithUTF8String 8
tape c_AVCaptureSession 8
tape c_AVCaptureDevice 8
tape c_AVCaptureDeviceInput 8
tape c_AVCaptureVideoDataOutput 8
tape c_AVCaptureAudioDataOutput 8
tape c_NSMapTable 8
tape c_NSNumber 8
tape c_NSDictionary 8
tape c_NSString 8
tape k_video 8
tape k_audio 8
tape k_preset 8
tape k_pixfmt 8
tape k_fmtid 8
tape k_rate 8
tape k_chans 8
tape k_bits 8
tape k_float 8
tape k_big 8
tape k_nonint 8
tape k_w 8
tape k_h 8
tape vkeys 24
tape vvals 24
tape session 8
tape vdev 8
tape adev 8
tape vin 8
tape ain 8
tape vout 8
tape aout 8
tape map 8
tape mapcls 8
tape imp 8
tape nsbgra 8
tape vset 8
tape aset 8
tape keys 64
tape vals 64
tape num 8
tape en 8
tape sb 8
tape ov 8
tape pb 8
tape base 8
tape bb 8
tape nstr 8
tape win 8
tape app 8
tape err 8
tape addr 16
tape one 4
tape big 4
tape cam 409600
tape remote 307200
tape screen 1600000
tape pcm 16384
tape rxa 16384
tape heard 882000
tape chunk 65536
tape rx 720000
tape tx 307216
tape role 16
tape portarg 16
tape secarg 16
tape fname 64
tape hdr 44
stash r
stash at
stash got
stash host
stash port
stash secs
stash lfd
stash fd
stash linked
stash t
stash u
stash v
stash k
stash x
stash y
stash w
stash h
stash bpr
stash n
stash lo
stash hi
stash olo
stash ohi
stash vlo
stash vhi
stash rxn
stash need
stash kind
stash plen
stash frames
stash rframes
stash afr
stash ev
stash ex
stash ey
stash start
stash now
stash src
stash dst
stash px
stash mylevel
stash theirlevel
stash sum
stash sample
stash hn
stash ok
stash sent
stash cbpr
stash bright
stash gain
stash cr
stash cg
stash cbl
stash g2
stash abufs
stash alast
stash seenw
stash seenh
arg role 0 got
arg role 1 got
grab t role 0
if t != 'h guest_role
set host 1
vibe guest_role
arg portarg 2 got
set port 0
set k 0
vibe port_digit
grab t portarg k
if t < '0 port_done
if t > '9 port_done
sub t '0
mul port 10
add port t
add k 1
slide port_digit
vibe port_done
if port != 0 port_ok
set port 7790
vibe port_ok
set cbpr 1280
arg secarg 3 got
set secs 0
set k 0
vibe sec_digit
grab t secarg k
if t < '0 sec_done
if t > '9 sec_done
sub t '0
mul secs 10
add secs t
add k 1
slide sec_digit
vibe sec_done
plug lc /usr/lib/libSystem.B.dylib
plug objc /usr/lib/libobjc.A.dylib
plug avf /System/Library/Frameworks/AVFoundation.framework/AVFoundation
plug cv /System/Library/Frameworks/CoreVideo.framework/CoreVideo
plug cm /System/Library/Frameworks/CoreMedia.framework/CoreMedia
plug cf /System/Library/Frameworks/CoreFoundation.framework/CoreFoundation
hook selreg objc sel_registerName
hook getcls objc objc_getClass
hook msg objc objc_msgSend
hook classof objc object_getClass
hook impof objc class_getMethodImplementation
hook addm objc class_addMethod
hook cpy lc memcpy
hook mainq lc _dispatch_main_q
hook rloop cf CFRunLoopRunInMode
hook tmp cf kCFRunLoopDefaultMode
ring cpy r rmode.0 *tmp.0 8
set at 0
ink text at alloc\0
ring selreg s_alloc.0 text
set at 0
ink text at init\0
ring selreg s_init.0 text
set at 0
ink text at setSessionPreset:\0
ring selreg s_setSessionPreset.0 text
set at 0
ink text at defaultDeviceWithMediaType:\0
ring selreg s_defaultDeviceWithMediaType.0 text
set at 0
ink text at deviceInputWithDevice:error:\0
ring selreg s_deviceInputWithDevice_error.0 text
set at 0
ink text at addInput:\0
ring selreg s_addInput.0 text
set at 0
ink text at addOutput:\0
ring selreg s_addOutput.0 text
set at 0
ink text at setVideoSettings:\0
ring selreg s_setVideoSettings.0 text
set at 0
ink text at setAudioSettings:\0
ring selreg s_setAudioSettings.0 text
set at 0
ink text at setAlwaysDiscardsLateVideoFrames:\0
ring selreg s_setAlwaysDiscardsLateVideoFrames.0 text
set at 0
ink text at setSampleBufferDelegate:queue:\0
ring selreg s_setSampleBufferDelegate_queue.0 text
set at 0
ink text at startRunning\0
ring selreg s_startRunning.0 text
set at 0
ink text at stopRunning\0
ring selreg s_stopRunning.0 text
set at 0
ink text at strongToStrongObjectsMapTable\0
ring selreg s_strongToStrongObjectsMapTable.0 text
set at 0
ink text at keyEnumerator\0
ring selreg s_keyEnumerator.0 text
set at 0
ink text at nextObject\0
ring selreg s_nextObject.0 text
set at 0
ink text at objectForKey:\0
ring selreg s_objectForKey.0 text
set at 0
ink text at removeAllObjects\0
ring selreg s_removeAllObjects.0 text
set at 0
ink text at numberWithUnsignedInt:\0
ring selreg s_numberWithUnsignedInt.0 text
set at 0
ink text at numberWithDouble:\0
ring selreg s_numberWithDouble.0 text
set at 0
ink text at numberWithBool:\0
ring selreg s_numberWithBool.0 text
set at 0
ink text at dictionaryWithObjects:forKeys:count:\0
ring selreg s_dictionaryWithObjects_forKeys_count.0 text
set at 0
ink text at setObject:forKey:\0
ring selreg s_setObject_forKey.0 text
set at 0
ink text at captureOutput:didOutputSampleBuffer:fromConnection:\0
ring selreg s_captureOutput_didOutputSampleBuffer_fromConnection.0 text
set at 0
ink text at canAddInput:\0
ring selreg s_canAddInput.0 text
set at 0
ink text at canAddOutput:\0
ring selreg s_canAddOutput.0 text
set at 0
ink text at windows\0
ring selreg s_windows.0 text
set at 0
ink text at firstObject\0
ring selreg s_firstObject.0 text
set at 0
ink text at setTitle:\0
ring selreg s_setTitle.0 text
set at 0
ink text at stringWithUTF8String:\0
ring selreg s_stringWithUTF8String.0 text
set at 0
ink text at AVCaptureSession\0
ring getcls c_AVCaptureSession.0 text
set at 0
ink text at AVCaptureDevice\0
ring getcls c_AVCaptureDevice.0 text
set at 0
ink text at AVCaptureDeviceInput\0
ring getcls c_AVCaptureDeviceInput.0 text
set at 0
ink text at AVCaptureVideoDataOutput\0
ring getcls c_AVCaptureVideoDataOutput.0 text
set at 0
ink text at AVCaptureAudioDataOutput\0
ring getcls c_AVCaptureAudioDataOutput.0 text
set at 0
ink text at NSMapTable\0
ring getcls c_NSMapTable.0 text
set at 0
ink text at NSNumber\0
ring getcls c_NSNumber.0 text
set at 0
ink text at NSDictionary\0
ring getcls c_NSDictionary.0 text
set at 0
ink text at NSString\0
ring getcls c_NSString.0 text
hook tmp avf AVMediaTypeVideo
ring cpy r k_video.0 *tmp.0 8
hook tmp avf AVMediaTypeAudio
ring cpy r k_audio.0 *tmp.0 8
hook tmp avf AVCaptureSessionPreset320x240
ring cpy r k_preset.0 *tmp.0 8
hook tmp cv kCVPixelBufferPixelFormatTypeKey
ring cpy r k_pixfmt.0 *tmp.0 8
hook tmp avf AVFormatIDKey
ring cpy r k_fmtid.0 *tmp.0 8
hook tmp avf AVSampleRateKey
ring cpy r k_rate.0 *tmp.0 8
hook tmp avf AVNumberOfChannelsKey
ring cpy r k_chans.0 *tmp.0 8
hook tmp avf AVLinearPCMBitDepthKey
ring cpy r k_bits.0 *tmp.0 8
hook tmp avf AVLinearPCMIsFloatKey
ring cpy r k_float.0 *tmp.0 8
hook tmp avf AVLinearPCMIsBigEndianKey
ring cpy r k_big.0 *tmp.0 8
hook tmp avf AVLinearPCMIsNonInterleaved
ring cpy r k_nonint.0 *tmp.0 8
hook tmp cv kCVPixelBufferWidthKey
ring cpy r k_w.0 *tmp.0 8
hook tmp cv kCVPixelBufferHeightKey
ring cpy r k_h.0 *tmp.0 8
-- the camera and the microphone, both handing their sample buffers to one map table on the main queue
ring msg session.0 *c_AVCaptureSession.0 *s_alloc.0
ring msg session.0 *session.0 *s_init.0
ring msg r *session.0 *s_setSessionPreset.0 *k_preset.0
ring msg vdev.0 *c_AVCaptureDevice.0 *s_defaultDeviceWithMediaType.0 *k_video.0
ring msg vin.0 *c_AVCaptureDeviceInput.0 *s_deviceInputWithDevice_error.0 *vdev.0 0
ring msg r *session.0 *s_addInput.0 *vin.0
ring msg adev.0 *c_AVCaptureDevice.0 *s_defaultDeviceWithMediaType.0 *k_audio.0
ring msg ain.0 *c_AVCaptureDeviceInput.0 *s_deviceInputWithDevice_error.0 *adev.0 0
ring msg r *session.0 *s_addInput.0 *ain.0
ring msg map.0 *c_NSMapTable.0 *s_strongToStrongObjectsMapTable.0
ring classof mapcls.0 *map.0
ring impof imp.0 *mapcls.0 *s_setObject_forKey.0
set at 0
ink types at v@:@@@\0
ring addm r *mapcls.0 *s_captureOutput_didOutputSampleBuffer_fromConnection.0 *imp.0 types
ring msg vout.0 *c_AVCaptureVideoDataOutput.0 *s_alloc.0
ring msg vout.0 *vout.0 *s_init.0
ring msg nsbgra.0 *c_NSNumber.0 *s_numberWithUnsignedInt.0 0x42475241
aim vkeys.0 *k_pixfmt.0
aim vkeys.8 *k_w.0
aim vkeys.16 *k_h.0
aim vvals.0 *nsbgra.0
ring msg num.0 *c_NSNumber.0 *s_numberWithUnsignedInt.0 320
aim vvals.8 *num.0
ring msg num.0 *c_NSNumber.0 *s_numberWithUnsignedInt.0 240
aim vvals.16 *num.0
ring msg vset.0 *c_NSDictionary.0 *s_dictionaryWithObjects_forKeys_count.0 vvals vkeys 3
ring msg r *vout.0 *s_setVideoSettings.0 *vset.0
ring msg r *vout.0 *s_setAlwaysDiscardsLateVideoFrames.0 1
ring msg r *vout.0 *s_setSampleBufferDelegate_queue.0 *map.0 *mainq.0
ring msg r *session.0 *s_addOutput.0 *vout.0
ring msg aout.0 *c_AVCaptureAudioDataOutput.0 *s_alloc.0
ring msg aout.0 *aout.0 *s_init.0
set at 0
aim keys.0 *k_fmtid.0
aim keys.8 *k_rate.0
aim keys.16 *k_chans.0
aim keys.24 *k_bits.0
aim keys.32 *k_float.0
aim keys.40 *k_big.0
aim keys.48 *k_nonint.0
ring msg num.0 *c_NSNumber.0 *s_numberWithUnsignedInt.0 0x6C70636D
aim vals.0 *num.0
ring msg num.0 *c_NSNumber.0 *s_numberWithDouble.0 ~22050
aim vals.8 *num.0
ring msg num.0 *c_NSNumber.0 *s_numberWithUnsignedInt.0 1
aim vals.16 *num.0
ring msg num.0 *c_NSNumber.0 *s_numberWithUnsignedInt.0 16
aim vals.24 *num.0
ring msg num.0 *c_NSNumber.0 *s_numberWithBool.0 0
aim vals.32 *num.0
aim vals.40 *num.0
aim vals.48 *num.0
ring msg aset.0 *c_NSDictionary.0 *s_dictionaryWithObjects_forKeys_count.0 vals keys 7
ring msg r *aout.0 *s_setAudioSettings.0 *aset.0
ring msg r *aout.0 *s_setSampleBufferDelegate_queue.0 *map.0 *mainq.0
ring msg r *session.0 *s_addOutput.0 *aout.0
ring msg r *session.0 *s_startRunning.0
-- the line between the two windows: plain TCP on 127.0.0.1
set at 0
push addr at 16
push addr at 2
set t port
shr t 8
push addr at t
set t port
and t 255
push addr at t
push addr at 127
push addr at 0
push addr at 0
push addr at 1
pack addr at 0
pack addr at 0
set at 0
pack one at 1
set at 0
pack big at 4194304
hook fn lc socket
ring fn fd 2 1 0
if host = 0 dial
set lfd fd
hook fn lc setsockopt
ring fn r lfd 0xFFFF 4 one 4
hook fn lc bind
ring fn r lfd addr 16
if r != 0 net_fail
hook fn lc listen
ring fn r lfd 1
hook fn lc fcntl
ring fn r lfd 4 4
set fd 0xFFFFFFFF
slide net_ready
vibe dial
set k 0
vibe dial_try
hook fn lc connect
ring fn r fd addr 16
if r = 0 dial_ok
add k 1
if k > 100 net_fail
nap 50
slide dial_try
vibe dial_ok
do tune_socket
set linked 1
vibe net_ready
if host = 0 no_amp
slide amp_done
vibe no_amp
amp
vibe amp_done
hook fn lc time
ring fn start 0
do show_title
-- the call loop: window events (which also run the capture queue), the map of fresh buffers, the socket, the screen
vibe loop
feel ev ex ey
if ev = 9 hang_up
if ev = 1 key
if ev != 0 loop
ring rloop r *rmode.0 ~0 1
if linked = 1 linked_now
hook fn lc accept
ring fn r lfd 0 0
if r > 0x7FFFFFFF drained
set fd r
hook fn lc fcntl
ring fn r fd 4 0
do tune_socket
set linked 1
do show_title
slide drained
vibe linked_now
do drain
do receive
vibe drained
do draw
paint screen
if secs = 0 loop
hook fn lc time
ring fn now 0
sub now start
if now >= secs hang_up
slide loop
vibe key
if ex = 'q hang_up
slide loop
vibe net_fail
yap yap call: could not reach the other side
dip 1
vibe hang_up
ring msg r *session.0 *s_stopRunning.0
if host = 1 bye
do save_heard
vibe bye
set bright 0
set k 0
vibe br_sum
if k >= 307200 br_done
grab t remote k
add bright t
add k 64
slide br_sum
vibe br_done
div bright 4800
set at 0
ink text at remote brightness\s
num text at bright
ink text at \n
spill text at
set at 0
ink text at yap call: sent\s
num text at frames
ink text at \svideo frames, got\s
num text at rframes
ink text at , heard\s
num text at hn
ink text at \saudio bytes, mic buffers\s
num text at abufs
ink text at \slast\s
num text at alast
ink text at , camera\s
num text at seenw
ink text at x
num text at seenh
ink text at \n
spill text at
dip 0
vibe tune_socket
hook fn lc setsockopt
ring fn r fd 0xFFFF 0x1022 one 4
ring fn r fd 0xFFFF 0x1001 big 4
ring fn r fd 0xFFFF 0x1002 big 4
done
vibe show_title
set at 0
ink title at yap call\s-\s
if host = 0 st_guest
ink title at host
slide st_link
vibe st_guest
ink title at guest
vibe st_link
if linked = 1 st_on
ink title at \s-\swaiting on port\s
num title at port
slide st_set
vibe st_on
ink title at \s-\slive
vibe st_set
push title at 0
ring msg nstr.0 *c_NSString.0 *s_stringWithUTF8String.0 title
hook fn objc objc_getClass
set at 0
ink text at NSApplication\0
ring fn app.0 text
set at 0
ink text at sharedApplication\0
ring selreg tmp.0 text
ring msg app.0 *app.0 *tmp.0
ring msg win.0 *app.0 *s_windows.0
ring msg win.0 *win.0 *s_firstObject.0
ring msg r *win.0 *s_setTitle.0 *nstr.0
done
-- every buffer the map holds: video goes to cam and out on the wire, sound goes to pcm and out on the wire
vibe drain
ring msg en.0 *map.0 *s_keyEnumerator.0
vibe dr_next
ring msg sb.0 *en.0 *s_nextObject.0
unpack lo sb 0
unpack hi sb 4
if lo != 0 dr_have
if hi = 0 dr_end
vibe dr_have
ring msg ov.0 *map.0 *s_objectForKey.0 *sb.0
unpack olo ov 0
unpack ohi ov 4
unpack vlo vout 0
unpack vhi vout 4
if olo != vlo dr_audio
if ohi != vhi dr_audio
do take_video
slide dr_next
vibe dr_audio
do take_audio
slide dr_next
vibe dr_end
ring msg r *map.0 *s_removeAllObjects.0
done
vibe take_video
hook fn cm CMSampleBufferGetImageBuffer
ring fn pb.0 *sb.0
hook fn cv CVPixelBufferLockBaseAddress
ring fn r *pb.0 1
hook fn cv CVPixelBufferGetWidth
ring fn w *pb.0
hook fn cv CVPixelBufferGetHeight
ring fn h *pb.0
hook fn cv CVPixelBufferGetBytesPerRow
ring fn bpr *pb.0
hook fn cv CVPixelBufferGetBaseAddress
ring fn base.0 *pb.0
if w != 320 tv_skip
if h != 240 tv_skip
if bpr > 1600 tv_skip
set n bpr
mul n 240
ring cpy r cam *base.0 n
set cbpr bpr
vibe tv_skip
hook fn cv CVPixelBufferUnlockBaseAddress
ring fn r *pb.0 1
set seenw w
set seenh h
if w != 320 tv_end
if h != 240 tv_end
if bpr > 1600 tv_end
add frames 1
set at 0
pack tx at 1
pack tx at 307200
set y 0
vibe tv_row
if y >= 240 tv_send
set src y
mul src bpr
copy tx at cam src 1280
add y 1
slide tv_row
vibe tv_send
do stamp
hook fn lc send
ring fn r fd tx 307208 0
vibe tv_end
done
vibe take_audio
hook fn cm CMSampleBufferGetDataBuffer
ring fn bb.0 *sb.0
hook fn cm CMBlockBufferGetDataLength
ring fn n *bb.0
add abufs 1
set alast n
if n > 8192 ta_end
if n = 0 ta_end
hook fn cm CMBlockBufferCopyDataBytes
ring fn r *bb.0 0 n pcm
set mylevel 0
set sum 0
set k 0
vibe ta_sum
if k >= n ta_level
unpack sample pcm k
and sample 0xFFFF
if sample < 0x8000 ta_pos
set t 0x10000
sub t sample
set sample t
vibe ta_pos
add sum sample
add k 2
slide ta_sum
vibe ta_level
set t n
shr t 1
div sum t
set mylevel sum
set at 0
pack chunk at 2
pack chunk at n
copy chunk at pcm 0 n
add n 8
hook fn lc send
ring fn r fd chunk n 0
vibe ta_end
done
-- each side marks the frames it sends: a band in its own colour with a block that moves one step per frame
vibe stamp
set u 0x4FD18B
if host = 0 sp_go
set u 0xFF8A3D
vibe sp_go
set k frames
mul k 6
mod k 300
set y 0
vibe sp_row
if y >= 10 sp_end
set dst y
mul dst 1280
add dst 8
set x 0
vibe sp_px
if x >= 320 sp_next
set px u
if x < k sp_put
if x >= 320 sp_put
set t k
add t 20
if x < t sp_white
set px 0x18202A
slide sp_put
vibe sp_white
set px 0xFFFFFF
vibe sp_put
pack tx dst px
add x 1
slide sp_px
vibe sp_next
add y 1
slide sp_row
vibe sp_end
done
-- whatever the wire holds: append to rx, then peel off whole messages
vibe receive
hook fn lc recv
ring fn r fd chunk 65536 0x80
if r > 0x7FFFFFFF rc_parse
if r = 0 rc_parse
set t rxn
add t r
if t > 720000 rc_parse
copy rx rxn chunk 0 r
slide receive
vibe rc_parse
if rxn < 8 rc_end
unpack kind rx 0
unpack plen rx 4
if plen > 400000 rc_reset
set need plen
add need 8
if rxn < need rc_end
if kind = 1 rc_video
if kind = 2 rc_audio
slide rc_shift
vibe rc_video
if plen != 307200 rc_shift
set at 0
copy remote at rx 8 307200
add rframes 1
slide rc_shift
vibe rc_audio
if plen > 16384 rc_shift
set at 0
copy rxa at rx 8 plen
set sum 0
set k 0
vibe rc_sum
if k >= plen rc_lev
unpack sample rxa k
and sample 0xFFFF
if sample < 0x8000 rc_pos
set t 0x10000
sub t sample
set sample t
vibe rc_pos
add sum sample
add k 2
slide rc_sum
vibe rc_lev
set t plen
shr t 1
if t = 0 rc_shift
div sum t
set theirlevel sum
if host = 1 rc_shift
bump rxa plen
set t hn
add t plen
if t > 881956 rc_shift
copy heard hn rxa 0 plen
vibe rc_shift
set t rxn
sub t need
set at 0
copy rx at rx need t
set rxn t
slide rc_parse
vibe rc_reset
set rxn 0
vibe rc_end
done
-- the screen: the other side big, me small in the corner, two sound meters
vibe draw
set lo 0
set k 0
vibe dw_mean
if k >= 307200 dw_gain
grab t remote k
add lo t
add k 64
slide dw_mean
vibe dw_gain
div lo 4800
do pick_gain
set g2 gain
set y 0
vibe dw_row
if y >= 480 dw_side
set gain g2
if y >= 20 dw_keep
set gain 16
vibe dw_keep
set src y
shr src 1
mul src 1280
set dst y
mul dst 3200
set x 0
vibe dw_px
if x >= 640 dw_next
unpack px remote src
and cbl px 255
mul cbl gain
shr cbl 4
if cbl <= 255 dw_c1
set cbl 255
vibe dw_c1
set cg px
shr cg 8
and cg 255
mul cg gain
shr cg 4
if cg <= 255 dw_c2
set cg 255
vibe dw_c2
set cr px
shr cr 16
and cr 255
mul cr gain
shr cr 4
if cr <= 255 dw_c3
set cr 255
vibe dw_c3
set px cbl
shl px 16
shl cg 8
or px cg
or px cr
or px 0xFF000000
pack screen dst px
pack screen dst px
add src 4
add x 2
slide dw_px
vibe dw_next
add y 1
slide dw_row
vibe dw_side
set y 480
vibe dw_band
if y >= 500 dw_cam
set dst y
mul dst 3200
set x 0
vibe dw_bandpx
if x >= 800 dw_bandnext
pack screen dst 0x101418
add x 1
slide dw_bandpx
vibe dw_bandnext
add y 1
slide dw_band
vibe dw_cam
set y 0
vibe dw_side_row
if y >= 480 dw_meters
set dst y
mul dst 3200
add dst 2560
set x 0
vibe dw_side_px
if x >= 160 dw_side_next
pack screen dst 0x101418
add x 1
slide dw_side_px
vibe dw_side_next
add y 1
slide dw_side_row
vibe dw_meters
set lo 0
set k 0
vibe dm_mean
if k >= 307200 dm_gain
grab t cam k
add lo t
add k 64
slide dm_mean
vibe dm_gain
div lo 4800
do pick_gain
set y 0
vibe dw_me_row
if y >= 120 dw_bars
set src y
mul src 2
mul src cbpr
set dst y
add dst 16
mul dst 3200
add dst 2560
set x 0
vibe dw_me_px
if x >= 160 dw_me_next
unpack px cam src
and cbl px 255
mul cbl gain
shr cbl 4
if cbl <= 255 dm_c1
set cbl 255
vibe dm_c1
set cg px
shr cg 8
and cg 255
mul cg gain
shr cg 4
if cg <= 255 dm_c2
set cg 255
vibe dm_c2
set cr px
shr cr 16
and cr 255
mul cr gain
shr cr 4
if cr <= 255 dm_c3
set cr 255
vibe dm_c3
set px cbl
shl px 16
shl cg 8
or px cg
or px cr
or px 0xFF000000
pack screen dst px
add src 8
add x 1
slide dw_me_px
vibe dw_me_next
add y 1
slide dw_me_row
vibe dw_bars
set v mylevel
shl v 1
if v <= 300 dw_v1
set v 300
vibe dw_v1
set u 0xFF8BD14F
do bar_left
set v theirlevel
shl v 1
if v <= 300 dw_v2
set v 300
vibe dw_v2
set u 0xFF3D8AFF
do bar_right
done
-- low light: scale the picture so its average lands near 90, at most 32 times brighter
vibe pick_gain
set gain 16
if lo = 0 pg_max
set gain 1440
div gain lo
if gain >= 16 pg_hi
set gain 16
vibe pg_hi
if gain <= 512 pg_end
vibe pg_max
set gain 512
vibe pg_end
done
vibe bar_left
set k 0
set x 664
slide bar_go
vibe bar_right
set k 0
set x 724
vibe bar_go
set y 460
vibe bar_row
if k >= 300 bar_end
set dst y
mul dst 3200
set t x
mul t 4
add dst t
set w 0
vibe bar_px
if w >= 48 bar_rowdone
set px 0x22282E
if k >= v bar_put
set px u
vibe bar_put
pack screen dst px
add w 1
slide bar_px
vibe bar_rowdone
sub y 1
add k 1
slide bar_row
vibe bar_end
done
vibe save_heard
set at 0
ink hdr at RIFF
set t hn
add t 36
pack hdr at t
ink hdr at WAVEfmt\s
pack hdr at 16
pack hdr at 0x00010001
pack hdr at 22050
pack hdr at 44100
pack hdr at 0x00100002
ink hdr at data
pack hdr at hn
set at 0
ink fname at call-heard.wav\0
ring cpy r tx hdr 44
set at 44
copy tx at heard 0 0
set t hn
if t > 307172 sh_cut
slide sh_go
vibe sh_cut
set t 307172
vibe sh_go
set at 44
copy tx at heard 0 t
add t 44
dump tx t fname ok
done
