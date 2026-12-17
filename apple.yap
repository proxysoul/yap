stash sceneOn
stash scJumpA
stash scJumpB
stash scR
stash scOffset
stash scLength
stash scTmp
stash scSave
stash scIndex
vibe sc_commands
if winf = 0 needwindow
set nr 11
set nv wbase
do e_num
push code pc 0x8B0B0393
if hk = 59 sc_scene
if hk = 60 sc_node
if hk = 61 sc_position
if hk = 62 sc_rotation
if hk = 63 sc_scale
if hk = 64 sc_orient
if hk = 65 sc_hidden
if hk = 66 sc_clone
if hk = 67 sc_batch
if hk = 68 sc_lens
if hk = 69 sc_begin
if hk = 70 sc_present
if hk = 71 sc_clock
if hk = 72 sc_caption
if hk = 73 sc_sound
if hk = 74 sc_play
if hk = 75 sc_sense
if hk = 76 sc_capture
if hk = 77 sc_panel
if hk = 78 sc_label
if hk = 79 sc_project
if hk = 80 sc_attach
if hk = 81 sc_exchange
if hk = 82 sc_detach
if hk = 83 sc_renderfps
if hk = 84 sc_build
if hk = 85 sc_cursor
if hk = 86 sc_samples
if hk = 87 sc_world
if hk = 88 sc_subtitle
if hk = 89 sc_counter
if hk = 90 sc_frame
if hk = 91 sc_delta
if hk = 92 sc_matrix
if hk = 93 sc_attitude
if hk = 94 sc_morph
slide unknownword
vibe sc_class
set ar 0
do e_adr
push code pc 0xF9400270
push code pc 0xD63F0200
push code pc 0xAA0003F4
done
vibe sc_selector
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
done
vibe sc_send
push code pc 0xAA1403E0
vibe sc_call
push code pc 0xF9400A70
push code pc 0xD63F0200
done
vibe sc_string
set fa lp
ink lit lp NSString\0
do sc_class
set fa lp
ink lit lp stringWithUTF8String:\0
do sc_selector
grab t tokS ti
grab u tokL ti
set fa lp
copy lit lp src t u
push lit lp 0
set ar 2
do e_adr
do sc_send
push code pc 0xAA0003F5
done
vibe sc_tape
do gettape
set fa lp
ink lit lp NSString\0
do sc_class
set fa lp
ink lit lp stringWithUTF8String:\0
do sc_selector
set eb tat
do e_base
push code pc 0xAA0B03E2
set nr 9
set nv tn
sub nv 1
do e_num
push code pc 0x3829485F
do sc_send
push code pc 0xAA0003F5
done
vibe sc_arg
do getarg
set lr 9
do e_load
done
vibe sc_id
set ti 1
vibe sc_index
do sc_arg
push code pc 0x7104013F
set bc 2
do e_btrap
push code pc 0x11008129
done
vibe sc_get
do sc_id
push code pc 0xF8695A74
done
vibe sc_vec
push code pc 0x52807D09
push code pc 0x1E620127
set scR 0
vibe sc_axis
do sc_arg
set ins 0x1E620120
or ins scR
push code pc ins
set ins scR
shl ins 5
or ins scR
or ins 0x1E671800
push code pc ins
add ti 1
add scR 1
if ti < ntok sc_axis
done
vibe sc_scene
if ntok != 2 wrongparts
push code pc 0xF9403269
push code pc 0xF100013F
set bc 0
do e_btrap
push code pc 0xF9400E70
push code pc 0xD63F0200
push code pc 0xF9005E60
set ti 1
do sc_string
set fa lp
ink lit lp NSURL\0
do sc_class
set fa lp
ink lit lp fileURLWithPath:\0
do sc_selector
push code pc 0xAA1503E2
do sc_send
push code pc 0xAA0003F5
set fa lp
ink lit lp SCNScene\0
do sc_class
set fa lp
ink lit lp sceneWithURL:options:error:\0
do sc_selector
push code pc 0xAA1503E2
push code pc 0xD2800003
push code pc 0xD2800004
do sc_send
push code pc 0xF100001F
set bc 0
do e_btrap
push code pc 0xF9005260
push code pc 0xAA0003F4
set fa lp
ink lit lp rootNode\0
do sc_selector
do sc_send
push code pc 0xF9005660
set fa lp
ink lit lp SCNView\0
do sc_class
set fa lp
ink lit lp alloc\0
do sc_selector
do sc_send
push code pc 0xAA0003F4
set fa lp
ink lit lp initWithFrame:options:\0
do sc_selector
push code pc 0x52800009
push code pc 0x1E620120
push code pc 0x1E620121
set nv winw
set nr 9
do e_num
push code pc 0x1E620122
set nv winh
set nr 9
do e_num
push code pc 0x1E620123
push code pc 0xD2800002
do sc_send
push code pc 0xF9005A60
push code pc 0xAA0003F4
set fa lp
ink lit lp setScene:\0
do sc_selector
push code pc 0xF9405262
do sc_send
set fa lp
ink lit lp setAntialiasingMode:\0
do sc_selector
push code pc 0xD2800042
do sc_send
set fa lp
ink lit lp setPreferredFramesPerSecond:\0
do sc_selector
push code pc 0xD2800F02
do sc_send
set fa lp
ink lit lp setRendersContinuously:\0
do sc_selector
push code pc 0xD2800022
do sc_send
set fa lp
ink lit lp setPlaying:\0
do sc_selector
push code pc 0xD2800022
do sc_send
do sc_delegate
push code pc 0xF9403274
set fa lp
ink lit lp setContentView:\0
do sc_selector
push code pc 0xF9405A62
do sc_send
set fa lp
ink lit lp setAcceptsMouseMovedEvents:\0
do sc_selector
push code pc 0xD2800022
do sc_send
set fa lp
ink lit lp makeFirstResponder:\0
do sc_selector
push code pc 0xF9405A62
do sc_send
slide e_next
vibe sc_node
if ntok = 4 sc_child
if ntok != 3 wrongparts
set ti 2
do sc_string
set fa lp
ink lit lp childNodeWithName:recursively:\0
do sc_selector
push code pc 0xF9405660
push code pc 0xAA1503E2
push code pc 0xD2800023
do sc_call
vibe sc_store_node
push code pc 0xAA0003F4
do sc_id
push code pc 0xF8295A74
slide e_next
vibe sc_child
set ti 2
do sc_index
push code pc 0xF8695A74
set fa lp
ink lit lp childNodes\0
do sc_selector
do sc_send
push code pc 0xAA0003F4
set fa lp
ink lit lp count\0
do sc_selector
do sc_send
set ti 3
do sc_arg
push code pc 0xEB00013F
set bc 2
do e_btrap
push code pc 0xAA0903F5
set fa lp
ink lit lp objectAtIndex:\0
do sc_selector
push code pc 0xAA1503E2
do sc_send
slide sc_store_node
vibe sc_position
set fa lp
ink lit lp setPosition:\0
do sc_selector
slide sc_three
vibe sc_scale
set fa lp
ink lit lp setScale:\0
do sc_selector
slide sc_three
vibe sc_rotation
set fa lp
ink lit lp setEulerAngles:\0
do sc_selector
vibe sc_three
if ntok != 5 wrongparts
slide sc_vector
vibe sc_orient
if ntok != 6 wrongparts
set fa lp
ink lit lp setOrientation:\0
do sc_selector
vibe sc_vector
do sc_get
set ti 2
do sc_vec
do sc_send
slide e_next
vibe sc_hidden
if ntok != 3 wrongparts
do sc_get
set fa lp
ink lit lp setHidden:\0
do sc_selector
set ti 2
do sc_arg
push code pc 0x2A0903E2
do sc_send
slide e_next
vibe sc_clone
if ntok != 2 wrongparts
do sc_get
set fa lp
ink lit lp clone\0
do sc_selector
do sc_send
push code pc 0xF9047E60
push code pc 0xAA0003F5
set fa lp
ink lit lp addChildNode:\0
do sc_selector
push code pc 0xF9406260
push code pc 0xAA1503E2
do sc_call
set fa lp
ink lit lp setHidden:\0
do sc_selector
push code pc 0xAA1503E0
push code pc 0xD2800002
do sc_call
slide e_next
vibe sc_batch
if ntok != 1 wrongparts
push code pc 0xF9406269
set scJumpA pc
push code pc 0xB4000009
set fa lp
ink lit lp flattenedClone\0
do sc_selector
push code pc 0xF9406260
do sc_call
push code pc 0xAA0003F5
set fa lp
ink lit lp addChildNode:\0
do sc_selector
push code pc 0xF9405660
push code pc 0xAA1503E2
do sc_call
do sc_patchA
set fa lp
ink lit lp SCNNode\0
do sc_class
set fa lp
ink lit lp node\0
do sc_selector
do sc_send
push code pc 0xF9006260
slide e_next
vibe sc_lens
if ntok != 3 wrongparts
do sc_get
set fa lp
ink lit lp setPointOfView:\0
do sc_selector
push code pc 0xF9405A60
push code pc 0xAA1403E2
do sc_call
set fa lp
ink lit lp camera\0
do sc_selector
do sc_send
push code pc 0xAA0003F4
set fa lp
ink lit lp setFieldOfView:\0
do sc_selector
set ti 2
do sc_vec
do sc_send
slide e_next
vibe sc_begin
if ntok != 1 wrongparts
set fa lp
ink lit lp SCNTransaction\0
do sc_class
set fa lp
ink lit lp begin\0
do sc_selector
do sc_send
set fa lp
ink lit lp setAnimationDuration:\0
do sc_selector
push code pc 0x9E6703E0
do sc_send
slide e_next
vibe sc_present
if ntok != 1 wrongparts
set fa lp
ink lit lp SCNTransaction\0
do sc_class
set fa lp
ink lit lp commit\0
do sc_selector
do sc_send
set fa lp
ink lit lp flush\0
do sc_selector
do sc_send
push code pc 0xF9405E60
push code pc 0xF9401270
push code pc 0xD63F0200
push code pc 0xF9400E70
push code pc 0xD63F0200
push code pc 0xF9005E60
slide e_next
vibe sc_clock
if ntok != 2 wrongparts
set fa lp
ink lit lp NSProcessInfo\0
do sc_class
set fa lp
ink lit lp processInfo\0
do sc_selector
do sc_send
push code pc 0xAA0003F4
set fa lp
ink lit lp systemUptime\0
do sc_selector
do sc_send
push code pc 0x52807D09
push code pc 0x1E620127
push code pc 0x1E670800
push code pc 0x9E790009
set ti 1
do getslot
set po sa
set pr 9
do e_str
slide e_next
vibe sc_caption
if ntok != 2 wrongparts
set ti 1
do sc_tape
set fa lp
ink lit lp setTitle:\0
do sc_selector
push code pc 0xF9403260
push code pc 0xAA1503E2
do sc_call
slide e_next
vibe sc_sound
if ntok != 3 wrongparts
set ti 2
do sc_string
set fa lp
ink lit lp NSSound\0
do sc_class
set fa lp
ink lit lp alloc\0
do sc_selector
do sc_send
push code pc 0xAA0003F4
set fa lp
ink lit lp initWithContentsOfFile:byReference:\0
do sc_selector
push code pc 0xAA1503E2
push code pc 0xD2800003
do sc_send
push code pc 0xAA0003F4
do sc_audio_slot
push code pc 0xF8295A74
slide e_next
vibe sc_play
if ntok != 3 wrongparts
do sc_audio_slot
push code pc 0xF8695A74
set fa lp
ink lit lp stop\0
do sc_selector
do sc_send
set fa lp
ink lit lp setLoops:\0
do sc_selector
set ti 2
do sc_arg
push code pc 0x2A0903E2
do sc_send
set fa lp
ink lit lp play\0
do sc_selector
do sc_send
slide e_next
vibe sc_audio_slot
set ti 1
do sc_arg
push code pc 0x7100413F
set bc 2
do e_btrap
push code pc 0x11048129
done
vibe sc_sense
if ntok != 5 wrongparts
set fa lp
ink lit lp NSEvent\0
do sc_class
set fa lp
ink lit lp modifierFlags\0
do sc_selector
do sc_send
push code pc 0x2A0003F6
set fa lp
ink lit lp pressedMouseButtons\0
do sc_selector
do sc_send
push code pc 0x2A0003F7
set fa lp
ink lit lp isActive\0
do sc_selector
push code pc 0xF9402E60
do sc_call
push code pc 0x12000000
push code pc 0x2A007AD6
push code pc 0x295A6678
push code pc 0x291A7E7F
set ti 1
do getslot
set pr 24
set po sa
do e_str
set ti 2
do getslot
set pr 25
set po sa
do e_str
set ti 3
do getslot
set pr 22
set po sa
do e_str
set ti 4
do getslot
set pr 23
set po sa
do e_str
slide e_next
vibe sc_deltas
push code pc 0x510016A9
push code pc 0x7100093F
set scOffset pc
push code pc 0x54000008
set fa lp
ink lit lp deltaX\0
do sc_selector
do sc_send
push code pc 0x52800209
push code pc 0x1E620127
push code pc 0x1E670800
push code pc 0x1E780009
push code pc 0xB940D26A
push code pc 0x0B09014A
push code pc 0xB900D26A
set fa lp
ink lit lp deltaY\0
do sc_selector
do sc_send
push code pc 0x52800209
push code pc 0x1E620127
push code pc 0x1E670800
push code pc 0x1E780009
push code pc 0xB940D66A
push code pc 0x0B09014A
push code pc 0xB900D66A
set ins pc
sub ins scOffset
shl ins 5
or ins 0x54000008
drop code scOffset ins
done
vibe sc_capture
if ntok != 2 wrongparts
set ti 1
do sc_tape
set fa lp
ink lit lp snapshot\0
do sc_selector
push code pc 0xF9405A60
do sc_call
push code pc 0xAA0003F4
set fa lp
ink lit lp TIFFRepresentation\0
do sc_selector
do sc_send
push code pc 0xAA0003F4
set fa lp
ink lit lp writeToFile:atomically:\0
do sc_selector
push code pc 0xAA1503E2
push code pc 0xD2800023
do sc_send
slide e_next
vibe sc_panel
if ntok != 6 wrongparts
do sc_text_slot
push code pc 0x2A0903F6
set fa lp
ink lit lp NSTextField\0
do sc_class
set fa lp
ink lit lp alloc\0
do sc_selector
do sc_send
push code pc 0xAA0003F4
set fa lp
ink lit lp initWithFrame:\0
do sc_selector
set ti 2
do sc_vec
do sc_send
push code pc 0xAA0003F4
push code pc 0xF8365A74
set fa lp
ink lit lp setBezeled:\0
do sc_selector
push code pc 0xD2800002
do sc_send
set fa lp
ink lit lp setEditable:\0
do sc_selector
push code pc 0xD2800002
do sc_send
set fa lp
ink lit lp setSelectable:\0
do sc_selector
push code pc 0xD2800002
do sc_send
set fa lp
ink lit lp setDrawsBackground:\0
do sc_selector
push code pc 0xD2800022
do sc_send
push code pc 0xAA1403F8
set fa lp
ink lit lp NSColor\0
do sc_class
set fa lp
ink lit lp whiteColor\0
do sc_selector
do sc_send
push code pc 0xAA0003F5
set fa lp
ink lit lp setTextColor:\0
do sc_selector
push code pc 0xAA1803E0
push code pc 0xAA1503E2
do sc_call
set fa lp
ink lit lp blackColor\0
do sc_selector
do sc_send
push code pc 0xAA0003F4
set fa lp
ink lit lp colorWithAlphaComponent:\0
do sc_selector
push code pc 0x1E6C1000
do sc_send
push code pc 0xAA0003F5
set fa lp
ink lit lp setBackgroundColor:\0
do sc_selector
push code pc 0xAA1803E0
push code pc 0xAA1503E2
do sc_call
set fa lp
ink lit lp addSubview:\0
do sc_selector
push code pc 0xF9405A60
push code pc 0xAA1803E2
do sc_call
slide e_next
vibe sc_text_slot
set ti 1
do sc_arg
push code pc 0x7100813F
set bc 2
do e_btrap
push code pc 0x1104C129
done
vibe sc_label
if ntok != 3 wrongparts
set ti 2
do sc_tape
do sc_text_slot
push code pc 0xF8695A74
set fa lp
ink lit lp setStringValue:\0
do sc_selector
push code pc 0xAA1503E2
do sc_send
slide e_next
vibe sc_project
if ntok != 4 wrongparts
do sc_get
set fa lp
ink lit lp worldPosition\0
do sc_selector
do sc_send
push code pc 0xD10083FF
push code pc 0x6D0007E0
push code pc 0xFD000BE2
set fa lp
ink lit lp projectPoint:\0
do sc_selector
push code pc 0x6D4007E0
push code pc 0xFD400BE2
push code pc 0x910083FF
push code pc 0xF9405A60
do sc_call
push code pc 0x1E780018
push code pc 0x1E780039
set ti 2
do getslot
set pr 24
set po sa
do e_str
set ti 3
do getslot
set pr 25
set po sa
do e_str
slide e_next
vibe sc_renderfps
if ntok != 2 wrongparts
set fa lp
ink lit lp setShowsStatistics:\0
do sc_selector
push code pc 0xF9405A60
set ti 1
do sc_arg
push code pc 0x2A0903E2
do sc_call
slide e_next
vibe sc_samples
if ntok != 2 wrongparts
set fa lp
ink lit lp setAntialiasingMode:\0
do sc_selector
push code pc 0xF9405A60
set ti 1
do sc_arg
push code pc 0x71000D3F
set bc 8
do e_btrap
push code pc 0x2A0903E2
do sc_call
slide e_next
vibe sc_cursor
if ntok != 2 wrongparts
set ti 1
do sc_arg
push code pc 0x12000135
push code pc 0xB940F26A
push code pc 0x6B0A02BF
set scJumpA pc
push code pc 0x54000000
push code pc 0xB900F275
push code pc 0x520002A0
push code pc 0xF9407670
push code pc 0xD63F0200
set fa lp
ink lit lp NSCursor\0
do sc_class
set fa lp
ink lit lp hide\0
do sc_selector
push code pc 0x34000055
push code pc 0xAA0103F6
set fa lp
ink lit lp unhide\0
do sc_selector
push code pc 0x710002BF
push code pc 0x9A8112C1
do sc_send
do sc_patchA
slide e_next
vibe sc_morph
if ntok != 4 wrongparts
do sc_get
set fa lp
ink lit lp morpher\0
do sc_selector
do sc_send
push code pc 0xAA0003F4
set fa lp
ink lit lp targets\0
do sc_selector
do sc_send
push code pc 0xAA0003F5
set fa lp
ink lit lp count\0
do sc_selector
push code pc 0xAA1503E0
do sc_call
set ti 2
do sc_arg
push code pc 0xEB00013F
set bc 2
do e_btrap
push code pc 0xAA0903F5
set fa lp
ink lit lp setWeight:forTargetAtIndex:\0
do sc_selector
set ti 3
do sc_vec
push code pc 0xAA1503E2
do sc_send
slide e_next
vibe sc_attitude
if ntok != 6 wrongparts
do sc_get
set fa lp
ink lit lp orientation\0
do sc_selector
do sc_send
push code pc 0x52807D09
push code pc 0x1E620127
push code pc 0x1E670863
push code pc 0x1E78007B
set ti 5
do getslot
set po sa
set pr 27
do e_str
slide sc_xyz
vibe sc_world
if ntok != 5 wrongparts
do sc_get
set fa lp
ink lit lp worldPosition\0
do sc_selector
do sc_send
push code pc 0x52807D09
push code pc 0x1E620127
vibe sc_xyz
push code pc 0x1E670800
push code pc 0x1E780018
set ti 2
do getslot
set po sa
set pr 24
do e_str
push code pc 0x1E670821
push code pc 0x1E780039
set ti 3
do getslot
set po sa
set pr 25
do e_str
push code pc 0x1E670842
push code pc 0x1E78005A
set ti 4
do getslot
set po sa
set pr 26
do e_str
slide e_next
vibe sc_patchA
set scOffset scJumpA
do sc_patch
done
vibe sc_patchB
set scOffset scJumpB
do sc_patch
done
vibe sc_patch
set ins pc
sub ins scOffset
shl ins 5
grab scTmp code scOffset
or ins scTmp
drop code scOffset ins
done
vibe sc_result
set po sa
set pr 0
do e_str
slide e_next
vibe sc_build
if ntok != 4 wrongparts
set ti 3
do getslot
set fa lp
ink lit lp NSTask\0
do sc_class
set fa lp
ink lit lp new\0
do sc_selector
do sc_send
push code pc 0xAA0003F7
set fa lp
ink lit lp NSString\0
do sc_class
set fa lp
ink lit lp stringWithUTF8String:\0
do sc_selector
set fa lp
ink lit lp ./yap\0
set ar 2
do e_adr
do sc_send
push code pc 0xAA0003F5
set fa lp
ink lit lp setLaunchPath:\0
do sc_selector
push code pc 0xAA1703E0
push code pc 0xAA1503E2
do sc_call
set ti 1
do sc_string
set fa lp
ink lit lp NSArray\0
do sc_class
set fa lp
ink lit lp arrayWithObject:\0
do sc_selector
push code pc 0xAA1503E2
do sc_send
push code pc 0xAA0003F6
set ti 2
do sc_string
set fa lp
ink lit lp arrayByAddingObject:\0
do sc_selector
push code pc 0xAA1603E0
push code pc 0xAA1503E2
do sc_call
push code pc 0xAA0003F6
set fa lp
ink lit lp setArguments:\0
do sc_selector
push code pc 0xAA1703E0
push code pc 0xAA1603E2
do sc_call
set fa lp
ink lit lp launchAndReturnError:\0
do sc_selector
push code pc 0xAA1703E0
push code pc 0xD2800002
do sc_call
set scJumpA pc
push code pc 0x34000000
set fa lp
ink lit lp waitUntilExit\0
do sc_selector
push code pc 0xAA1703E0
do sc_call
set fa lp
ink lit lp terminationStatus\0
do sc_selector
push code pc 0xAA1703E0
do sc_call
push code pc 0x7100001F
push code pc 0x1A9F17E0
do sc_patchA
push code pc 0x2A0003F8
set fa lp
ink lit lp release\0
do sc_selector
push code pc 0xAA1703E0
do sc_call
push code pc 0x2A1803E0
slide sc_result
vibe sc_task
set ti 1
do sc_arg
push code pc 0x7100053F
set bc 8
do e_btrap
push code pc 0x912A0278
push code pc 0x8B091718
done
vibe sc_attach
if ntok != 4 wrongparts
do sc_task
set ti 3
do getslot
push code pc 0xF9400309
push code pc 0xF100013F
set bc 1
do e_btrap
set ti 2
do sc_tape
set fa lp
ink lit lp NSTask\0
do sc_class
set fa lp
ink lit lp new\0
do sc_selector
do sc_send
push code pc 0xAA0003F7
set fa lp
ink lit lp setLaunchPath:\0
do sc_selector
push code pc 0xAA1703E0
push code pc 0xAA1503E2
do sc_call
set fa lp
ink lit lp NSPipe\0
do sc_class
set fa lp
ink lit lp pipe\0
do sc_selector
do sc_send
push code pc 0xAA0003F5
set fa lp
ink lit lp pipe\0
do sc_selector
do sc_send
push code pc 0xAA0003F6
set fa lp
ink lit lp setStandardInput:\0
do sc_selector
push code pc 0xAA1703E0
push code pc 0xAA1503E2
do sc_call
set fa lp
ink lit lp setStandardOutput:\0
do sc_selector
push code pc 0xAA1703E0
push code pc 0xAA1603E2
do sc_call
set fa lp
ink lit lp fileHandleForWriting\0
do sc_selector
push code pc 0xAA1503E0
do sc_call
push code pc 0xAA0003F4
set fa lp
ink lit lp retain\0
do sc_selector
do sc_send
push code pc 0xF9000700
set fa lp
ink lit lp fileDescriptor\0
do sc_selector
do sc_send
push code pc 0xB9001B00
set fa lp
ink lit lp fileHandleForReading\0
do sc_selector
push code pc 0xAA1603E0
do sc_call
push code pc 0xAA0003F4
set fa lp
ink lit lp retain\0
do sc_selector
do sc_send
push code pc 0xF9000B00
set fa lp
ink lit lp fileDescriptor\0
do sc_selector
do sc_send
push code pc 0xB9001F00
push code pc 0xF9000317
set fa lp
ink lit lp launchAndReturnError:\0
do sc_selector
push code pc 0xAA1703E0
push code pc 0xD2800002
do sc_call
push code pc 0x12000000
slide sc_result
vibe sc_detach
if ntok != 2 wrongparts
do sc_task
set fa lp
ink lit lp isRunning\0
do sc_selector
push code pc 0xF9400300
do sc_call
set scJumpA pc
push code pc 0x34000000
set fa lp
ink lit lp terminate\0
do sc_selector
push code pc 0xF9400300
do sc_call
do sc_patchA
set fa lp
ink lit lp release\0
do sc_selector
push code pc 0xF9400700
do sc_call
push code pc 0xF900071F
set fa lp
ink lit lp release\0
do sc_selector
push code pc 0xF9400B00
do sc_call
push code pc 0xF9000B1F
set fa lp
ink lit lp release\0
do sc_selector
push code pc 0xF9400300
do sc_call
push code pc 0xF900031F
slide e_next
vibe sc_exchange
if ntok != 7 wrongparts
do sc_task
set ti 2
do gettape
set ti 3
do sc_arg
set bdr 9
set bdl tn
set bdc 8
do e_bound
push code pc 0x2A0903F5
set eb tat
do e_base
push code pc 0xAA0B03F6
set ti 4
do gettape
set ti 5
do sc_arg
set bdr 9
set bdl tn
set bdc 8
do e_bound
push code pc 0x2A0903F9
set eb tat
do e_base
push code pc 0xAA0B03FA
set ti 6
do getslot
set fa lp
ink lit lp isRunning\0
do sc_selector
push code pc 0xF9400300
do sc_call
set scJumpA pc
push code pc 0x34000000
push code pc 0xB9401B00
push code pc 0xAA1603E1
push code pc 0x2A1503E2
set sn 4
do e_sys
push code pc 0x7A553000
set scJumpB pc
push code pc 0x54000001
push code pc 0xD10043FF
push code pc 0xB9401F09
push code pc 0xB90003E9
push code pc 0x5280002A
push code pc 0xB90007EA
push code pc 0x910003E0
push code pc 0x52800021
push code pc 0x52802582
set sn 230
do e_sys
push code pc 0x910043FF
push code pc 0x7A413800
push code pc 0x54000141
push code pc 0xB9401F00
push code pc 0xAA1A03E1
push code pc 0x2A1903E2
set sn 3
do e_sys
push code pc 0x7A593000
push code pc 0x1A9F17E0
push code pc 0x14000003
push code pc 0xD503201F
do sc_patchB
push code pc 0x52800000
do sc_patchA
slide sc_result
vibe sc_matrix
if ntok != 4 wrongparts
set fa lp
ink lit lp setTransform:\0
do sc_selector
do sc_get
set ti 2
do gettape
if tn < 64 idxpast
set ti 3
do sc_arg
set bdr 9
sub bdl tn 64
set bdc 8
do e_bound
set eb tat
do e_base
push code pc 0x8b294169
push code pc 0xd10203ff
push code pc 0xfd400120
push code pc 0x0e617800
push code pc 0x3d8003e0
push code pc 0xfd400520
push code pc 0x0e617800
push code pc 0x3d8007e0
push code pc 0xfd400920
push code pc 0x0e617800
push code pc 0x3d800be0
push code pc 0xfd400d20
push code pc 0x0e617800
push code pc 0x3d800fe0
push code pc 0xfd401120
push code pc 0x0e617800
push code pc 0x3d8013e0
push code pc 0xfd401520
push code pc 0x0e617800
push code pc 0x3d8017e0
push code pc 0xfd401920
push code pc 0x0e617800
push code pc 0x3d801be0
push code pc 0xfd401d20
push code pc 0x0e617800
push code pc 0x3d801fe0
push code pc 0x910003e2
do sc_send
push code pc 0x910203ff
slide e_next
vibe sc_delta
if ntok != 6 wrongparts
set fa lp
ink lit lp localRotateBy:\0
do sc_selector
slide sc_vector
vibe sc_subtitle
if ntok != 4 wrongparts
do sc_text_slot
push code pc 0xF8695A74
set fa lp
ink lit lp setFrameOrigin:\0
do sc_selector
set ti 2
do sc_vec
do sc_send
slide e_next
vibe sc_counter
if ntok != 2 wrongparts
set ti 1
do getslot
push code pc 0xB940F660
slide sc_result
vibe sc_frame
if ntok != 2 wrongparts
set fa lp
ink lit lp layer\0
do sc_selector
push code pc 0xF9405A60
do sc_call
push code pc 0xAA0003F4
set fa lp
ink lit lp setContentsScale:\0
do sc_selector
set ti 1
do sc_vec
do sc_send
slide e_next
vibe sc_delegate
set fa lp
ink lit lp NSObject\0
do sc_class
push code pc 0xAA1403E0
set fa lp
ink lit lp YapRenderMeter\0
set ar 1
do e_adr
push code pc 0xD2800002
push code pc 0xF9407E70
push code pc 0xD63F0200
push code pc 0xAA0003F6
set scJumpA pc
push code pc 0xB4000016
set fa lp
ink lit lp renderer:didRenderScene:atTime:\0
do sc_selector
push code pc 0xAA1603E0
set fa lp
ink lit lp v@:@@d\0
set ar 3
do e_adr
push code pc 0x10000042
set scJumpB pc
push code pc 0xB400001F
set fk 3
set fa 0
set fb 0
do e_fix
push code pc 0x90000009
set nr 10
set nv wbase
do e_num
push code pc 0x8B0A0129
push code pc 0xB940F52B
push code pc 0x1100056B
push code pc 0xB900F52B
push code pc 0xD65F03C0
do sc_patchB
push code pc 0xF9456270
push code pc 0xD63F0200
push code pc 0xAA1603E0
push code pc 0xF9456670
push code pc 0xD63F0200
set fa lp
ink lit lp new\0
do sc_selector
push code pc 0xAA1603E0
do sc_call
push code pc 0xAA0003F5
set fa lp
ink lit lp setDelegate:\0
do sc_selector
push code pc 0xF9405A60
push code pc 0xAA1503E2
do sc_call
do sc_patchA
done
