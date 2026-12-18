-- yap: turns a .yap file into a signed Mac ARM64 program, word by word
use apple.yap
use debug.yap
tape src 16777216
tape out 16777216
tape lit 262144
tape inpath 1024
tape outpath 1024
tape kw 1024
tape xc 1048576
tape tgt 64
tape lflag 16
tape helpt 16384
tape optw 16
tape bloc 256
tape bdef 512
tape bsite 512
tape msg 8192
tape importPath 1024
tape importData 1048576
row fileLine 256
row fileStart 256
row fileLen 256
row lineCode 262146
tape query 1024
tape listing 1049600
stash queryMode
stash meterBase
stash meterCount
stash meterBytes
stash meterHash
stash farText
stash ruCores
stash xdst
stash shareStart
stash shareEnd
stash rulesQuery
stash hS
stash hL
stash hv
stash htab
stash hz
stash nh
stash hj
stash hsc
stash meterValue
stash meterRows
stash queryLen
stash fileCount
stash fileId
stash rootDir
stash importLen
stash prevSize
stash linesTotal
stash rlcont
stash lineLocal
stash tokenIx
stash matchAt
stash matchLen
stash matchPos
stash matchChar
stash matchOk
stash matchFrom
stash partOn
stash resultN
stash resultAt
stash localStart
stash codeSize
stash labelS
stash labelL
stash writeSlot
stash watchSlot
stash watchLine
stash watchHere
stash diffIndex
stash diffSize
stash diffOther
stash diffWord
stash diffShift
stash diffAt
stash querySkip
stash queryCount
row code 2097152
row tokS 17
row tokL 17
row symS 65536
row symL 65536
row symK 65536
row symA 65536
row symN 65536
row labS 131072
row labH 131072
row labHA 131072
row symH 131072
row labL 131072
row labP 131072
row fixP 262144
row fixK 262144
row fixA 262144
row fixB 262144
row fixN 262144
row condc 6
row cmovs 6
row K 64
row W 64
row H 8
row iatoff 32
stash got
stash size
stash ok
stash at
stash kwn
stash p
stash ls
stash le
stash lineno
stash hs
stash hl
stash hk
stash fixed
stash ntok
stash rs
stash re
stash q
stash e
stash c
stash n
stash t
stash u
stash i
stash x
stash y
stash d
stash fs
stash fl
stash fi
stash fx
stash fc
stash fu
stash fj
stash ft
stash ti
stash ak
stash av
stash ik
stash iv
stash gS
stash gL
stash gc
stash gu
stash ds
stash dl
stash dv
stash dok
stash dc
stash dj
stash nmS
stash nmL
stash si
stash sc
stash sk
stash sj
stash st
stash sa
stash bk
stash bat
stash bn
stash tk
stash tat
stash tn
stash dst
stash atv
stash li
stash lbS
stash lbL
stash slots
stash rmode
stash ck1s
stash ck1b
stash ck2s
stash ck2b
stash cknext
stash lastbase
stash lastidx
row entrySlot 131072
row entryLimit 131072
stash fallSlot
stash fallLimit
stash edgeSlot
stash edgeLimit
stash pkpc
stash pki
stash pkiv
stash pkj
stash pkjv
stash pkd
stash rn
stash mak
stash mav
stash msk
stash msv
stash rx
stash ri
stash rv
stash rd
stash rb
stash ra
stash jk
stash jv
row mrop 53
stash rpend
stash vquiet
stash nunk
stash unkk
stash unki
row unkS 32
row unkL 32
row unkK 32
row unkN 32
stash nsq
stash sqnext
stash sqk
stash sqr
stash sqa
stash sqd
stash sqs
stash sqo
stash sqx
stash sqy
stash sqt
stash sqi
stash sqop
stash sqb
stash sqe
stash nreg
stash rk
stash rr
row pool 21
row regslot 21
row partBase 131072
row isPart 131072
stash wgb
stash wgl
stash wgr
stash poolmax
row slotreg 4096
row sweight 4096
row labLine 131072
row ldep 262148
row labJumps 131072
row flowSeen 131072
row flowS1 131072
row flowB1 131072
row flowS2 131072
row flowB2 131072
row flowIdx 131072
stash nlAll
stash prevhk
stash curkeep
stash w10k
stash w10ok
stash efs
stash efb
stash fl1s
stash fl1b
stash fl2s
stash fl2b
stash flidx
stash g1s
stash g1b
stash g2s
stash g2b
stash wgt
stash wgd
stash wgw
stash wgk
stash wgn
stash wgc
stash ns
stash nl
stash nf
stash pc
stash lp
stash rawf
stash dataend
stash datasize
stash codelen
stash textsize
stash siglen
stash op
stash trappos
stash ins
stash nr
stash nv
stash xr
stash xv
stash lr
stash pr
stash po
stash sn
stash fk
stash fa
stash fb
stash bc
stash eb
stash bdr
stash bdl
stash bdc
stash ar
stash lt0
stash lc
stash lj
stash tl
stash ma
stash mS
stash mL
stash tg
stash fp
stash bv
stash pg
stash blk
stash ha
stash hb
stash hc
stash hd
stash he
stash hf
stash hg
stash hh
stash s0
stash s1
stash ch
stash mj
stash t1
stash t2
stash w
stash audiof
stash elf
stash wwin
stash wend
stash wlit
stash wlen
stash wpix
stash wneg
stash wbuf
stash xo
stash xl
stash xcc
stash fxS
stash fxL
stash fxo
stash fxd
stash fxf
stash fxj
stash fxc
stash fxk
stash fxa
stash fxb
stash fxn
stash fxt
stash fxN
stash fxp
stash fxz
stash fxw
stash fxls
stash fxll
stash plugpos
stash fxs
stash listMode
stash progEnd
stash lunit
stash lnext
stash lstart
stash lxfd
stash wxh
stash vtotal
stash vnext
stash vstep
stash vpct
stash vi
stash vc
stash tgc
stash rti
stash roleW
stash roleR
stash roleK
stash breads
stash bwrites
stash bcalls
stash bbranch
stash bdefs
stash bsites
stash bmore
stash bdp
stash bsp
stash blp
stash optOk
stash oi2
stash oa2
stash rawls
stash rawle
stash cend
stash lq
stash lsS
stash lsL
stash lsK
stash tgd
stash tge
stash thl
stash thi
stash thj
stash thf
stash thq
stash xk
stash datavsize
stash textrva
stash textvsize
stash textraw
stash xn
stash total
stash target
stash winf
stash wbase
stash scJump1
stash scJump2
stash winw
stash winh
stash pbytes
stash fe1
stash fe2
stash fe3
stash anyimp
stash audio
stash bindpad
stash edge
stash uv
stash ub
stash lxarm
stash nstub
stash lai
stash lax
stash lat
stash lay
stash laz
stash lan
stash lak
stash lam
stash lap
stash lad
stash laorig
stash lal
stash fsz
row stubN 16
row stubP 16
stash symOnly
stash ffif
stash fbase
stash mfo
stash mni
stash mnf
stash mvar
stash mns
stash mstk
stash mki
stash mreg
stash mtc
arg inpath 1 got
if got = 0 teach_help
do teach_gate
grab c inpath 0
if c != '- flag_ok
grab c inpath 1
if c = '- flag_first
if c != 'h flag_ok
grab c inpath 2
if c = 0 teach_help
vibe flag_ok
arg outpath 2 got
if got = 0 usage
set oa2 0
ink optw oa2 --rules\0
do opt_cmp
set rulesQuery optOk
if rulesQuery = 1 rq_noopt
do option_0
vibe rq_noopt
do stdin_path
slurp src inpath size
if size = 0xFFFFFFFF cantread
set at 0
ink kw at stash row tape yap dip vibe slide set add sub mul div mod and or xor shl shr ror swap grab drop push pack if ink num spill peep nap raw seed roll do done arg slurp dump copy amp bump window paint feel = != < >= > <= sar abs sdiv pick team meet root unpack meter scene node position rotation scale orient hidden clone batch lens begin present clock caption sound play sense capture panel label project attach exchange detach renderfps build cursor samples world subtitle counter frame delta matrix attitude morph plug hook ring poke aim yell squad bond unbond fence parent
set kwn at
if queryMode >= 11 lex_mode
do load_project
do rules
do sugar
set farText 0
if size <= 393216 near_text
set farText 1
vibe near_text
set at 0
push condc at 0
push condc at 1
push condc at 3
push condc at 2
push condc at 8
push condc at 9
drop K 0 0x428A2F98
drop K 1 0x71374491
drop K 2 0xB5C0FBCF
drop K 3 0xE9B5DBA5
drop K 4 0x3956C25B
drop K 5 0x59F111F1
drop K 6 0x923F82A4
drop K 7 0xAB1C5ED5
drop K 8 0xD807AA98
drop K 9 0x12835B01
drop K 10 0x243185BE
drop K 11 0x550C7DC3
drop K 12 0x72BE5D74
drop K 13 0x80DEB1FE
drop K 14 0x9BDC06A7
drop K 15 0xC19BF174
drop K 16 0xE49B69C1
drop K 17 0xEFBE4786
drop K 18 0xFC19DC6
drop K 19 0x240CA1CC
drop K 20 0x2DE92C6F
drop K 21 0x4A7484AA
drop K 22 0x5CB0A9DC
drop K 23 0x76F988DA
drop K 24 0x983E5152
drop K 25 0xA831C66D
drop K 26 0xB00327C8
drop K 27 0xBF597FC7
drop K 28 0xC6E00BF3
drop K 29 0xD5A79147
drop K 30 0x6CA6351
drop K 31 0x14292967
drop K 32 0x27B70A85
drop K 33 0x2E1B2138
drop K 34 0x4D2C6DFC
drop K 35 0x53380D13
drop K 36 0x650A7354
drop K 37 0x766A0ABB
drop K 38 0x81C2C92E
drop K 39 0x92722C85
drop K 40 0xA2BFE8A1
drop K 41 0xA81A664B
drop K 42 0xC24B8B70
drop K 43 0xC76C51A3
drop K 44 0xD192E819
drop K 45 0xD6990624
drop K 46 0xF40E3585
drop K 47 0x106AA070
drop K 48 0x19A4C116
drop K 49 0x1E376C08
drop K 50 0x2748774C
drop K 51 0x34B0BCB5
drop K 52 0x391C0CB3
drop K 53 0x4ED8AA4A
drop K 54 0x5B9CCA4F
drop K 55 0x682E6FF3
drop K 56 0x748F82EE
drop K 57 0x78A5636F
drop K 58 0x84C87814
drop K 59 0x8CC70208
drop K 60 0x90BEFFFA
drop K 61 0xA4506CEB
drop K 62 0xBEF9A3F7
drop K 63 0xC67178F2
-- pass 1: names, sizes and the memory map
set slots 688
set rawf 0
set audiof 0
set ns 0
set nsq 0
set p 0
set lineno 0
vibe d_next
if p >= size d_end
do readline
if ls = le d_next
do headword
if hk >= 59 d_scene
if hk = 58 d_meter
if hk = 30 d_raw
if hk = 39 d_amp
if hk = 41 d_window
if hk > 2 d_next
do split
if hk = 0 d_slot
if ntok != 3 shape
grab ds tokS 2
grab dl tokL 2
do decnum
if dok = 0 badsize
if dv = 0 badsize
if dv > 16777216 badsize
set n dv
set ti 1
do checkname
set x 0
slide d_add
vibe d_slot
if ntok != 2 shape
set ti 1
do checkname
set n 1
set x slots
vibe d_add
set ti 1
do lookname
if si != 0xFFFFFFFF dupname
if hk != 0 d_store
if slots >= 16380 toomany
add slots 4
vibe d_store
grab t tokS 1
drop symS ns t
grab t tokL 1
drop symL ns t
grab hS tokS 1
grab hL tokL 1
set hv ns
add hv 1
set htab 0
do hput
drop symK ns hk
drop symA ns x
drop symN ns n
add ns 1
slide d_next
vibe d_scene
if hk = 102 d_bond
if hk = 103 d_unbond
if hk = 101 d_squad
if hk = 95 d_ffi
if hk = 96 d_ffi
if hk > 94 d_next
set sceneOn 1
slide d_next
vibe d_squad
do split
if ntok != 2 squadform
if nsq >= 16 toomanysq
add nsq 1
set ti 1
do checkname
set n 4
set x 0
slide d_add
vibe d_ffi
set ffif 1
slide d_next
vibe d_meter
set meterBase 1
slide d_next
vibe d_raw
set rawf 1
slide d_next
vibe d_amp
set audiof 1
slide d_next
vibe d_window
do split
if ntok != 3 badwindow
grab ds tokS 1
grab dl tokL 1
do decnum
if dok = 0 badwindow
if dv = 0 badwindow
if dv > 4096 badwindow
set winw dv
grab ds tokS 2
grab dl tokL 2
do decnum
if dok = 0 badwindow
if dv = 0 badwindow
if dv > 4096 badwindow
set winh dv
set winf 1
slide d_next
vibe d_bond
set t 0
slide d_mark
vibe d_unbond
set t 1
vibe d_mark
drop symS ns 0
drop symL ns 0
drop symK ns 9
drop symA ns 0
drop symN ns t
add ns 1
slide d_next
vibe d_end
set shareStart 0
set shareEnd 0
set at slots
add at 15
and at 0xFFFFFFF0
set i 0
set sqnext 16
vibe a_next
if i >= ns a_end
grab t symK i
if t = 0 a_skip
if t = 9 a_bond
drop symA i at
grab n symN i
if t = 2 a_bytes
if t != 101 a_words
drop symN i sqnext
add sqnext 1
set n 4
vibe a_words
mul n 4
vibe a_bytes
add at n
add at 15
and at 0xFFFFFFF0
if at > 0x40000000 toobig
vibe a_skip
add i 1
slide a_next
vibe a_bond
add at 16383
and at 0xFFFFC000
grab n symN i
if n = 1 a_unb
set shareStart at
slide a_skip
vibe a_unb
set shareEnd at
slide a_skip
vibe a_end
set audio 0
if audiof = 0 a_noaudio
add at 15
and at 0xFFFFFFF0
set audio at
add at 80
vibe a_noaudio
set wbase 0
if winf = 0 a_nowin
add at 15
and at 0xFFFFFFF0
set wbase at
add at 160
if sceneOn = 0 a_nowin
if audiof = 1 wrongparts
add at 3936
vibe a_nowin
if ffif = 0 a_noffi
add at 15
and at 0xFFFFFFF0
set fbase at
add at 16
vibe a_noffi
if meterBase = 0 plain_layout
set meterBase at
add at 16384
if at > 0x40000000 toobig
set meterHash 2166136261
set i 0
vibe meter_fingerprint
if i >= size plain_layout
grab c src i
xor meterHash c
mul meterHash 16777619
add i 1
slide meter_fingerprint
vibe plain_layout
set anyimp audiof
or anyimp winf
or anyimp ffif
set dataend at
set datasize at
add datasize 0x3FFF
and datasize 0xFFFFC000
if queryMode = 5 trace_diff
if debugBuild = 1 mac_main
if queryMode = 6 watch_build
if queryMode != 0 mac_main
arg tgt 3 got
if got = 0 mac_main
grab c tgt 0
arg lflag 4 listMode
if c = 'm mac_main
drop iatoff 0 340
drop iatoff 1 348
drop iatoff 2 356
drop iatoff 3 364
drop iatoff 4 372
drop iatoff 5 380
drop iatoff 6 388
drop iatoff 7 396
drop iatoff 8 404
drop iatoff 9 420
drop iatoff 10 428
drop iatoff 11 436
drop iatoff 12 444
drop iatoff 13 452
drop iatoff 14 460
drop iatoff 15 468
drop iatoff 16 476
drop iatoff 17 484
drop iatoff 18 492
drop iatoff 19 500
drop iatoff 20 516
drop iatoff 21 532
drop iatoff 22 540
drop iatoff 23 548
drop iatoff 24 556
drop iatoff 25 564
drop iatoff 26 1200
drop iatoff 27 1208
if c = 'w win_main
if c != 'l usage
if got = 11 target_larm
if got != 5 usage
set elf 1
slide win_main
vibe target_larm
if anyimp != 0 la_noimports
set lxarm 1
slide mac_main
vibe option_0
do opt_extra
if queryMode >= 9 option_end
if symOnly = 1 option_end
if got != 5 option_1
grab c outpath 0
if c != '- option_1
grab c outpath 1
if c != '- option_1
grab c outpath 2
if c != 'm option_1
grab c outpath 3
if c != 'a option_1
grab c outpath 4
if c != 'p option_1
set queryMode 1
slide option_end
vibe option_1
if got != 6 option_2
grab c outpath 0
if c != '- option_2
grab c outpath 1
if c != '- option_2
grab c outpath 2
if c != 'f option_2
grab c outpath 3
if c != 'i option_2
grab c outpath 4
if c != 'n option_2
grab c outpath 5
if c != 'd option_2
set queryMode 2
slide option_end
vibe option_2
if got != 6 option_3
grab c outpath 0
if c != '- option_3
grab c outpath 1
if c != '- option_3
grab c outpath 2
if c != 'u option_3
grab c outpath 3
if c != 's option_3
grab c outpath 4
if c != 'e option_3
grab c outpath 5
if c != 's option_3
set queryMode 3
slide option_end
vibe option_3
if got != 6 option_4
grab c outpath 0
if c != '- option_4
grab c outpath 1
if c != '- option_4
grab c outpath 2
if c != 'p option_4
grab c outpath 3
if c != 'a option_4
grab c outpath 4
if c != 'r option_4
grab c outpath 5
if c != 't option_4
set queryMode 4
slide option_end
vibe option_4
if got != 6 option_5
grab c outpath 0
if c != '- option_5
grab c outpath 1
if c != '- option_5
grab c outpath 2
if c != 'd option_5
grab c outpath 3
if c != 'i option_5
grab c outpath 4
if c != 'f option_5
grab c outpath 5
if c != 'f option_5
set queryMode 5
slide option_end
vibe option_5
if got != 7 option_6
grab c outpath 0
if c != '- option_6
grab c outpath 1
if c != '- option_6
grab c outpath 2
if c != 'w option_6
grab c outpath 3
if c != 'a option_6
grab c outpath 4
if c != 't option_6
grab c outpath 5
if c != 'c option_6
grab c outpath 6
if c != 'h option_6
set queryMode 6
slide option_end
vibe option_6
if got != 5 option_7
grab c outpath 0
if c != '- option_7
grab c outpath 1
if c != '- option_7
grab c outpath 2
if c != 'h option_7
grab c outpath 3
if c != 'o option_7
grab c outpath 4
if c != 't option_7
set queryMode 7
slide option_end
vibe option_7
if got != 9 option_7b
grab c outpath 2
if c != 'l option_7b
grab c outpath 3
if c != 'o option_7b
grab c outpath 4
if c != 'w option_7b
grab c outpath 8
if c != 'd option_7b
set sgshow 1
slide option_end
vibe option_7b
grab c outpath 0
if c != '- option_end
grab c outpath 1
if c = '- native_options
vibe option_end
if queryMode = 0 options_done
if queryMode >= 11 options_done
arg query 3 queryLen
if queryMode = 1 options_done
if queryLen = 0 usage
vibe options_done
done
vibe load_project
set fileCount 1
drop fileLine 0 1
set rootDir 0
set t 0
vibe dir_next
grab c inpath t
if c = 0 scan_project
add t 1
if c != '/ dir_next
set rootDir t
slide dir_next
vibe scan_project
set lineno 0
set p 0
vibe project_next
if p >= size project_end
do readline
set t le
sub t ls
if t < 4 project_next
set t ls
grab c src t
if c != 'u project_next
add t 1
grab c src t
if c != 's project_next
add t 1
grab c src t
if c != 'e project_next
add t 1
grab c src t
if c != 32 project_next
set hk 0
do split
if ntok != 2 import_bad
drop src ls 45
set t ls
add t 1
drop src t 45
grab nmS tokS 1
grab nmL tokL 1
set t rootDir
add t nmL
if t >= 1024 import_bad
set i 0
vibe path_next
if i >= nmL path_done
set t nmS
add t i
grab c src t
if c = '. path_dot
if c = '/ path_sep
if c = '- path_ok
if c = '_ path_ok
if c < '0 import_bad
if c <= '9 path_ok
if c < 'A import_bad
if c <= 'Z path_ok
if c < 'a import_bad
if c > 'z import_bad
slide path_ok
vibe path_sep
if i = 0 import_bad
if u = '/ import_bad
slide path_ok
vibe path_dot
if i = 0 import_bad
if u = '. import_bad
if u = '/ import_bad
vibe path_ok
set u c
add i 1
slide path_next
vibe path_done
if nmL < 5 import_bad
sub t 3
grab c src t
if c != '. import_bad
add t 1
grab c src t
if c != 'y import_bad
add t 1
grab c src t
if c != 'a import_bad
if u != 'p import_bad
set i 1
vibe import_seen
if i >= fileCount import_add
grab t fileLen i
if t != nmL import_another
grab sk fileStart i
do same
if sj = 1 project_next
vibe import_another
add i 1
slide import_seen
vibe import_add
if fileCount >= 256 import_bad
set at 0
copy importPath at inpath 0 rootDir
copy importPath at src nmS nmL
push importPath at 0
slurp importData importPath importLen
if importLen = 0xFFFFFFFF import_bad
set t size
add t importLen
if t >= 16777216 import_bad
set prevSize size
push src size 10
if p <= prevSize import_join
set p size
vibe import_join
drop fileStart fileCount nmS
drop fileLen fileCount nmL
set localStart size
drop fileLine fileCount localStart
copy src size importData 0 importLen
add fileCount 1
slide project_next
vibe project_end
set linesTotal lineno
if linesTotal > 262144 import_bad
set i 1
set p 0
set lineno 0
vibe files_next
if i >= fileCount files_end
grab t fileLine i
if p >= t files_mark
do readline
slide files_next
vibe files_mark
set t lineno
add t 1
drop fileLine i t
add i 1
slide files_next
vibe files_end
done
vibe import_bad
do m_line
ink msg ma use needs a readable relative .yap file within the project limits
slide m_end
vibe watch_build
arg outpath 4 got
if got = 0 usage
set si 0
vibe watch_symbol
if si >= ns usage
grab matchAt symS si
grab matchLen symL si
do query_match
if matchOk = 1 watch_found
add si 1
slide watch_symbol
vibe watch_found
grab t symK si
if t != 0 wrongkind
grab watchSlot symA si
slide mac_main
vibe weigh_slots
set rk 0
vibe wz_loop
if rk >= 4096 wz_dep
drop sweight rk 0
drop slotreg rk 0
add rk 1
slide wz_loop
vibe wz_dep
set rk 0
vibe wd_loop
if rk > linesTotal wd_scan
drop ldep rk 0
add rk 1
slide wd_loop
vibe wd_scan
set p 0
set lineno 0
vibe wj_next
if p >= size wj_end
do readline
if ls = le wj_next
do headword
if hk = 6 wj_slide
if hk != 24 wj_next
do split
if ntok != 5 wj_next
set wgt 4
slide wj_look
vibe wj_slide
do split
if ntok != 2 wj_next
set wgt 1
vibe wj_look
grab lbS tokS wgt
grab lbL tokL wgt
do looklabel
if li = 0xFFFFFFFF wj_next
grab t labLine li
if t > lineno wj_next
grab u ldep t
add u 1
drop ldep t u
set t lineno
add t 1
grab u ldep t
sub u 1
drop ldep t u
slide wj_next
vibe wj_end
set wgd 0
set wgc 0
vibe wp_sum
if wgc > linesTotal wp_parts
grab u ldep wgc
add wgd u
drop ldep wgc wgd
add wgc 1
slide wp_sum
vibe wp_parts
set rk 0
vibe wp_zero
if rk >= nlAll wp_mark
drop partBase rk 0
drop isPart rk 0
add rk 1
slide wp_zero
vibe wp_mark
set p 0
set lineno 0
vibe wm_next
if p >= size wm_end
do readline
if ls = le wm_next
do headword
if hk != 33 wm_next
do split
if ntok != 2 wm_next
grab lbS tokS 1
grab lbL tokL 1
do looklabelall
if li = 0xFFFFFFFF wm_next
drop isPart li 1
slide wm_next
vibe wm_end
set wgr 0
vibe wb_round
if wgr >= 3 wb_done
add wgr 1
set p 0
set lineno 0
set wgb 0
set wgl 0
vibe wb_next
if p >= size wb_round
do readline
if ls = le wb_next
do headword
if hk = 5 wb_label
if hk != 33 wb_next
do split
if ntok != 2 wb_next
grab lbS tokS 1
grab lbL tokL 1
do looklabelall
if li = 0xFFFFFFFF wb_next
grab u ldep lineno
add u wgb
if u <= 4 wb_cap
set u 4
vibe wb_cap
grab t partBase li
if u <= t wb_next
drop partBase li u
slide wb_next
vibe wb_label
grab t isPart wgl
if t = 0 wb_lnext
grab wgb partBase wgl
vibe wb_lnext
add wgl 1
slide wb_next
vibe wb_done
set p 0
set lineno 0
set wgb 0
set wgl 0
vibe ww_next
if p >= size ww_end
do readline
if ls = le ww_next
do headword
if hk = 5 ww_label
if hk <= 2 ww_next
if hk > 100 ww_next
do split
set wgw 1
grab u ldep lineno
add u wgb
if u <= 4 ww_pow
set u 4
vibe ww_pow
if u = 0 ww_tok
shl wgw 3
sub u 1
slide ww_pow
vibe ww_tok
set ti 1
vibe ww_t
if ti >= ntok ww_next
do lookname
if si = 0xFFFFFFFF ww_tn
grab t symK si
if t != 0 ww_tn
grab t symA si
sub t 688
shr t 2
if t >= 4096 ww_tn
grab u sweight t
add u wgw
drop sweight t u
vibe ww_tn
add ti 1
slide ww_t
vibe ww_label
grab t isPart wgl
if t = 0 ww_lnext
grab wgb partBase wgl
vibe ww_lnext
add wgl 1
slide ww_next
vibe ww_end
done
vibe pick_regs
set poolmax 21
if watchSlot = 0 pr_go
set poolmax 18
vibe pr_go
set nreg 0
set wgn slots
sub wgn 688
shr wgn 2
vibe wc_pick
if nreg >= poolmax wc_end
set wgk 0xFFFFFFFF
set wgw 0
set rk 0
vibe wc_scan
if rk >= wgn wc_got
grab u sweight rk
if u <= wgw wc_sn
set wgw u
set wgk rk
vibe wc_sn
add rk 1
slide wc_scan
vibe wc_got
if wgk = 0xFFFFFFFF wc_end
grab rr pool nreg
drop slotreg wgk rr
drop regslot nreg wgk
drop sweight wgk 0
add nreg 1
slide wc_pick
vibe wc_end
done
vibe prove_entries
set p 0
set nl 0
set htab 2
do labclear
set lineno 0
set fallSlot 0
vibe proof_scan
if p >= size edges_start
do readline
if ls = le proof_scan
do headword
if hk = 5 proof_label
if hk = 7 proof_set
if hk = 24 proof_if
if fallSlot = 0 proof_scan
if hk = 21 proof_scan
if hk < 8 proof_kill
if hk <= 18 proof_dst
if hk = 20 proof_dst
if hk < 50 proof_kill
if hk <= 53 proof_dst
vibe proof_kill
set fallSlot 0
slide proof_scan
vibe proof_dst
do split
if ntok < 2 proof_kill
set ti 1
do lookname
if si = 0xFFFFFFFF proof_kill
grab t symA si
if t = fallSlot proof_kill
slide proof_scan
vibe proof_if
do split
if ntok != 5 proof_scan
grab fs tokS 2
grab fl tokL 2
do find
if fi != 47 proof_scan
set ti 3
do getarg
if ak != 0 proof_scan
if av >= 16777216 proof_scan
set u av
set ti 1
do getarg
if ak != 1 proof_scan
set fallSlot av
set fallLimit u
slide proof_scan
vibe proof_set
do split
if ntok != 3 wrongparts
if nsq = 0 ps_scalar
set ti 1
do q_kind
if sqk != 0 proof_scan
vibe ps_scalar
set ti 2
do getarg
if ak = 0 ps_const
if ak != 1 proof_dst
if av != fallSlot proof_dst
set ti 1
do getslot
set fallSlot sa
slide proof_scan
vibe ps_const
if av >= 16777216 proof_kill
set fallLimit av
add fallLimit 1
set ti 1
do getslot
set fallSlot sa
slide proof_scan
vibe proof_label
do split
if ntok != 2 wrongparts
grab t tokS 1
drop labS nl t
grab t tokL 1
drop labL nl t
grab hS tokS 1
grab hL tokL 1
set hv nl
add hv 1
set htab 1
do hput
set htab 2
do hput
drop entrySlot nl fallSlot
drop entryLimit nl fallLimit
drop labLine nl lineno
drop labJumps nl 0
drop flowSeen nl 0
add nl 1
set fallSlot 0
slide proof_scan
vibe edges_start
set p 0
set lineno 0
vibe edge_scan
if p >= size edges_end
do readline
if ls = le edge_scan
do headword
if hk = 6 edge_jump
if hk = 33 edge_jump
if hk != 24 edge_scan
do split
if ntok != 5 wrongparts
grab lbS tokS 4
grab lbL tokL 4
do looklabel
if li = 0xFFFFFFFF nolabel
grab t labJumps li
add t 1
drop labJumps li t
grab edgeSlot entrySlot li
if edgeSlot = 0 edge_scan
grab fs tokS 2
grab fl tokL 2
do find
if fi != 46 edge_forget
set ti 1
do getarg
if ak != 1 edge_forget
if av != edgeSlot edge_forget
set ti 3
do getarg
if ak != 0 edge_forget
grab edgeLimit entryLimit li
if av <= edgeLimit edge_scan
drop entryLimit li av
slide edge_scan
vibe edge_jump
do split
if ntok != 2 wrongparts
grab lbS tokS 1
grab lbL tokL 1
do looklabel
if li = 0xFFFFFFFF nolabel
grab t labJumps li
add t 1
drop labJumps li t
vibe edge_forget
drop entrySlot li 0
slide edge_scan
vibe edges_end
set nlAll nl
done
vibe mac_main
set vc 0
if lxarm = 0 mm_vc
set vc 3
vibe mm_vc
do vibe_start
do prove_entries
do weigh_slots
if meterBase = 0 plain_code
if nl > 4094 toomany
set meterCount nl
set meterBytes nl
mul meterBytes 4
add meterBytes 8
vibe plain_code
-- pass 2: every word becomes its instruction bytes
set p 0
set lineno 0
set pc 0
set lp 0
set nl 0
set htab 1
do labclear
set nf 0
if lxarm = 0 mm_entry
push code pc 0xF94003E0
push code pc 0x910023E1
vibe mm_entry
set fk 3
set fa 0
set fb 0
do e_fix
push code pc 0x9000001C
push code pc 0xF9004F81
push code pc 0xB900A380
drop pool 0 19
drop pool 1 20
drop pool 2 21
drop pool 3 22
drop pool 4 23
drop pool 5 24
drop pool 6 25
drop pool 7 26
drop pool 8 27
drop pool 9 3
drop pool 10 4
drop pool 11 5
drop pool 12 6
drop pool 13 7
drop pool 14 8
drop pool 15 13
drop pool 16 14
drop pool 17 15
drop pool 18 1
drop pool 19 2
drop pool 20 29
drop mrop 8 0xB000000
drop mrop 50 0x1AC02800
drop mrop 52 0x1AC00C00
drop mrop 9 0x4B000000
drop mrop 10 0x1B007C00
drop mrop 11 0x1AC00800
drop mrop 13 0xA000000
drop mrop 14 0x2A000000
drop mrop 15 0x4A000000
drop mrop 16 0x1AC02000
drop mrop 17 0x1AC02400
drop mrop 18 0x1AC02C00
if shareEnd <= shareStart mm_noshare
set nr 0
set nv shareStart
do e_num
push code pc 0x8B000380
set nr 1
set nv shareEnd
sub nv shareStart
do e_num
push code pc 0xD2800062
push code pc 0xD2820223
push code pc 0x92800004
push code pc 0xD2800005
push code pc 0xD28018B0
push code pc 0xD4001001
push code pc 0x54000083
push code pc 0xD28008E0
push code pc 0xD2800030
push code pc 0xD4001001
vibe mm_noshare
do pick_regs
set rk 0
vibe pool_zero
if rk >= nreg pool_done
grab rr pool rk
set ins rr
or ins 0x2A1F03E0
push code pc ins
add rk 1
slide pool_zero
vibe pool_done
push code pc 0x910003E9
push code pc 0xF9005789
push code pc 0xD1100129
push code pc 0xF9005B89
set rmode 1
set rpend 0
vibe e_next
if rpend = 0 e_next_go
if anyimp = 0 reload_regs
push code pc 0xF84107FE
vibe reload_regs
do e_reload
set rmode 1
set rpend 0
vibe e_next_go
set prevhk hk
if watchHere = 0 watch_none
do e_watch
set watchHere 0
vibe watch_none
set t lineno
add t 1
drop lineCode t pc
if p >= size e_end
do readline
if lineno < vnext e_vt_skip
do vibe_tick
vibe e_vt_skip
if ls = le e_next
do headword
if hk = 0xFFFFFFFF unknownword
if hk = 101 e_next
if hk = 102 e_next
if hk = 103 e_next
if hk > 105 unknownword
if hk >= 50 e_new
if hk > 43 unknownword
vibe e_new
set curkeep 1
if hk != 5 en_split
set fl1s ck1s
set fl1b ck1b
set fl2s ck2s
set fl2b ck2b
set flidx lastidx
vibe en_split
do split
if hk = 20 e_keepb
if hk = 21 e_keepb
set lastbase 0xFFFFFFFF
vibe e_keepb
if hk = 24 e_keepck
if hk = 6 e_keepck
if hk >= 50 e_ckhi
if hk < 7 e_dropck
if hk <= 18 e_keepck
if hk = 20 e_keepck
if hk = 21 e_keepck
slide e_dropck
vibe e_ckhi
if hk <= 53 e_keepck
if hk = 56 e_keepck
vibe e_dropck
set lastidx 0xFFFFFFFF
set curkeep 0
set w10ok 0
set ck1s 0xFFFFFFFF
set ck2s 0xFFFFFFFF
vibe e_keepck
if watchSlot = 0 e_dispatch
do written_token
if tokenIx = 0 e_dispatch
set ti tokenIx
if ti >= ntok wrongparts
do lookname
if si = 0xFFFFFFFF e_dispatch
grab writeSlot symA si
if writeSlot != watchSlot e_dispatch
set watchHere 1
vibe e_dispatch
if hk <= 2 e_next
if hk < 5 e_impure
if hk = 56 e_pure
if hk = 104 e_pure
if hk >= 54 e_impure
if hk >= 50 e_pure
if hk <= 24 e_pure
if hk = 33 e_pure
if hk = 34 e_pure
vibe e_impure
if anyimp = 0 spill_regs
push code pc 0xF81F0FFE
vibe spill_regs
do e_spill
set rmode 0
set rpend 1
vibe e_pure
if nsq != 0 q_try
vibe sq_no
if hk = 104 w_fence
if hk = 105 w_parent
if hk = 100 w_yell
if hk = 95 w_plug
if hk = 96 w_hook
if hk = 97 w_ring
if hk = 99 w_aim
if hk >= 95 notmac
if hk >= 59 sc_commands
if hk = 50 w_math
if hk = 51 w_abs
if hk = 52 w_math
if hk = 53 w_pick
if hk = 54 w_team
if hk = 55 w_meet
if hk = 56 w_root
if hk = 57 w_unpack
if hk = 58 w_meter
if hk = 3 w_yap
if hk = 4 w_dip
if hk = 5 w_vibe
if hk = 6 w_slide
if hk = 7 w_set
if hk <= 18 w_math
if hk = 19 w_swap
if hk = 20 w_grab
if hk = 21 w_drop
if hk <= 23 w_push
if hk = 24 w_if
if hk = 25 w_ink
if hk = 26 w_num
if hk = 27 w_spill
if hk = 28 w_peep
if hk = 29 w_nap
if hk = 30 w_raw
if hk = 31 w_seed
if hk = 32 w_roll
if hk = 33 w_do
if hk = 34 w_done
if hk = 35 w_arg
if hk = 36 w_slurp
if hk = 37 w_dump
if hk = 38 w_copy
if hk = 39 w_amp
if hk = 40 w_bump
if hk = 41 w_window
if hk = 42 w_paint
slide w_feel
vibe e_end
if nunk != 0 unk_report
set progEnd pc
set lunit 4
do e_restore
push code pc 0xD2800000
set sn 1
do e_sys
set trappos pc
do e_restore
set fa lp
ink lit lp yap: out of bounds (or arg/file bigger than its tape). --debug\s\n
set ar 1
do e_adr
push code pc 0xD2800802
push code pc 0xD2800040
set sn 4
do e_sys
push code pc 0xD28008C0
set sn 1
do e_sys
do debug_stubs
if lxarm = 0 la_layout
do la_calls
vibe la_layout
-- layout
set codelen pc
mul codelen 4
set textsize codelen
add textsize 1024
add textsize lp
add textsize 0x3FFF
and textsize 0xFFFFC000
set bindpad anyimp
mul bindpad 4096
set edge textsize
add edge bindpad
set siglen edge
shr siglen 7
add siglen 112
-- patch jumps, branches, text and memory addresses
set i 0
vibe r_next
if i >= nf r_done
grab fp fixP i
grab fk fixK i
grab fa fixA i
grab fb fixB i
grab lineno fixN i
if fk = 2 r_text
if fk = 3 r_data
if fk = 5 r_textfar
if fk = 7 r_trapfar
if fk = 4 r_trap
set lbS fa
set lbL fb
do looklabel
if li = 0xFFFFFFFF nolabel
grab tg labP li
slide r_target
vibe r_trapfar
set tg trappos
pick tg fa debugBuild != 0
set d tg
sub d fp
slide r_jump
vibe r_trap
set tg trappos
pick tg fa debugBuild != 0
vibe r_target
set d tg
sub d fp
if fk = 0 r_jump
set t d
add t 0x40000
if t >= 0x80000 farjump
and d 0x7FFFF
shl d 5
slide r_patch
vibe r_jump
and d 0x3FFFFFF
slide r_patch
vibe r_text
set d codelen
add d fa
set t fp
mul t 4
sub d t
set t d
add t 0x100000
if t >= 0x200000 fartext
slide r_adr
vibe r_textfar
set d codelen
add d fa
add d 1024
set t d
and t 0xFFF
shr d 12
set u fp
mul u 4
add u 1024
shr u 12
sub d u
set u fp
add u 1
grab x code u
shl t 10
or x t
drop code u x
slide r_adr
vibe r_data
set d textsize
shr d 12
set t fp
mul t 4
add t 1024
shr t 12
sub d t
vibe r_adr
set x d
and x 3
shl x 29
shr d 2
and d 0x7FFFF
shl d 5
or d x
vibe r_patch
grab x code fp
or x d
drop code fp x
add i 1
slide r_next
vibe r_done
if queryMode = 8 write_image
if queryMode = 6 write_image
if queryMode != 0 project_map
vibe write_image
if lxarm = 1 la_image
-- Mach-O header and load commands
set op 0
pack out op 0xFEEDFACF
pack out op 0x0100000C
pack out op 0
pack out op 2
set t 9
add t audiof
add t anyimp
set u winf
mul u 3
add t u
add t sceneOn
pack out op t
set t audiof
mul t 104
add t 520
set u anyimp
mul u 48
add t u
set u winf
mul u 248
add t u
set u sceneOn
mul u 96
add t u
pack out op t
pack out op 0x00200085
pack out op 0
pack out op 0x19
pack out op 72
ink out op __PAGEZERO\0\0\0\0\0\0
pack out op 0
pack out op 0
pack out op 0
pack out op 1
pack out op 0
pack out op 0
pack out op 0
pack out op 0
pack out op 0
pack out op 0
pack out op 0
pack out op 0
pack out op 0x19
pack out op 152
ink out op __TEXT\0\0\0\0\0\0\0\0\0\0
pack out op 0
pack out op 1
pack out op textsize
pack out op 0
pack out op 0
pack out op 0
pack out op textsize
pack out op 0
pack out op 5
pack out op 5
pack out op 1
pack out op 0
ink out op __text\0\0\0\0\0\0\0\0\0\0
ink out op __TEXT\0\0\0\0\0\0\0\0\0\0
pack out op 1024
pack out op 1
pack out op codelen
pack out op 0
pack out op 1024
pack out op 2
pack out op 0
pack out op 0
pack out op 0x80000400
pack out op 0
pack out op 0
pack out op 0
pack out op 0x19
pack out op 72
ink out op __DATA\0\0\0\0\0\0\0\0\0\0
pack out op textsize
pack out op 1
pack out op datasize
pack out op 0
pack out op textsize
pack out op 0
pack out op 0
pack out op 0
pack out op 3
pack out op 3
pack out op 0
pack out op 0
pack out op 0x19
pack out op 72
ink out op __LINKEDIT\0\0\0\0\0\0
set t textsize
add t datasize
pack out op t
pack out op 1
set t siglen
add t bindpad
add t 0x3FFF
and t 0xFFFFC000
pack out op t
pack out op 0
pack out op textsize
pack out op 0
set t siglen
add t bindpad
pack out op t
pack out op 0
pack out op 1
pack out op 1
pack out op 0
pack out op 0
pack out op 0xE
pack out op 32
pack out op 12
ink out op /usr/lib/dyld\0\0\0\0\0\0\0
pack out op 0x80000028
pack out op 24
pack out op 1024
pack out op 0
pack out op 0
pack out op 0
pack out op 0xC
pack out op 56
pack out op 24
pack out op 2
pack out op 0x10000
pack out op 0x10000
ink out op /usr/lib/libSystem.B.dylib\0\0\0\0\0\0
if audiof = 0 h_noaudio
pack out op 0xC
pack out op 104
pack out op 24
pack out op 2
pack out op 0x10000
pack out op 0x10000
ink out op /System/Library/Frameworks/AudioToolbox.framework/Versions/A/AudioToolbox\0\0\0\0\0\0\0
vibe h_noaudio
if winf = 0 h_nowin
pack out op 0xC
pack out op 56
pack out op 24
pack out op 2
pack out op 0x10000
pack out op 0x10000
ink out op /usr/lib/libobjc.A.dylib\0\0\0\0\0\0\0\0
pack out op 0xC
pack out op 88
pack out op 24
pack out op 2
pack out op 0x10000
pack out op 0x10000
ink out op /System/Library/Frameworks/AppKit.framework/Versions/C/AppKit\0\0\0
pack out op 0xC
pack out op 104
pack out op 24
pack out op 2
pack out op 0x10000
pack out op 0x10000
ink out op /System/Library/Frameworks/CoreGraphics.framework/Versions/A/CoreGraphics\0\0\0\0\0\0\0
if sceneOn = 0 h_nowin
pack out op 0xC
pack out op 96
pack out op 24
pack out op 2
pack out op 0x10000
pack out op 0x10000
ink out op /System/Library/Frameworks/SceneKit.framework/Versions/A/SceneKit\0\0\0\0\0\0\0
vibe h_nowin
if anyimp = 0 h_noinfo
pack out op 0x80000022
pack out op 48
pack out op 0
pack out op 0
pack out op textsize
pack out op 4096
pack out op 0
pack out op 0
pack out op 0
pack out op 0
pack out op 0
pack out op 0
vibe h_noinfo
pack out op 0x32
pack out op 24
pack out op 1
pack out op 0xE0000
pack out op 0xE0000
pack out op 0
pack out op 0x1D
pack out op 16
pack out op edge
pack out op siglen
-- instructions, then text bytes
set op 1024
set i 0
vibe o_code
if i >= pc o_text
grab x code i
pack out op x
add i 1
slide o_code
vibe o_text
copy out op lit 0 lp
set op textsize
if anyimp = 0 o_nobind
push out op 0x51
if audiof = 0 o_noab
push out op 0x12
push out op 0x40
ink out op _AudioQueueNewOutput\0
set uv audio
push out op 0x72
do uleb
push out op 0x90
push out op 0x40
ink out op _AudioQueueAllocateBuffer\0
set uv audio
add uv 8
push out op 0x72
do uleb
push out op 0x90
push out op 0x40
ink out op _AudioQueueStart\0
set uv audio
add uv 16
push out op 0x72
do uleb
push out op 0x90
push out op 0x40
ink out op _AudioQueueReset\0
set uv audio
add uv 24
push out op 0x72
do uleb
push out op 0x90
push out op 0x40
ink out op _AudioQueueEnqueueBuffer\0
set uv audio
add uv 32
push out op 0x72
do uleb
push out op 0x90
vibe o_noab
if winf = 0 o_nowb
set t audiof
add t 0x12
push out op t
push out op 0x40
ink out op _objc_getClass\0
set uv wbase
add uv 0
push out op 0x72
do uleb
push out op 0x90
push out op 0x40
ink out op _sel_registerName\0
set uv wbase
add uv 8
push out op 0x72
do uleb
push out op 0x90
push out op 0x40
ink out op _objc_msgSend\0
set uv wbase
add uv 16
push out op 0x72
do uleb
push out op 0x90
push out op 0x40
ink out op _objc_autoreleasePoolPush\0
set uv wbase
add uv 24
push out op 0x72
do uleb
push out op 0x90
push out op 0x40
ink out op _objc_autoreleasePoolPop\0
set uv wbase
add uv 32
push out op 0x72
do uleb
push out op 0x90
if sceneOn = 0 o_dispatch
push out op 0x40
ink out op _objc_allocateClassPair\0
set uv wbase
add uv 248
push out op 0x72
do uleb
push out op 0x90
push out op 0x40
ink out op _class_addMethod\0
set uv wbase
add uv 2752
push out op 0x72
do uleb
push out op 0x90
push out op 0x40
ink out op _objc_registerClassPair\0
set uv wbase
add uv 2760
push out op 0x72
do uleb
push out op 0x90
vibe o_dispatch
add t 1
push out op t
push out op 0x40
ink out op _NSDefaultRunLoopMode\0
set uv wbase
add uv 80
push out op 0x72
do uleb
push out op 0x90
add t 1
push out op t
push out op 0x40
ink out op _CGColorSpaceCreateDeviceRGB\0
set uv wbase
add uv 40
push out op 0x72
do uleb
push out op 0x90
push out op 0x40
ink out op _CGDataProviderCreateWithData\0
set uv wbase
add uv 48
push out op 0x72
do uleb
push out op 0x90
push out op 0x40
ink out op _CGImageCreate\0
set uv wbase
add uv 56
push out op 0x72
do uleb
push out op 0x90
push out op 0x40
ink out op _CGImageRelease\0
set uv wbase
add uv 64
push out op 0x72
do uleb
push out op 0x90
push out op 0x40
ink out op _CGDataProviderRelease\0
set uv wbase
add uv 72
push out op 0x72
do uleb
push out op 0x90
if sceneOn = 0 o_nowb
push out op 0x40
ink out op _CGAssociateMouseAndMouseCursorPosition\0
set uv wbase
add uv 232
push out op 0x72
do uleb
push out op 0x90
vibe o_nowb
if ffif = 0 o_noffib
push out op 0x11
push out op 0x40
ink out op _dlopen\0
set uv fbase
push out op 0x72
do uleb
push out op 0x90
push out op 0x40
ink out op _dlsym\0
set uv fbase
add uv 8
push out op 0x72
do uleb
push out op 0x90
vibe o_noffib
push out op 0
set op edge
vibe o_nobind
-- ad-hoc code signature: SHA-256 of every 4 KiB page
set bv 0xFADE0CC0
do be
set bv siglen
do be
set bv 1
do be
set bv 0
do be
set bv 20
do be
set bv 0xFADE0C02
do be
set bv siglen
sub bv 20
do be
set bv 0x20400
do be
set bv 0x30002
do be
set bv 92
do be
set bv 88
do be
set bv 0
do be
set bv edge
shr bv 12
do be
set bv edge
do be
set bv 0x2002000C
do be
set bv 0
do be
do be
do be
do be
do be
do be
do be
do be
do be
set bv textsize
do be
set bv 0
do be
set bv 1
do be
ink out op yap\0
set pg 0
vibe o_page
if pg >= edge o_write
do sha_page
add pg 4096
slide o_page
vibe o_write
if queryMode = 8 pc_check_image
do vibe_done
dump out op outpath ok
if ok = 0 cantwrite
if listMode != 0 listing
dip 0
-- word handlers
vibe w_yap
set fa lp
do e_lit
push lit lp 10
set ar 1
do e_adr
set ins tl
add ins 1
and ins 0xFFFF
shl ins 5
or ins 0xD2800002
push code pc ins
push code pc 0xD2800020
set sn 4
do e_sys
slide e_next
vibe w_dip
if ntok > 2 wrongparts
set dv 0
if ntok = 1 dip_go
grab ds tokS 1
grab dl tokL 1
do decnum
if dok = 0 dipcode
if dv > 255 dipcode
vibe dip_go
do e_restore
set ins dv
shl ins 5
or ins 0xD2800000
push code pc ins
set sn 1
do e_sys
slide e_next
vibe w_vibe
set pkpc 0xFFFFFFFF
if ntok != 2 wrongparts
grab lbS tokS 1
grab lbL tokL 1
do looklabel
if li != 0xFFFFFFFF vibetwice
drop labS nl lbS
drop labL nl lbL
drop labP nl pc
set hS lbS
set hL lbL
set hv nl
add hv 1
set htab 1
do hput
if meterBase = 0 skip_counter
set eb meterBase
do e_base
set ins nl
shl ins 10
add ins 0xB9400969
push code pc ins
push code pc 0x11000529
xor ins 0x00400000
push code pc ins
vibe skip_counter
grab ck1s entrySlot nl
grab ck1b entryLimit nl
set cknext 1
grab t labJumps nl
grab u flowSeen nl
if t = 0 vb_done
if u != t vb_done
grab g1s flowS1 nl
grab g1b flowB1 nl
grab g2s flowS2 nl
grab g2b flowB2 nl
grab t flowIdx nl
if prevhk = 6 vb_apply
if prevhk = 34 vb_apply
if prevhk = 4 vb_apply
set ck1s fl1s
set ck1b fl1b
set ck2s fl2s
set ck2b fl2b
set efs g1s
set efb g1b
do ef_meet
set g1s efs
set g1b efb
set efs g2s
set efb g2b
do ef_meet
set g2s efs
set g2b efb
if t = flidx vb_apply
set t 0xFFFFFFFF
vibe vb_apply
grab ck1s entrySlot nl
grab ck1b entryLimit nl
if ck1s = 0 vb_flow
set ck2s g1s
set ck2b g1b
if g1s != ck1s vb_ckd
set ck2s g2s
set ck2b g2b
slide vb_ckd
vibe vb_flow
set ck1s g1s
set ck1b g1b
set ck2s g2s
set ck2b g2b
vibe vb_ckd
set cknext 1
set lastidx t
if meterBase = 0 vb_done
set lastidx 0xFFFFFFFF
vibe vb_done
add nl 1
slide e_next
vibe w_slide
if ntok != 2 wrongparts
grab fa tokS 1
grab fb tokL 1
do e_flow
set ti 1
do e_jump
slide e_next
vibe w_team
if ntok != 3 wrongparts
set ti 2
do getslot
set dst sa
set ti 1
do getarg
set lr 9
do e_load
push code pc 0xB900BF89
push code pc 0x5280002C
push code pc 0x6B09019F
push code pc 0x54000142
push code pc 0xD2800050
push code pc 0xD4001001
push code pc 0x35000061
push code pc 0x1100058C
push code pc 0x17FFFFFA
push code pc 0x5280002A
push code pc 0xB900BB8A
push code pc 0x2A0C03EA
push code pc 0x14000002
push code pc 0x5280000A
set pr 10
set po dst
do e_str
slide e_next
vibe w_meet
if ntok != 1 wrongparts
push code pc 0xB940BB8A
push code pc 0x3400008A
push code pc 0xD2800000
push code pc 0xD2800030
push code pc 0xD4001001
push code pc 0xB940BF8C
push code pc 0x3400016C
push code pc 0x5100058C
push code pc 0x3400012C
push code pc 0x92800000
push code pc 0xD2800001
push code pc 0xD2800002
push code pc 0xD2800003
push code pc 0xD28000F0
push code pc 0xD4001001
push code pc 0x5100058C
push code pc 0x17FFFFF8
push code pc 0xB900BF9F
slide e_next
vibe w_unpack
if ntok != 4 wrongparts
set ti 1
do getslot
set dst sa
set ti 2
do gettape
if tn < 4 idxpast
set ti 3
do getarg
set lr 10
do e_load
set bdr 10
set bdl tn
sub bdl 4
set bdc 8
do e_bound
set eb tat
do e_base
push code pc 0x8B2A416B
push code pc 0xB9400169
set pr 9
set po dst
do e_str
slide e_next
vibe w_meter
if ntok != 3 wrongparts
set ti 1
do gettape
if tn < meterBytes idxpast
set ti 2
do getslot
set atv sa
set pr 10
set po atv
do e_ldr
set bdr 10
set bdl tn
sub bdl meterBytes
set bdc 8
do e_bound
set eb meterBase
do e_base
set nr 9
set nv meterHash
do e_num
push code pc 0xB9000169
set nr 9
set nv meterCount
do e_num
push code pc 0xB9000569
push code pc 0x91000170
set eb tat
do e_base
push code pc 0x8B2A416B
set nr 13
set nv meterBytes
do e_num
push code pc 0x0B0D014A
push code pc 0xB840460F
push code pc 0xB800456F
push code pc 0x710011AD
push code pc 0x54FFFFA1
set pr 10
set po atv
do e_str
slide e_next
vibe w_root
if ntok != 3 wrongparts
set ti 1
do getslot
set dst sa
do e_killck
set ti 2
do getarg
set rn 9
if ak = 0 rt_load
set po av
do e_slotreg
if rr = 0 rt_load
set rn rr
slide rt_cvt
vibe rt_load
set lr 9
do e_load
vibe rt_cvt
set ins rn
shl ins 5
or ins 0x1E630000
push code pc ins
push code pc 0x1E61C000
set po dst
do e_slotreg
set rd 9
if rr = 0 rt_out
set rd rr
vibe rt_out
set ins rd
or ins 0x1E790000
push code pc ins
if rd != 9 e_next
set pr 9
set po dst
do e_str
slide e_next
vibe w_abs
if ntok != 2 wrongparts
set ti 1
do getslot
set dst sa
do e_killck
set po dst
do e_slotreg
set rd rr
if rr != 0 ab_go
set rd 9
set pr 9
set po dst
do e_ldr
vibe ab_go
set ins rd
shl ins 5
or ins 0x7100001F
push code pc ins
set ins rd
shl ins 16
or ins 0x5A80A400
set t rd
shl t 5
or ins t
or ins rd
push code pc ins
if rd != 9 e_next
set pr 9
set po dst
do e_str
slide e_next
vibe w_set
if ntok != 3 wrongparts
set ti 1
do getslot
set dst sa
do e_killck
set ti 2
do getarg
set po dst
do e_slotreg
if rr = 0 set_old
set rd rr
if ak = 0 set_imm
set po av
do e_slotreg
if rr = 0 set_old
set ins rr
shl ins 16
or ins 0x2A0003E0
or ins rd
push code pc ins
slide e_next
vibe set_imm
set nr rd
set nv av
do e_num
slide e_next
vibe set_old
set lr 9
do e_load
set pr 9
set po dst
do e_str
slide e_next
vibe w_math
if ntok = 5 m_madd
if ntok = 3 m_two
if ntok != 4 wrongparts
set ti 1
do getslot
set dst sa
do e_killck
set ti 2
do getarg
set mak ak
set mav av
set ti 3
do getarg
slide m_go
vibe m_madd
if hk != 10 wrongparts
set ti 1
do getslot
set dst sa
do e_killck
set ti 2
do getarg
set rn 9
if ak = 0 mm_aload
set po av
do e_slotreg
if rr = 0 mm_aload
set rn rr
slide mm_b
vibe mm_aload
set lr 9
do e_load
vibe mm_b
set ti 3
do getarg
set rb 10
if ak = 0 mm_bload
set po av
do e_slotreg
if rr = 0 mm_bload
set rb rr
slide mm_c
vibe mm_bload
set lr 10
do e_load
vibe mm_c
set ti 4
do getarg
set ra 12
if ak = 0 mm_cload
set po av
do e_slotreg
if rr = 0 mm_cload
set ra rr
slide mm_go
vibe mm_cload
set lr 12
do e_load
vibe mm_go
set po dst
do e_slotreg
set rd 9
if rr = 0 mm_emit
set rd rr
vibe mm_emit
set ins rb
shl ins 16
or ins 0x1B000000
set t ra
shl t 10
or ins t
set t rn
shl t 5
or ins t
or ins rd
push code pc ins
if rd != 9 e_next
set pr 9
set po dst
do e_str
slide e_next
vibe m_two
set ti 1
do getslot
set dst sa
do e_killck
set mak 1
set mav dst
set ti 2
do getarg
vibe m_go
set po dst
do e_slotreg
set rd 9
if rr = 0 m_rd
set rd rr
vibe m_rd
set rn 0
if mak = 0 mn_load
set po mav
do e_slotreg
set rn rr
if rn != 0 mn_ok
vibe mn_load
set msk ak
set msv av
set ak mak
set av mav
set lr 9
do e_load
set ak msk
set av msv
set rn 9
vibe mn_ok
if ak = 0 mr_imm
set po av
do e_slotreg
set rb rr
if rb != 0 mr_rr
set lr 10
do e_load
set rb 10
vibe mr_rr
if hk = 12 mr_mod
grab ins mrop hk
set t rb
shl t 16
or ins t
set t rn
shl t 5
or ins t
or ins rd
push code pc ins
slide m_done
vibe mr_mod
set ins rb
shl ins 16
or ins 0x1AC0080C
set t rn
shl t 5
or ins t
push code pc ins
set ins rb
shl ins 16
or ins 0x1B008180
set t rn
shl t 10
or ins t
or ins rd
push code pc ins
slide m_done
vibe mr_imm
if hk = 50 mi_sar
if hk = 8 mi_add
if hk = 9 mi_sub
if hk = 16 mi_shl
if hk = 17 mi_shr
vibe mi_load
set nr 10
set nv av
do e_num
set rb 10
slide mr_rr
vibe mi_add
if av >= 4096 mi_load
set ins 0x11000000
slide mi_ar
vibe mi_sub
if av >= 4096 mi_load
set ins 0x51000000
vibe mi_ar
set t av
shl t 10
or ins t
set t rn
shl t 5
or ins t
or ins rd
push code pc ins
slide m_done
vibe mi_shl
if av >= 32 mi_load
set ins 32
sub ins av
and ins 31
shl ins 16
or ins 0x53000000
set t 31
sub t av
shl t 10
or ins t
slide mi_sh
vibe mi_sar
if av >= 32 mi_load
set ins av
shl ins 16
or ins 0x13007C00
slide mi_sh
vibe mi_shr
if av >= 32 mi_load
set ins av
shl ins 16
or ins 0x53007C00
vibe mi_sh
set t rn
shl t 5
or ins t
or ins rd
push code pc ins
slide m_done
vibe m_done
if rd != 9 e_next
set pr 9
set po dst
do e_str
slide e_next
vibe q_try
if hk = 20 q_tgrab
if hk = 21 q_tdrop
if hk = 53 q_tpick
if hk = 7 q_t1
if hk = 8 q_t1
if hk = 9 q_t1
if hk = 10 q_t1
if hk = 13 q_t1
if hk = 14 q_t1
if hk = 15 q_t1
if hk = 16 q_t1
if hk = 17 q_t1
if hk = 50 q_t1
if hk = 51 q_t1
slide sq_no
vibe q_t1
if ntok < 2 sq_no
set ti 1
do q_kind
if sqk = 0 sq_no
set sqd sqr
if hk = 7 q_set
if hk = 51 q_abs
if hk = 16 q_shift
if hk = 17 q_shift
if hk = 50 q_shift
slide q_bin
vibe q_tgrab
if ntok != 4 sq_no
set ti 1
do q_kind
if sqk = 0 sq_no
set sqd sqr
set sqb 2
set sqop 0x3DC00000
slide q_mem
vibe q_tdrop
if ntok != 4 sq_no
set ti 3
do q_kind
if sqk = 0 sq_no
set sqd sqr
set sqb 1
set sqop 0x3D800000
slide q_mem
vibe q_tpick
if ntok != 6 sq_no
set ti 2
do q_kind
if sqk = 0 sq_no
slide q_pick
vibe q_kind
set sqk 0
do lookname
if si = 0xFFFFFFFF q_kend
grab sqt symK si
if sqt != 101 q_kend
set sqk 1
grab sqr symN si
grab sqa symA si
vibe q_kend
done
vibe q_opnd
do q_kind
if sqk = 0 q_obc
set sqo sqr
done
vibe q_obc
do getarg
set sqo sqs
if ak != 0 q_oslot
if av >= 256 q_obig
set ins av
shr ins 5
shl ins 16
or ins 0x4F000400
set sqt av
and sqt 31
shl sqt 5
or ins sqt
or ins sqs
push code pc ins
done
vibe q_obig
set nr 9
set nv av
do e_num
set sqt 9
slide q_odup
vibe q_oslot
set po av
do e_slotreg
set sqt rr
if rr != 0 q_odup
set pr 9
set po av
do e_ldr
set sqt 9
vibe q_odup
set ins sqt
shl ins 5
or ins 0x4E040C00
or ins sqs
push code pc ins
done
vibe q_emit3
set sqt sqy
shl sqt 16
or ins sqt
set sqt sqx
shl sqt 5
or ins sqt
or ins sqd
push code pc ins
done
vibe q_set
if ntok != 3 squadform
set ti 2
do q_kind
if sqk = 0 q_setbc
if sqr = sqd e_next
set sqx sqr
set sqy sqr
set ins 0x4EA01C00
do q_emit3
slide e_next
vibe q_setbc
set sqs sqd
do q_opnd
slide e_next
vibe q_abs
if ntok != 2 squadform
set ins sqd
shl ins 5
or ins 0x4EA0B800
or ins sqd
push code pc ins
slide e_next
vibe q_shift
set sqx sqd
set ti 2
if ntok = 3 q_samt
if ntok != 4 squadform
do q_kind
if sqk = 0 squadform
set sqx sqr
set ti 3
vibe q_samt
do getarg
if ak != 0 squadform
if av > 31 squadform
if hk = 16 q_sleft
if av = 0 squadform
set ins 64
sub ins av
shl ins 16
or ins 0x4F000400
if hk = 50 q_semit
or ins 0x20000000
slide q_semit
vibe q_sleft
set ins 32
add ins av
shl ins 16
or ins 0x4F005400
vibe q_semit
set sqt sqx
shl sqt 5
or ins sqt
or ins sqd
push code pc ins
slide e_next
vibe q_bin
if ntok = 3 q_btwo
if ntok = 4 q_bthree
if ntok != 5 squadform
if hk != 10 squadform
set ti 2
set sqs 1
do q_opnd
set sqx sqo
set ti 3
set sqs 2
do q_opnd
set sqy sqo
set ti 4
set sqs 3
do q_opnd
if sqo != sqd q_mcopy
set ins 0x4EA09400
do q_emit3
slide e_next
vibe q_mcopy
if sqo = 3 q_mhave
set ins sqo
shl ins 16
or ins 0x4EA01C00
set sqt sqo
shl sqt 5
or ins sqt
or ins 3
push code pc ins
vibe q_mhave
set sqe sqd
set sqd 3
set ins 0x4EA09400
do q_emit3
set ins 0x4EA31C60
or ins sqe
push code pc ins
slide e_next
vibe q_btwo
set sqx sqd
set ti 2
set sqs 2
do q_opnd
set sqy sqo
slide q_bgo
vibe q_bthree
set ti 2
set sqs 1
do q_opnd
set sqx sqo
set ti 3
set sqs 2
do q_opnd
set sqy sqo
vibe q_bgo
set ins 0x4EA08400
if hk = 8 q_bemit
set ins 0x6EA08400
if hk = 9 q_bemit
set ins 0x4EA09C00
if hk = 10 q_bemit
set ins 0x4E201C00
if hk = 13 q_bemit
set ins 0x4EA01C00
if hk = 14 q_bemit
set ins 0x6E201C00
if hk = 15 q_bemit
slide squadform
vibe q_bemit
do q_emit3
slide e_next
vibe q_mem
set ti sqb
do getblock
if bk != 1 squadform
if bn < 4 squadform
set ti sqb
add ti 1
do getarg
if ak != 0 q_mvar
set sqt av
add sqt 4
if sqt > bn idxpast
set sqt av
shl sqt 2
add sqt bat
set sqe sqt
and sqe 15
if sqe != 0 q_mcx
if sqt >= 65536 q_mcx
set ins sqt
shr ins 4
shl ins 10
or ins sqop
or ins 0x380
or ins sqd
push code pc ins
slide e_next
vibe q_mcx
if sqt >= 4096 q_mcbig
set ins sqt
shl ins 10
or ins 0x91000389
push code pc ins
slide q_mx9
vibe q_mcbig
set nr 9
set nv sqt
do e_num
push code pc 0x8B090389
vibe q_mx9
set ins sqop
or ins 0x120
or ins sqd
push code pc ins
slide e_next
vibe q_mvar
set dst 0xFFFFFFFF
set sqe bn
sub bn 3
do e_index
set bn sqe
if bat >= 65536 q_mvbig
if lastidx = av q_mvhave
set ins ri
shl ins 16
or ins 0x8B204B8B
push code pc ins
set lastbase 0xFFFFFFFF
set lastidx av
vibe q_mvhave
set ins bat
shr ins 4
shl ins 10
or ins sqop
or ins 0x160
or ins sqd
push code pc ins
slide e_next
vibe q_mvbig
do e_cbase
set ins ri
shl ins 16
or ins 0x8B204969
push code pc ins
slide q_mx9
vibe q_pick
set sqx sqr
set ti 3
do q_kind
if sqk = 0 squadform
if sqr != sqx squadform
grab fs tokS 4
grab fl tokL 4
do find
set sqe 0x6EB0A800
set sqb 8
if fi = 48 q_pop
set sqe 0x6EB1A800
set sqb 3
if fi != 46 squadform
vibe q_pop
set ti 1
do getslot
set dst sa
set sqy sa
set ti 5
do getslot
if sa != sqy squadform
do e_killck
set ins sqx
shl ins 5
or ins sqe
or ins 1
push code pc ins
push code pc 0x1E260029
set po sqy
do e_slotreg
if rr = 0 q_pmem
set ins rr
shl ins 16
or ins 0x6B00013F
push code pc ins
set ins rr
shl ins 16
set sqt sqb
shl sqt 12
or ins sqt
or ins 0x1A800120
or ins rr
push code pc ins
slide e_next
vibe q_pmem
set pr 10
set po sqy
do e_ldr
push code pc 0x6B0A013F
set ins sqb
shl ins 12
or ins 0x1A8A012A
push code pc ins
set pr 10
set po sqy
do e_str
slide e_next
vibe q_homes
set sqi 0
vibe qh_loop
if sqi >= ns qh_end
grab sqt symK sqi
if sqt != 101 qh_next
grab sqt symA sqi
grab sqe symN sqi
if sqt >= 65536 qh_big
set ins sqt
shr ins 4
shl ins 10
or ins sqop
or ins 0x380
or ins sqe
push code pc ins
slide qh_next
vibe qh_big
set nr 9
set nv sqt
do e_num
push code pc 0x8B090389
set ins sqop
or ins 0x120
or ins sqe
push code pc ins
vibe qh_next
add sqi 1
slide qh_loop
vibe qh_end
done
vibe w_swap
if ntok != 2 wrongparts
set ti 1
do getslot
set pr 9
set po sa
do e_ldr
push code pc 0x5AC00929
do e_str
slide e_next
vibe w_grab
if ntok != 4 wrongparts
set ti 1
do getslot
set dst sa
do e_killck
set ti 2
do getblock
set ti 3
do getarg
set po dst
do e_slotreg
set rv rr
if rv != 0 g_index
set rv 9
vibe g_index
if ak = 0 g_const
do e_index
if bk != 1 g_base
if bat >= 16384 g_base
if lastidx = av g_have
set ins ri
shl ins 16
or ins 0x8B204B8B
push code pc ins
set lastbase 0xFFFFFFFF
set lastidx av
vibe g_have
set ins bat
shl ins 8
or ins 0xB9400160
or ins rv
push code pc ins
if dst != lastidx g_tail
set lastidx 0xFFFFFFFF
slide g_tail
vibe g_const
if av >= bn idxpast
set t av
if bk != 1 gc_b
shl t 2
vibe gc_b
add t bat
if bk != 1 gc_tb
if t >= 16384 g_cslow
set ins t
shl ins 8
or ins 0xB9400380
slide gc_emit
vibe gc_tb
if t >= 4096 g_cslow
set ins t
shl ins 10
or ins 0x39400380
vibe gc_emit
or ins rv
push code pc ins
slide g_tail
vibe g_cslow
do e_index
vibe g_base
do e_cbase
set ins 0xB8605800
if bk = 1 gd_row
set ins 0x38604800
vibe gd_row
set t ri
shl t 16
or ins t
or ins 0x160
or ins rv
push code pc ins
vibe g_tail
if rv != 9 e_next
set pr 9
set po dst
do e_str
slide e_next
vibe w_drop
if ntok != 4 wrongparts
set dst 0xFFFFFFFF
set ti 1
do getblock
set ti 2
do getarg
set ik ak
set iv av
set ti 3
do getarg
if rmode = 0 dr_old
set jk ak
set jv av
set rv 9
if jk != 0 dv_slot
if jv != 0 dv_load
set rv 31
slide dv_done
vibe dv_slot
set po jv
do e_slotreg
if rr = 0 dv_load
set rv rr
slide dv_done
vibe dv_load
set ak jk
set av jv
set lr 9
do e_load
vibe dv_done
set ak ik
set av iv
if ak = 0 dd_const
do e_index
if bk != 1 dd_base
if bat >= 16384 dd_base
if lastidx = av dd_have
set ins ri
shl ins 16
or ins 0x8B204B8B
push code pc ins
set lastbase 0xFFFFFFFF
set lastidx av
vibe dd_have
set ins bat
shl ins 8
or ins 0xB9000160
or ins rv
push code pc ins
slide e_next
vibe dd_const
if av >= bn idxpast
set t av
if bk != 1 dc_b
shl t 2
vibe dc_b
add t bat
if bk != 1 dc_tb
if t >= 16384 dd_cslow
set ins t
shl ins 8
or ins 0xB9000380
slide dc_emit
vibe dc_tb
if t >= 4096 dd_cslow
set ins t
shl ins 10
or ins 0x39000380
vibe dc_emit
or ins rv
push code pc ins
slide e_next
vibe dd_cslow
do e_index
vibe dd_base
do e_cbase
set ins 0xB8205800
if bk = 1 dd_row
set ins 0x38204800
vibe dd_row
set t ri
shl t 16
or ins t
or ins 0x160
or ins rv
push code pc ins
slide e_next
vibe dr_old
set lastbase 0xFFFFFFFF
set t ak
set u av
set ak ik
set av iv
set lr 10
do e_load
set bdr 10
set bdl bn
set bdc 2
do e_bound
set eb bat
do e_base
set ak t
set av u
set lr 9
do e_load
if bk = 1 dr_row
push code pc 0x382A4969
slide e_next
vibe dr_row
push code pc 0xB82A5969
slide e_next
vibe w_push
if ntok != 4 wrongparts
set ti 1
do getblock
set ti 2
do getslot
set atv sa
set ti 3
do getarg
if hk = 22 pu_load
if bk != 2 nottape
vibe pu_load
set pr 10
set po atv
do e_ldr
if hk = 22 pu_bound
set bdr 10
set bdl bn
set bdc 8
do e_bound
push code pc 0x1100114C
set bdr 12
do e_bound
slide pu_base
vibe pu_bound
set bdr 10
set bdl bn
set bdc 2
do e_bound
vibe pu_base
set eb bat
do e_base
set lr 9
do e_load
if hk = 22 pu_one
push code pc 0x8B2A416B
push code pc 0xB9000169
set pr 12
set po atv
do e_str
slide e_next
vibe pu_one
if bk = 1 pu_row
push code pc 0x382A4969
slide pu_next
vibe pu_row
push code pc 0xB82A5969
vibe pu_next
push code pc 0x1100054A
set pr 10
set po atv
do e_str
slide e_next
vibe w_if
if ntok != 5 wrongparts
grab fs tokS 2
grab fl tokL 2
do find
if fi < 44 badcompare
if fi > 49 badcompare
sub fi 44
grab bc condc fi
set ti 1
do getarg
set ik ak
set iv av
set ti 3
do getarg
set jk ak
set jv av
set ra 9
if ik = 0 if_aload
set po iv
do e_slotreg
if rr = 0 if_aload
set ra rr
slide if_b
vibe if_aload
set ak ik
set av iv
set lr 9
do e_load
vibe if_b
if jk = 1 if_bslot
if jv != 0 if_nz
if bc <= 1 if_cbz
vibe if_nz
if jv >= 4096 if_bload
set ins jv
shl ins 10
or ins 0x7100001F
set t ra
shl t 5
or ins t
push code pc ins
slide if_br
vibe if_bslot
set po jv
do e_slotreg
if rr = 0 if_bload
set rb rr
slide if_cmp
vibe if_bload
set ak jk
set av jv
set lr 10
do e_load
set rb 10
vibe if_cmp
set ins rb
shl ins 16
or ins 0x6B00001F
set t ra
shl t 5
or ins t
push code pc ins
vibe if_br
set ti 4
grab fa tokS ti
grab fb tokL ti
do e_flow
set fk 1
do e_fix
set ins bc
or ins 0x54000000
push code pc ins
slide e_next
vibe if_cbz
set ti 4
grab fa tokS ti
grab fb tokL ti
do e_flow
set fk 1
do e_fix
set ins bc
shl ins 24
add ins 0x34000000
or ins ra
push code pc ins
slide e_next
vibe w_pick
if ntok != 6 wrongparts
grab fs tokS 4
grab fl tokL 4
do find
if fi < 44 badcompare
if fi > 49 badcompare
sub fi 44
grab bc condc fi
set ti 3
do getarg
set ik ak
set iv av
set ti 5
do getarg
set jk ak
set jv av
if pkpc != pc pk_cmp
if pki != ik pk_cmp
if pkiv != iv pk_cmp
if pkj != jk pk_cmp
if pkjv != jv pk_cmp
if pki = 0 pk_c2
if pkd = iv pk_cmp
vibe pk_c2
if pkj = 0 pk_skip
if pkd = jv pk_cmp
slide pk_skip
vibe pk_cmp
do e_cmp
vibe pk_skip
set ti 2
do getarg
set rx 10
if ak = 0 pk_xload
set po av
do e_slotreg
if rr = 0 pk_xload
set rx rr
slide pk_dst
vibe pk_xload
set lr 10
do e_load
vibe pk_dst
set ti 1
do getslot
set dst sa
do e_killck
set po dst
do e_slotreg
set rd rr
if rr != 0 pk_go
set rd 9
set pr 9
set po dst
do e_ldr
vibe pk_go
set ins rd
shl ins 16
or ins 0x1A800000
set t bc
shl t 12
or ins t
set t rx
shl t 5
or ins t
or ins rd
push code pc ins
if rd = 9 pk_store
vibe pk_mark
set pkpc pc
set pki ik
set pkiv iv
set pkj jk
set pkjv jv
set pkd dst
slide e_next
vibe pk_store
set pr 9
set po dst
do e_str
slide pk_mark
vibe e_cmp
set ra 9
if ik = 0 ec_aload
set po iv
do e_slotreg
if rr = 0 ec_aload
set ra rr
slide ec_b
vibe ec_aload
set ak ik
set av iv
set lr 9
do e_load
vibe ec_b
if jk = 1 ec_bslot
if jv >= 4096 ec_bload
set ins jv
shl ins 10
or ins 0x7100001F
set t ra
shl t 5
or ins t
push code pc ins
done
vibe ec_bslot
set po jv
do e_slotreg
if rr = 0 ec_bload
set rb rr
slide ec_cmp
vibe ec_bload
set ak jk
set av jv
set lr 10
do e_load
set rb 10
vibe ec_cmp
set ins rb
shl ins 16
or ins 0x6B00001F
set t ra
shl t 5
or ins t
push code pc ins
done
vibe w_ink
if ntok != 3 wrongparts
set ti 1
do gettape
set ti 2
do getslot
set atv sa
set lt0 lp
do e_lit
set pr 10
set po atv
do e_ldr
set bdr 10
set bdl tn
set bdc 8
do e_bound
set nr 13
set nv tl
do e_num
push code pc 0xB0D014C
set bdr 12
set bdl tn
do e_bound
set eb tat
do e_base
push code pc 0x8B2A416B
set fa lt0
set ar 14
do e_adr
push code pc 0x384015CF
push code pc 0x3800156F
push code pc 0x710005AD
push code pc 0x54FFFFA1
set pr 12
set po atv
do e_str
slide e_next
vibe w_num
if ntok != 4 wrongparts
set ti 1
do gettape
set ti 2
do getslot
set atv sa
set ti 3
do getarg
set pr 10
set po atv
do e_ldr
set bdr 10
set bdl tn
set bdc 8
do e_bound
set lr 9
do e_load
push code pc 0x2A0903ED
push code pc 0x5280000E
push code pc 0x52800150
push code pc 0x110005CE
push code pc 0x1AD009AD
push code pc 0x35FFFFCD
push code pc 0xB0E014C
set bdr 12
set bdl tn
set bdc 8
do e_bound
set eb tat
do e_base
push code pc 0x2A0C03F1
push code pc 0x2A0903ED
push code pc 0x5100058C
push code pc 0x1AD009AF
push code pc 0x1B10B5EE
push code pc 0x1100C1CE
push code pc 0x382C496E
push code pc 0x2A0F03ED
push code pc 0x35FFFF4D
set pr 17
set po atv
do e_str
slide e_next
vibe w_spill
if ntok != 3 wrongparts
slide io_go
vibe w_yell
if ntok != 3 wrongparts
slide io_go
vibe w_peep
if ntok != 4 wrongparts
vibe io_go
set ti 1
do gettape
set ti 2
do getarg
set lr 10
do e_load
set bdr 10
set bdl tn
set bdc 8
do e_bound
set eb tat
do e_base
if hk = 28 io_peep
set ins 0xD2800020
if hk != 100 io_fd
set ins 0xD2800040
vibe io_fd
push code pc ins
push code pc 0xAA0B03E1
push code pc 0x2A0A03E2
set sn 4
do e_sys
slide e_next
vibe io_peep
push code pc 0xD2800000
push code pc 0xAA0B03E1
push code pc 0x2A0A03E2
set ti 3
do getslot
set sn 3
do e_sys
push code pc 0x9A8023E0
set pr 0
set po sa
do e_str
slide e_next
vibe w_nap
if ntok != 2 wrongparts
set ti 1
do getarg
set lr 10
do e_load
push code pc 0xD2800000
push code pc 0xD2800001
push code pc 0x2A0A03E2
set sn 230
do e_sys
slide e_next
vibe w_raw
if ntok != 1 wrongparts
push code pc 0xD2800000
push code pc 0xD28E8261
push code pc 0xF2A80901
push code pc 0x91002382
push code pc 0xD28006D0
push code pc 0xD4001001
push code pc 0xF9400789
push code pc 0xF9002B89
push code pc 0xF9400B89
push code pc 0xF9002F89
push code pc 0xF9400F89
push code pc 0xF9003389
push code pc 0xF9401389
push code pc 0xF9003789
push code pc 0xF9401789
push code pc 0xF9003B89
push code pc 0xF9401B89
push code pc 0xF9003F89
push code pc 0xF9401F89
push code pc 0xF9004389
push code pc 0xF9402389
push code pc 0xF9004789
push code pc 0xF9402789
push code pc 0xF9004B89
push code pc 0xF9403789
push code pc 0xD280310A
push code pc 0x8A2A0129
push code pc 0xF9003789
push code pc 0x3902039F
push code pc 0x3902079F
push code pc 0xD2800000
push code pc 0xD28E8281
push code pc 0xF2B00901
push code pc 0x91014382
push code pc 0xD28006D0
push code pc 0xD4001001
push code pc 0x52800029
push code pc 0xB9000789
slide e_next
vibe w_seed
if ntok != 1 wrongparts
set fa lp
ink lit lp /dev/urandom\0
set ar 0
do e_adr
push code pc 0xD2800001
push code pc 0xD28000B0
push code pc 0xD4001001
push code pc 0x54000142
push code pc 0xAA0003E9
push code pc 0xAA0903E0
push code pc 0x91000381
push code pc 0xD2800082
push code pc 0xD2800070
push code pc 0xD4001001
push code pc 0xAA0903E0
push code pc 0xD28000D0
push code pc 0xD4001001
slide e_next
vibe w_roll
if ntok != 3 wrongparts
set ti 1
do getslot
set dst sa
set ti 2
do getarg
push code pc 0xB9400389
push code pc 0x528CC1AA
push code pc 0x72A0032A
push code pc 0x1B0A7D29
push code pc 0x529E6BEA
push code pc 0x72A78DCA
push code pc 0xB0A0129
push code pc 0xB9000389
push code pc 0x53087D29
set lr 10
do e_load
push code pc 0x1ACA092C
push code pc 0x1B0AA589
set pr 9
set po dst
do e_str
slide e_next
vibe w_do
if ntok != 2 wrongparts
push code pc 0xF9405B89
push code pc 0xEB2963FF
set bc 9
do e_btrap
push code pc 0xF81F0FFE
set ti 1
grab fa tokS ti
grab fb tokL ti
set fk 0
do e_fix
push code pc 0x94000000
push code pc 0xF84107FE
slide e_next
vibe w_done
if ntok != 1 wrongparts
push code pc 0xF9405789
push code pc 0xEB2963FF
set bc 2
do e_btrap
push code pc 0xD65F03C0
slide e_next
vibe w_arg
if ntok != 4 wrongparts
set ti 1
do gettape
set ti 2
do getarg
set ti 3
do getslot
set lr 10
do e_load
set eb tat
do e_base
set nr 17
set nv tn
sub nv 1
do e_num
push code pc 0xB940A38C
push code pc 0x5280000D
push code pc 0x6B0C015F
push code pc 0x54000162
push code pc 0xF9404F8E
push code pc 0xF86A59CE
push code pc 0x386D49CF
push code pc 0x340000CF
push code pc 0x6B1101BF
set bc 2
do e_btrap
push code pc 0x382D496F
push code pc 0x110005AD
push code pc 0x17FFFFFA
push code pc 0x382D497F
set pr 13
set po sa
do e_str
slide e_next
vibe w_slurp
if ntok != 4 wrongparts
set ti 1
do gettape
set ik tat
set iv tn
set ti 2
do gettape
set ti 3
do getslot
set eb tat
do e_base
push code pc 0xAA0B03EE
set nr 17
set nv tn
do e_num
push code pc 0x5280000C
push code pc 0x6B11019F
set bc 2
do e_btrap
push code pc 0x386C49CF
push code pc 0x3400006F
push code pc 0x1100058C
push code pc 0x17FFFFFB
set eb ik
do e_base
set nr 17
set nv iv
do e_num
push code pc 0xAA0E03E0
push code pc 0xD2800001
push code pc 0xD28000B0
push code pc 0xD4001001
push code pc 0x529FFFED
push code pc 0x72BFFFED
push code pc 0x54000362
push code pc 0xAA0003EC
push code pc 0x5280000D
push code pc 0x6B1101BF
push code pc 0x54000142
push code pc 0xAA0C03E0
push code pc 0x8B2D4161
push code pc 0x4B0D0222
push code pc 0xD2800070
push code pc 0xD4001001
push code pc 0x540001C2
push code pc 0xB40001A0
push code pc 0xB0001AD
push code pc 0x17FFFFF6
push code pc 0xD10043FF
push code pc 0xAA0C03E0
push code pc 0x910003E1
push code pc 0xD2800022
push code pc 0xD2800070
push code pc 0xD4001001
push code pc 0x910043FF
push code pc 0x54000062
push code pc 0xB4000040
set bc 14
do e_btrap
push code pc 0xAA0C03E0
push code pc 0xD28000D0
push code pc 0xD4001001
set pr 13
set po sa
do e_str
slide e_next
vibe w_dump
if ntok != 5 wrongparts
set ti 1
do gettape
set ik tat
set iv tn
set ti 2
do getarg
set ti 3
do gettape
set ti 4
do getslot
set lr 10
do e_load
set bdr 10
set bdl iv
set bdc 8
do e_bound
set eb tat
do e_base
push code pc 0xAA0B03EE
set nr 17
set nv tn
do e_num
push code pc 0x5280000C
push code pc 0x6B11019F
set bc 2
do e_btrap
push code pc 0x386C49CF
push code pc 0x3400006F
push code pc 0x1100058C
push code pc 0x17FFFFFB
set eb ik
do e_base
push code pc 0xAA0E03E0
push code pc 0xD2800150
push code pc 0xD4001001
push code pc 0xAA0E03E0
push code pc 0xD280C021
push code pc 0xD2803DA2
push code pc 0xD28000B0
push code pc 0xD4001001
push code pc 0x5280000D
push code pc 0x54000162
push code pc 0xAA0003EC
push code pc 0xAA0B03E1
push code pc 0x2A0A03E2
push code pc 0xD2800090
push code pc 0xD4001001
push code pc 0x6B0A001F
push code pc 0x1A9F17ED
push code pc 0xAA0C03E0
push code pc 0xD28000D0
push code pc 0xD4001001
set pr 13
set po sa
do e_str
slide e_next
vibe w_copy
if ntok != 6 wrongparts
set ti 1
do gettape
set ik tat
set iv tn
set ti 2
do getslot
set atv sa
set ti 3
do gettape
set ti 4
do getarg
set t ak
set u av
set ti 5
do getarg
set pr 10
set po atv
do e_ldr
set x ak
set y av
set ak t
set av u
set lr 12
do e_load
set ak x
set av y
set lr 13
do e_load
set bdc 8
set bdr 10
set bdl iv
do e_bound
set bdr 12
set bdl tn
do e_bound
set bdr 13
set bdl iv
do e_bound
push code pc 0xB0D014E
set bdr 14
set bdl iv
do e_bound
push code pc 0xB0D018F
set bdr 15
set bdl tn
do e_bound
set eb tat
do e_base
push code pc 0x8B2C4170
set eb ik
do e_base
push code pc 0x8B2A416B
push code pc 0x340000AD
push code pc 0x3840160F
push code pc 0x3800156F
push code pc 0x710005AD
push code pc 0x54FFFFA1
set pr 14
set po atv
do e_str
slide e_next
vibe w_amp
if ntok != 1 wrongparts
set nr 11
set nv audio
do e_num
push code pc 0x8B0B0393
push code pc 0x14000002
push code pc 0xD65F03C0
push code pc 0x10FFFFE1
vibe am_align
set t lp
and t 7
if t = 0 am_fmt
push lit lp 0
slide am_align
vibe am_fmt
set fa lp
pack lit lp 0
pack lit lp 0x40D58880
pack lit lp 0x6C70636D
pack lit lp 12
pack lit lp 2
pack lit lp 1
pack lit lp 2
pack lit lp 1
pack lit lp 16
pack lit lp 0
set ar 0
do e_adr
push code pc 0xD2800002
push code pc 0xD2800003
push code pc 0xD2800004
push code pc 0xD2800005
push code pc 0x9100A266
push code pc 0xF9400270
push code pc 0xD63F0200
push code pc 0xF9401660
push code pc 0xD2900001
push code pc 0x9100C262
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xF9401660
push code pc 0xD2900001
push code pc 0x9100E262
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xF9401660
push code pc 0xD2800001
push code pc 0xF9400A70
push code pc 0xD63F0200
slide e_next
vibe w_bump
if ntok != 3 wrongparts
if audiof = 0 needamp
set ti 1
do gettape
set ti 2
do getarg
set lr 10
do e_load
set bdr 10
set bdl tn
set bdc 8
do e_bound
set bdl 32768
do e_bound
push code pc 0x2A0A03F4
set eb tat
do e_base
push code pc 0xAA0B03F5
set nr 11
set nv audio
do e_num
push code pc 0x8B0B0393
push code pc 0xF9401669
push code pc 0xB4000369
push code pc 0xAA0903E0
push code pc 0xF9400E70
push code pc 0xD63F0200
push code pc 0xB9404269
push code pc 0x5280002A
push code pc 0x4A0A0129
push code pc 0x12000129
push code pc 0xB9004269
push code pc 0x9100C26A
push code pc 0xF8695956
push code pc 0xB4000216
push code pc 0xF94006CC
push code pc 0x2A1403ED
push code pc 0xAA1503EE
push code pc 0x340000AD
push code pc 0x384015CF
push code pc 0x3800158F
push code pc 0x710005AD
push code pc 0x54FFFFA1
push code pc 0xB90012D4
push code pc 0xF9401660
push code pc 0xAA1603E1
push code pc 0xD2800002
push code pc 0xD2800003
push code pc 0xF9401270
push code pc 0xD63F0200
slide e_next
vibe w_window
if ntok != 3 wrongparts
set nr 11
set nv wbase
do e_num
push code pc 0x8B0B0393
push code pc 0xF9400E70
push code pc 0xD63F0200
push code pc 0xAA0003F9
set fa lp
ink lit lp NSApplication\0
set ar 0
do e_adr
push code pc 0xF9400270
push code pc 0xD63F0200
push code pc 0xAA0003F4
set fa lp
ink lit lp sharedApplication\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1403E0
push code pc 0xF9400A70
push code pc 0xD63F0200
push code pc 0xAA0003F5
push code pc 0xF9002E75
set fa lp
ink lit lp setActivationPolicy:\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1503E0
push code pc 0xD2800002
push code pc 0xF9400A70
push code pc 0xD63F0200
set fa lp
ink lit lp NSWindow\0
set ar 0
do e_adr
push code pc 0xF9400270
push code pc 0xD63F0200
push code pc 0xAA0003F4
set fa lp
ink lit lp alloc\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1403E0
push code pc 0xF9400A70
push code pc 0xD63F0200
push code pc 0xAA0003F4
set fa lp
ink lit lp initWithContentRect:styleMask:backing:defer:\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1403E0
push code pc 0x52800F09
push code pc 0x1E620120
push code pc 0x1E620121
set ins winw
shl ins 5
or ins 0xD2800009
push code pc ins
push code pc 0x1E620122
set ins winh
shl ins 5
or ins 0xD2800009
push code pc ins
push code pc 0x1E620123
push code pc 0xD28000E2
push code pc 0xD2800043
push code pc 0xD2800004
push code pc 0xF9400A70
push code pc 0xD63F0200
push code pc 0xAA0003F6
push code pc 0xF9003276
set fa lp
ink lit lp setReleasedWhenClosed:\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1603E0
push code pc 0xD2800002
push code pc 0xF9400A70
push code pc 0xD63F0200
set fa lp
ink lit lp NSString\0
set ar 0
do e_adr
push code pc 0xF9400270
push code pc 0xD63F0200
push code pc 0xAA0003F4
set fa lp
ink lit lp stringWithUTF8String:\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1403E0
set fa lp
do e_lit
push lit lp 0
set ar 2
do e_adr
push code pc 0xF9400A70
push code pc 0xD63F0200
push code pc 0xAA0003F7
set fa lp
ink lit lp setTitle:\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1603E0
push code pc 0xAA1703E2
push code pc 0xF9400A70
push code pc 0xD63F0200
set fa lp
ink lit lp contentView\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1603E0
push code pc 0xF9400A70
push code pc 0xD63F0200
push code pc 0xAA0003F4
set fa lp
ink lit lp setWantsLayer:\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1403E0
push code pc 0xD2800022
push code pc 0xF9400A70
push code pc 0xD63F0200
set fa lp
ink lit lp layer\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1403E0
push code pc 0xF9400A70
push code pc 0xD63F0200
push code pc 0xAA0003F8
push code pc 0xF9003678
set fa lp
ink lit lp NSString\0
set ar 0
do e_adr
push code pc 0xF9400270
push code pc 0xD63F0200
push code pc 0xAA0003F4
set fa lp
ink lit lp stringWithUTF8String:\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1403E0
set fa lp
ink lit lp nearest\0
set ar 2
do e_adr
push code pc 0xF9400A70
push code pc 0xD63F0200
push code pc 0xAA0003F7
set fa lp
ink lit lp setMagnificationFilter:\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1803E0
push code pc 0xAA1703E2
push code pc 0xF9400A70
push code pc 0xD63F0200
set fa lp
ink lit lp center\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1603E0
push code pc 0xF9400A70
push code pc 0xD63F0200
set fa lp
ink lit lp makeKeyAndOrderFront:\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1603E0
push code pc 0xD2800002
push code pc 0xF9400A70
push code pc 0xD63F0200
set fa lp
ink lit lp finishLaunching\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1503E0
push code pc 0xF9400A70
push code pc 0xD63F0200
set fa lp
ink lit lp activateIgnoringOtherApps:\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1503E0
push code pc 0xD2800022
push code pc 0xF9400A70
push code pc 0xD63F0200
push code pc 0xF9401670
push code pc 0xD63F0200
push code pc 0xF9003A60
push code pc 0xF9402A69
push code pc 0xF9400129
push code pc 0xF9003E69
set fa lp
ink lit lp NSDate\0
set ar 0
do e_adr
push code pc 0xF9400270
push code pc 0xD63F0200
push code pc 0xAA0003F4
set fa lp
ink lit lp distantPast\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1403E0
push code pc 0xF9400A70
push code pc 0xD63F0200
push code pc 0xF9004260
set ins winw
shl ins 5
or ins 0xD2800009
push code pc ins
push code pc 0xB9008A69
set ins winh
shl ins 5
or ins 0xD2800009
push code pc ins
push code pc 0xB9008E69
push code pc 0xAA1903E0
push code pc 0xF9401270
push code pc 0xD63F0200
slide e_next
vibe w_paint
if ntok != 2 wrongparts
if winf = 0 needwindow
set ti 1
do getpixels
set pbytes winw
mul pbytes winh
mul pbytes 4
if tn < pbytes painttoosmall
set eb tat
do e_base
push code pc 0xAA0B03F9
set nr 11
set nv wbase
do e_num
push code pc 0x8B0B0393
push code pc 0xF9403669
push code pc 0xB40006E9
push code pc 0xF9400E70
push code pc 0xD63F0200
push code pc 0xAA0003F5
push code pc 0xD2800000
push code pc 0xAA1903E1
set ins pbytes
and ins 0xFFFF
shl ins 5
or ins 0xD2800002
push code pc ins
set ins pbytes
shr ins 16
shl ins 5
or ins 0xF2A00002
push code pc ins
push code pc 0xD2800003
push code pc 0xF9401A70
push code pc 0xD63F0200
push code pc 0xAA0003FA
push code pc 0xD10043FF
push code pc 0xF90003FF
push code pc 0xF90007FF
set ins winw
shl ins 5
or ins 0xD2800000
push code pc ins
set ins winh
shl ins 5
or ins 0xD2800001
push code pc ins
push code pc 0xD2800102
push code pc 0xD2800403
set ins winw
shl ins 2
shl ins 5
or ins 0xD2800004
push code pc ins
push code pc 0xF9403A65
push code pc 0xD28000A6
push code pc 0xAA1A03E7
push code pc 0xF9401E70
push code pc 0xD63F0200
push code pc 0x910043FF
push code pc 0xAA0003FB
set fa lp
ink lit lp setContents:\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xF9403660
push code pc 0xAA1B03E2
push code pc 0xF9400A70
push code pc 0xD63F0200
set fa lp
ink lit lp CATransaction\0
set ar 0
do e_adr
push code pc 0xF9400270
push code pc 0xD63F0200
push code pc 0xAA0003F4
set fa lp
ink lit lp flush\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1403E0
push code pc 0xF9400A70
push code pc 0xD63F0200
push code pc 0xAA1B03E0
push code pc 0xF9402270
push code pc 0xD63F0200
push code pc 0xAA1A03E0
push code pc 0xF9402670
push code pc 0xD63F0200
push code pc 0xAA1503E0
push code pc 0xF9401270
push code pc 0xD63F0200
slide e_next
vibe w_feel
if ntok != 4 wrongparts
if winf = 0 needwindow
set ti 1
do getslot
set fe1 sa
set ti 2
do getslot
set fe2 sa
set ti 3
do getslot
set fe3 sa
set nr 11
set nv wbase
do e_num
push code pc 0x8B0B0393
push code pc 0x52800018
push code pc 0x52800019
push code pc 0x5280001A
push code pc 0xF9402E69
set scJump1 pc
push code pc 0xB4000D29
push code pc 0xF9400E70
push code pc 0xD63F0200
push code pc 0xAA0003FB
set fa lp
ink lit lp nextEventMatchingMask:untilDate:inMode:dequeue:\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xF9402E60
push code pc 0x92800002
push code pc 0xF9404263
push code pc 0xF9403E64
push code pc 0xD2800025
push code pc 0xF9400A70
push code pc 0xD63F0200
push code pc 0xAA0003F4
set scJump2 pc
push code pc 0xB4000994
set fa lp
ink lit lp type\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1403E0
push code pc 0xF9400A70
push code pc 0xD63F0200
push code pc 0xAA0003F5
if sceneOn = 0 feel_keys
set scLength pc
do sc_deltas
sub scLength pc scLength
shl scLength 5
add ins scLength 0xB4000D29
drop code scJump1 ins
add ins scLength 0xB4000994
drop code scJump2 ins
vibe feel_keys
push code pc 0x71002ABF
push code pc 0x540004A0
push code pc 0x71002EBF
push code pc 0x54000420
set fa lp
ink lit lp sendEvent:\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xF9402E60
push code pc 0xAA1403E2
push code pc 0xF9400A70
push code pc 0xD63F0200
push code pc 0x528000B8
push code pc 0x71001ABF
push code pc 0x54000061
push code pc 0x528000D8
push code pc 0x14000008
push code pc 0x710006BF
push code pc 0x540000A0
push code pc 0x71000ABF
push code pc 0x54000721
push code pc 0x52800078
push code pc 0x14000002
push code pc 0x52800058
set fa lp
ink lit lp locationInWindow\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1403E0
push code pc 0xF9400A70
push code pc 0xD63F0200
push code pc 0x1E780019
push code pc 0x1E780029
push code pc 0xB9408E7A
push code pc 0x4B09035A
push code pc 0x1400002A
push code pc 0x52800098
push code pc 0x14000002
push code pc 0x52800038
set fa lp
ink lit lp charactersIgnoringModifiers\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1403E0
push code pc 0xF9400A70
push code pc 0xD63F0200
push code pc 0xAA0003F6
set fa lp
ink lit lp length\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1603E0
push code pc 0xF9400A70
push code pc 0xD63F0200
push code pc 0xB4000160
set fa lp
ink lit lp characterAtIndex:\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xAA1603E0
push code pc 0xD2800002
push code pc 0xF9400A70
push code pc 0xD63F0200
push code pc 0x2A0003F9
push code pc 0x1400000D
push code pc 0x528000B8
push code pc 0x1400000B
set fa lp
ink lit lp isVisible\0
set ar 0
do e_adr
push code pc 0xF9400670
push code pc 0xD63F0200
push code pc 0xAA0003E1
push code pc 0xF9403260
push code pc 0xF9400A70
push code pc 0xD63F0200
push code pc 0x72001C1F
push code pc 0x54000041
push code pc 0x52800138
push code pc 0xAA1B03E0
push code pc 0xF9401270
push code pc 0xD63F0200
set pr 24
set po fe1
do e_str
set pr 25
set po fe2
do e_str
set pr 26
set po fe3
do e_str
slide e_next
vibe uleb
set ub uv
and ub 0x7F
shr uv 7
if uv = 0 ul_last
or ub 0x80
push out op ub
slide uleb
vibe ul_last
push out op ub
done
-- Windows on x86-64: a PE program, bytes written directly, system calls through kernel32
vibe win_main
set vc 1
if elf = 0 wm_vibe
set vc 2
vibe wm_vibe
do vibe_start
drop cmovs 0 68
drop cmovs 1 69
drop cmovs 2 66
drop cmovs 3 67
drop cmovs 4 71
drop cmovs 5 70
if meterBase = 0 wx_start
do prove_entries
if nl > 4094 toomany
set meterCount nl
mul meterBytes nl 4
add meterBytes 8
vibe wx_start
set wwin dataend
add wwin 15
and wwin 0xFFFFFFF0
set t winw
mul t winh
mul t 4
add t 352
add t 65536
set wend wwin
add wend t
set wpix winw
mul wpix winh
set wneg 0
sub wneg winh
set wbuf wpix
mul wbuf 4
add wbuf wwin
add wbuf 352
set p 0
set lineno 0
set lp 0
set xn 0
set nf 0
set nl 0
set htab 1
do labclear
push xc xn 0x4C
push xc xn 0x8D
push xc xn 0x3D
set fk 3
set fa 0
set fb 0
do xw_fix
pack xc xn 0
if elf = 0 wx_next
push xc xn 0x48
push xc xn 0x8B
push xc xn 0x04
push xc xn 0x24
push xc xn 0x41
push xc xn 0x89
push xc xn 0x87
push xc xn 0xA0
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x48
push xc xn 0x8D
push xc xn 0x44
push xc xn 0x24
push xc xn 0x08
push xc xn 0x49
push xc xn 0x89
push xc xn 0x87
push xc xn 0x98
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
if elf = 0 wx_noshare
if shareEnd <= shareStart wx_noshare
push xc xn 0x49
push xc xn 0x8D
push xc xn 0xBF
pack xc xn shareStart
push xc xn 0xBE
set t shareEnd
sub t shareStart
pack xc xn t
push xc xn 0xBA
push xc xn 0x3
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0x41
push xc xn 0xBA
push xc xn 0x31
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0x49
push xc xn 0xC7
push xc xn 0xC0
push xc xn 0xFF
push xc xn 0xFF
push xc xn 0xFF
push xc xn 0xFF
push xc xn 0x45
push xc xn 0x31
push xc xn 0xC9
push xc xn 0xB8
push xc xn 0x9
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0xF
push xc xn 0x5
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x8F
pack xc xn shareStart
push xc xn 0x48
push xc xn 0x39
push xc xn 0xC8
push xc xn 0x74
push xc xn 0xC
push xc xn 0xBF
push xc xn 0x47
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0xB8
push xc xn 0x3C
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0xF
push xc xn 0x5
vibe wx_noshare
vibe wx_next
if p >= size wx_end
do readline
set lxfd 1
set wxh 0xF5
if lineno < vnext wx_vt_skip
do vibe_tick
vibe wx_vt_skip
if rlcont = 1 wx_lc
drop lineCode lineno xn
vibe wx_lc
if ls = le wx_next
do headword
if hk = 0xFFFFFFFF unknownword
do split
if hk = 101 wx_next
if hk = 102 wx_next
if hk = 103 wx_next
if hk >= 104 wx_coreword
if hk = 54 wx_coreword
if hk = 55 wx_coreword
if nsq != 0 sqx_try
vibe sqx_no
if hk = 50 wx_math
if hk = 51 wx_abs
if hk = 52 wx_math
if hk = 53 wx_pick
if hk = 56 wx_root
if hk = 57 wx_unpack
if hk = 58 wx_meter
if hk >= 95 wx_ffi
if hk > 43 unknownword
if hk <= 2 wx_next
if elf = 0 wx_dispatch
if hk = 3 lx_yap
if hk = 28 lx_peep
if hk = 30 lx_raw
if hk >= 39 notlinux
vibe wx_dispatch
if hk = 3 wx_yap
if hk = 4 wx_dip
if hk = 5 wx_vibe
if hk = 6 wx_slide
if hk = 7 wx_set
if hk <= 18 wx_math
if hk = 19 wx_swap
if hk = 20 wx_grab
if hk = 21 wx_drop
if hk <= 23 wx_push
if hk = 24 wx_if
if hk = 25 wx_ink
if hk = 26 wx_num
if hk = 27 wx_spill
if hk = 28 wx_read
if hk = 29 wx_nap
if hk = 31 wx_seed
if hk = 32 wx_roll
if hk = 33 wx_do
if hk = 34 wx_done
if hk = 35 wx_arg
if hk = 36 wx_slurp
if hk = 37 wx_dump
if hk = 38 wx_copy
if hk = 39 wx_amp
if hk = 40 wx_bump
if hk = 41 wx_window
if hk = 42 wx_paint
if hk = 43 wx_feel
slide notwin
vibe wx_yap
set wlit lp
do e_lit
push lit lp 10
set wlen tl
add wlen 1
push xc xn 0x48
push xc xn 0x89
push xc xn 0xE3
push xc xn 0x48
push xc xn 0x83
push xc xn 0xE4
push xc xn 0xF0
push xc xn 0x48
push xc xn 0x81
push xc xn 0xEC
pack xc xn 64
push xc xn 0x48
push xc xn 0xC7
push xc xn 0xC1
push xc xn 0xF5
push xc xn 0xFF
push xc xn 0xFF
push xc xn 0xFF
set xk 0
do xw_call
push xc xn 0x48
push xc xn 0x89
push xc xn 0xC1
push xc xn 0x48
push xc xn 0x8D
push xc xn 0x15
set fa wlit
do xw_lit
push xc xn 0x41
push xc xn 0xB8
pack xc xn wlen
push xc xn 0x4C
push xc xn 0x8D
push xc xn 0x4C
push xc xn 0x24
push xc xn 0x30
push xc xn 0x48
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x20
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
set xk 1
do xw_call
push xc xn 0x48
push xc xn 0x89
push xc xn 0xDC
slide wx_next
vibe wx_dip
if ntok > 2 wrongparts
set dv 0
if ntok = 1 wx_dipgo
grab ds tokS 1
grab dl tokL 1
do decnum
if dok = 0 dipcode
if dv > 255 dipcode
vibe wx_dipgo
if elf = 1 lx_dip
push xc xn 0x48
push xc xn 0x89
push xc xn 0xE3
push xc xn 0x48
push xc xn 0x83
push xc xn 0xE4
push xc xn 0xF0
push xc xn 0x48
push xc xn 0x81
push xc xn 0xEC
pack xc xn 64
push xc xn 0xB9
pack xc xn dv
set xk 2
do xw_call
slide wx_next
vibe wx_vibe
if ntok != 2 wrongparts
grab lbS tokS 1
grab lbL tokL 1
do looklabel
if li != 0xFFFFFFFF vibetwice
drop labS nl lbS
drop labL nl lbL
drop labP nl xn
set hS lbS
set hL lbL
set hv nl
add hv 1
set htab 1
do hput
if meterBase = 0 wx_label_end
mul t nl 4
add t meterBase
add t 8
push xc xn 0x41
push xc xn 0xFF
push xc xn 0x87
pack xc xn t
vibe wx_label_end
add nl 1
slide wx_next
vibe wx_slide
if ntok != 2 wrongparts
push xc xn 0xE9
set ti 1
do xw_jlabel
slide wx_next
vibe wx_set
if ntok != 3 wrongparts
set ti 1
do getslot
set dst sa
set ti 2
do getarg
set xr 0
do xw_load
set xr 0
set xo dst
do xw_store
slide wx_next
vibe wx_abs
if ntok != 2 wrongparts
set ti 1
do getslot
set dst sa
set ak 1
set av dst
set xr 0
do xw_load
push xc xn 0x99
push xc xn 0x31
push xc xn 0xD0
push xc xn 0x29
push xc xn 0xD0
slide xm_store
vibe wx_root
if ntok != 3 wrongparts
set ti 1
do getslot
set dst sa
set ti 2
do getarg
set xr 0
do xw_load
push xc xn 0xF2
push xc xn 0x48
push xc xn 0x0F
push xc xn 0x2A
push xc xn 0xC0
push xc xn 0xF2
push xc xn 0x0F
push xc xn 0x51
push xc xn 0xC0
push xc xn 0xF2
push xc xn 0x0F
push xc xn 0x2C
push xc xn 0xC0
slide xm_store
vibe wx_pick
if ntok != 6 wrongparts
grab fs tokS 4
grab fl tokL 4
do find
if fi < 44 badcompare
if fi > 49 badcompare
sub fi 44
grab xcc cmovs fi
set ti 3
do getarg
set xr 0
do xw_load
set ti 5
do getarg
set xr 1
do xw_load
push xc xn 0x39
push xc xn 0xC8
set ti 1
do getslot
set dst sa
set ak 1
set av dst
set xr 0
do xw_load
set ti 2
do getarg
set xr 1
do xw_load
push xc xn 0x0F
push xc xn xcc
push xc xn 0xC1
slide xm_store
vibe wx_unpack
if ntok != 4 wrongparts
set ti 1
do getslot
set dst sa
set ti 2
do gettape
if tn < 4 idxpast
set ti 3
do getarg
set xr 1
do xw_load
set xr 1
sub xl tn 4
set xcc 135
do xw_cmp
set eb tat
do xw_lea
push xc xn 0x8B
push xc xn 0x04
push xc xn 0x0A
slide xm_store
vibe wx_meter
if ntok != 3 wrongparts
set ti 1
do gettape
if tn < meterBytes idxpast
set ti 2
do getslot
set dst sa
set ak 1
set av dst
set xr 0
do xw_load
set xr 0
sub xl tn meterBytes
set xcc 135
do xw_cmp
push xc xn 0x49
push xc xn 0x8D
push xc xn 0xB7
pack xc xn meterBase
push xc xn 0xC7
push xc xn 0x06
pack xc xn meterHash
push xc xn 0xC7
push xc xn 0x46
push xc xn 0x04
pack xc xn meterCount
push xc xn 0x49
push xc xn 0x8D
push xc xn 0xBF
pack xc xn tat
push xc xn 0x48
push xc xn 0x01
push xc xn 0xC7
push xc xn 0xB9
pack xc xn meterBytes
push xc xn 0x01
push xc xn 0xC8
push xc xn 0xF3
push xc xn 0xA4
slide xm_store
vibe wx_read
if ntok != 4 wrongparts
set ti 1
do gettape
set ti 2
do getarg
set xr 0
do xw_load
set xr 0
set xl tn
set xcc 135
do xw_cmp
push xc xn 0x41
push xc xn 0x89
push xc xn 0xC4
push xc xn 0x48
push xc xn 0x89
push xc xn 0xE3
push xc xn 0x48
push xc xn 0x83
push xc xn 0xE4
push xc xn 0xF0
push xc xn 0x48
push xc xn 0x83
push xc xn 0xEC
push xc xn 0x40
push xc xn 0xB9
pack xc xn 0xFFFFFFF6
set xk 0
do xw_call
push xc xn 0x48
push xc xn 0x89
push xc xn 0xC1
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x97
pack xc xn tat
push xc xn 0x45
push xc xn 0x89
push xc xn 0xE0
push xc xn 0x4C
push xc xn 0x8D
push xc xn 0x4C
push xc xn 0x24
push xc xn 0x30
push xc xn 0x48
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x20
pack xc xn 0
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x30
pack xc xn 0
set xk 4
do xw_call
push xc xn 0x8B
push xc xn 0x44
push xc xn 0x24
push xc xn 0x30
push xc xn 0x48
push xc xn 0x89
push xc xn 0xDC
set ti 3
do getslot
set dst sa
slide xm_store
vibe wx_math
if ntok = 5 wx_madd
if ntok = 3 wx_short
if ntok != 4 wrongparts
set ti 1
do getslot
set dst sa
set ti 2
do getarg
set xr 0
do xw_load
set ti 3
slide wx_second
vibe wx_madd
if hk != 10 wrongparts
set ti 1
do getslot
set dst sa
set ti 2
do getarg
set xr 0
do xw_load
set ti 3
do getarg
set xr 1
do xw_load
push xc xn 0xF
push xc xn 0xAF
push xc xn 0xC1
set ti 4
do getarg
set xr 1
do xw_load
push xc xn 0x1
push xc xn 0xC8
slide xm_store
vibe wx_short
set ti 1
do getslot
set dst sa
set ak 1
set av dst
set xr 0
do xw_load
set ti 2
vibe wx_second
do getarg
set xr 1
do xw_load
if hk = 50 xm_sar
if hk = 52 xm_signed
if hk = 8 xm_8
if hk = 9 xm_9
if hk = 10 xm_10
if hk = 11 xm_11
if hk = 12 xm_12
if hk = 13 xm_13
if hk = 14 xm_14
if hk = 15 xm_15
if hk = 16 xm_16
if hk = 17 xm_17
if hk = 18 xm_18
vibe xm_sar
push xc xn 0xD3
push xc xn 0xF8
slide xm_store
vibe xm_signed
push xc xn 0x85
push xc xn 0xC9
push xc xn 0x74
push xc xn 0x0E
push xc xn 0x83
push xc xn 0xF9
push xc xn 0xFF
push xc xn 0x74
push xc xn 0x05
push xc xn 0x99
push xc xn 0xF7
push xc xn 0xF9
push xc xn 0xEB
push xc xn 0x06
push xc xn 0xF7
push xc xn 0xD8
push xc xn 0xEB
push xc xn 0x02
push xc xn 0x31
push xc xn 0xC0
slide xm_store
vibe xm_8
push xc xn 0x1
push xc xn 0xC8
slide xm_store
vibe xm_9
push xc xn 0x29
push xc xn 0xC8
slide xm_store
vibe xm_10
push xc xn 0xF
push xc xn 0xAF
push xc xn 0xC1
slide xm_store
vibe xm_11
push xc xn 0x85
push xc xn 0xC9
push xc xn 0x74
push xc xn 0x6
push xc xn 0x31
push xc xn 0xD2
push xc xn 0xF7
push xc xn 0xF1
push xc xn 0xEB
push xc xn 0x2
push xc xn 0x31
push xc xn 0xC0
slide xm_store
vibe xm_12
push xc xn 0x85
push xc xn 0xC9
push xc xn 0x74
push xc xn 0x6
push xc xn 0x31
push xc xn 0xD2
push xc xn 0xF7
push xc xn 0xF1
push xc xn 0x89
push xc xn 0xD0
slide xm_store
vibe xm_13
push xc xn 0x21
push xc xn 0xC8
slide xm_store
vibe xm_14
push xc xn 0x9
push xc xn 0xC8
slide xm_store
vibe xm_15
push xc xn 0x31
push xc xn 0xC8
slide xm_store
vibe xm_16
push xc xn 0xD3
push xc xn 0xE0
slide xm_store
vibe xm_17
push xc xn 0xD3
push xc xn 0xE8
slide xm_store
vibe xm_18
push xc xn 0xD3
push xc xn 0xC8
slide xm_store
vibe xm_store
set xr 0
set xo dst
do xw_store
slide wx_next
vibe sqx_try
if hk = 20 qx_tgrab
if hk = 21 qx_tdrop
if hk = 53 qx_tpick
if hk = 7 qx_t1
if hk = 8 qx_t1
if hk = 9 qx_t1
if hk = 10 qx_t1
if hk = 13 qx_t1
if hk = 14 qx_t1
if hk = 15 qx_t1
if hk = 16 qx_t1
if hk = 17 qx_t1
if hk = 50 qx_t1
if hk = 51 qx_t1
slide sqx_no
vibe qx_t1
if ntok < 2 sqx_no
set ti 1
do q_kind
if sqk = 0 sqx_no
set sqd sqa
if hk = 7 qx_set
if hk = 51 qx_abs
if hk = 16 qx_shift
if hk = 17 qx_shift
if hk = 50 qx_shift
slide qx_bin
vibe qx_ld
push xc xn 0xF3
push xc xn 0x41
push xc xn 0x0F
push xc xn 0x6F
set sqe sqs
shl sqe 3
or sqe 0x87
push xc xn sqe
pack xc xn sqt
done
vibe qx_st
push xc xn 0xF3
push xc xn 0x41
push xc xn 0x0F
push xc xn 0x7F
set sqe sqs
shl sqe 3
or sqe 0x87
push xc xn sqe
pack xc xn sqt
done
vibe qx_opnd
do q_kind
if sqk = 0 qx_obc
set sqt sqa
do qx_ld
done
vibe qx_obc
do getarg
set xr 0
do xw_load
push xc xn 0x66
push xc xn 0x0F
push xc xn 0x6E
set sqe sqs
shl sqe 3
or sqe 0xC0
push xc xn sqe
push xc xn 0x66
push xc xn 0x0F
push xc xn 0x70
or sqe sqs
push xc xn sqe
push xc xn 0
done
vibe qx_done
set sqs 0
set sqt sqd
do qx_st
slide wx_next
vibe qx_set
if ntok != 3 squadform
set ti 2
set sqs 0
do qx_opnd
slide qx_done
vibe qx_abs
if ntok != 2 squadform
set sqs 0
set sqt sqd
do qx_ld
push xc xn 0x66
push xc xn 0x0F
push xc xn 0x38
push xc xn 0x1E
push xc xn 0xC0
slide qx_done
vibe qx_shift
set sqt sqd
set ti 2
if ntok = 3 qx_samt
if ntok != 4 squadform
do q_kind
if sqk = 0 squadform
set sqt sqa
set ti 3
vibe qx_samt
set sqs 0
do qx_ld
do getarg
if ak != 0 squadform
if av > 31 squadform
set sqe 0xF0
if hk = 16 qx_semit
if av = 0 squadform
set sqe 0xE0
if hk = 50 qx_semit
set sqe 0xD0
vibe qx_semit
push xc xn 0x66
push xc xn 0x0F
push xc xn 0x72
push xc xn sqe
push xc xn av
slide qx_done
vibe qx_bin
if ntok = 3 qx_btwo
if ntok = 4 qx_bthree
if ntok != 5 squadform
if hk != 10 squadform
set ti 2
set sqs 0
do qx_opnd
set ti 3
set sqs 1
do qx_opnd
push xc xn 0x66
push xc xn 0x0F
push xc xn 0x38
push xc xn 0x40
push xc xn 0xC1
set ti 4
set sqs 1
do qx_opnd
push xc xn 0x66
push xc xn 0x0F
push xc xn 0xFE
push xc xn 0xC1
slide qx_done
vibe qx_btwo
set sqs 0
set sqt sqd
do qx_ld
set ti 2
set sqs 1
do qx_opnd
slide qx_bgo
vibe qx_bthree
set ti 2
set sqs 0
do qx_opnd
set ti 3
set sqs 1
do qx_opnd
vibe qx_bgo
push xc xn 0x66
push xc xn 0x0F
if hk != 10 qx_bop
push xc xn 0x38
push xc xn 0x40
slide qx_bmod
vibe qx_bop
set sqe 0xFE
if hk = 8 qx_bput
set sqe 0xFA
if hk = 9 qx_bput
set sqe 0xDB
if hk = 13 qx_bput
set sqe 0xEB
if hk = 14 qx_bput
set sqe 0xEF
if hk != 15 squadform
vibe qx_bput
push xc xn sqe
vibe qx_bmod
push xc xn 0xC1
slide qx_done
vibe qx_tgrab
if ntok != 4 sqx_no
set ti 1
do q_kind
if sqk = 0 sqx_no
set sqd sqa
set sqb 2
set sqop 0
slide qx_mem
vibe qx_tdrop
if ntok != 4 sqx_no
set ti 3
do q_kind
if sqk = 0 sqx_no
set sqd sqa
set sqb 1
set sqop 1
slide qx_mem
vibe qx_mem
set ti sqb
do getblock
if bk != 1 squadform
if bn < 4 squadform
if sqop = 0 qx_mi
set sqs 0
set sqt sqd
do qx_ld
vibe qx_mi
set ti sqb
add ti 1
do getarg
if ak != 0 qx_mvar
set sqt av
add sqt 4
if sqt > bn idxpast
set sqt av
shl sqt 2
add sqt bat
push xc xn 0xF3
push xc xn 0x41
push xc xn 0x0F
set sqe 0x6F
if sqop = 0 qx_mc1
set sqe 0x7F
vibe qx_mc1
push xc xn sqe
push xc xn 0x87
pack xc xn sqt
slide qx_mdone
vibe qx_mvar
set xr 1
do xw_load
set xr 1
set xl bn
sub xl 3
set xcc 131
do xw_cmp
set eb bat
do xw_lea
push xc xn 0xF3
push xc xn 0x0F
set sqe 0x6F
if sqop = 0 qx_mv1
set sqe 0x7F
vibe qx_mv1
push xc xn sqe
push xc xn 0x04
push xc xn 0x8A
vibe qx_mdone
if sqop != 0 wx_next
slide qx_done
vibe qx_tpick
if ntok != 6 sqx_no
set ti 2
do q_kind
if sqk = 0 sqx_no
set sqx sqa
set ti 3
do q_kind
if sqk = 0 squadform
if sqa != sqx squadform
grab fs tokS 4
grab fl tokL 4
do find
set sqi 0x3F
set sqb 0x47
if fi = 48 qx_pop
set sqi 0x3B
set sqb 0x42
if fi != 46 squadform
vibe qx_pop
set ti 1
do getslot
set sqy sa
set ti 5
do getslot
if sa != sqy squadform
set sqs 0
set sqt sqx
do qx_ld
push xc xn 0x66
push xc xn 0x0F
push xc xn 0x70
push xc xn 0xC8
push xc xn 0x4E
push xc xn 0x66
push xc xn 0x0F
push xc xn 0x38
push xc xn sqi
push xc xn 0xC1
push xc xn 0x66
push xc xn 0x0F
push xc xn 0x70
push xc xn 0xC8
push xc xn 0xB1
push xc xn 0x66
push xc xn 0x0F
push xc xn 0x38
push xc xn sqi
push xc xn 0xC1
push xc xn 0x66
push xc xn 0x0F
push xc xn 0x7E
push xc xn 0xC0
set ak 1
set av sqy
set xr 1
do xw_load
push xc xn 0x39
push xc xn 0xC8
push xc xn 0x0F
push xc xn sqb
push xc xn 0xC8
set xr 1
set xo sqy
do xw_store
slide wx_next
vibe wx_swap
if ntok != 2 wrongparts
set ti 1
do getslot
set dst sa
set ak 1
set av dst
set xr 0
do xw_load
push xc xn 0xF
push xc xn 0xC8
set xr 0
set xo dst
do xw_store
slide wx_next
vibe wx_grab
if ntok != 4 wrongparts
set ti 1
do getslot
set dst sa
set ti 2
do getblock
set ti 3
do getarg
do xw_idxcheck
set xr 1
do xw_load
set xr 1
set xl bn
set xcc 131
do xw_cmp
set eb bat
do xw_lea
if bk = 1 xg_row
push xc xn 0xF
push xc xn 0xB6
push xc xn 0x4
push xc xn 0xA
slide xg_store
vibe xg_row
push xc xn 0x8B
push xc xn 0x4
push xc xn 0x8A
vibe xg_store
set xr 0
set xo dst
do xw_store
slide wx_next
vibe wx_drop
if ntok != 4 wrongparts
set ti 1
do getblock
set ti 2
do getarg
do xw_idxcheck
set xr 1
do xw_load
set xr 1
set xl bn
set xcc 131
do xw_cmp
set eb bat
do xw_lea
set ti 3
do getarg
set xr 0
do xw_load
if bk = 1 xd_row
push xc xn 0x88
push xc xn 0x4
push xc xn 0xA
slide wx_next
vibe xd_row
push xc xn 0x89
push xc xn 0x4
push xc xn 0x8A
slide wx_next
vibe wx_push
if ntok != 4 wrongparts
set ti 1
do getblock
set ti 2
do getslot
set atv sa
if hk = 22 xp_load
if bk != 2 nottape
vibe xp_load
set ak 1
set av atv
set xr 1
do xw_load
if hk = 22 xp_one
set xr 1
set xl bn
set xcc 135
do xw_cmp
push xc xn 0x44
push xc xn 0x8D
push xc xn 0x41
push xc xn 0x4
set xr 8
set xl bn
set xcc 135
do xw_cmp
set eb bat
do xw_lea
set ti 3
do getarg
set xr 0
do xw_load
push xc xn 0x89
push xc xn 0x4
push xc xn 0xA
push xc xn 0x45
push xc xn 0x89
push xc xn 0x87
pack xc xn atv
slide wx_next
vibe xp_one
set xr 1
set xl bn
set xcc 131
do xw_cmp
set eb bat
do xw_lea
set ti 3
do getarg
set xr 0
do xw_load
if bk = 1 xp_row
push xc xn 0x88
push xc xn 0x4
push xc xn 0xA
slide xp_next
vibe xp_row
push xc xn 0x89
push xc xn 0x4
push xc xn 0x8A
vibe xp_next
push xc xn 0xFF
push xc xn 0xC1
set xr 1
set xo atv
do xw_store
slide wx_next
vibe wx_if
if ntok != 5 wrongparts
grab fs tokS 2
grab fl tokL 2
do find
if fi < 44 badcompare
if fi > 49 badcompare
sub fi 44
grab bc condc fi
set ti 1
do getarg
set xr 0
do xw_load
set ti 3
do getarg
set xr 1
do xw_load
push xc xn 0x39
push xc xn 0xC8
push xc xn 0xF
if bc = 0 xi_0
if bc = 1 xi_1
if bc = 2 xi_2
if bc = 3 xi_3
if bc = 8 xi_8
if bc = 9 xi_9
vibe xi_0
push xc xn 0x84
slide xi_go
vibe xi_1
push xc xn 0x85
slide xi_go
vibe xi_2
push xc xn 0x83
slide xi_go
vibe xi_3
push xc xn 0x82
slide xi_go
vibe xi_8
push xc xn 0x87
slide xi_go
vibe xi_9
push xc xn 0x86
slide xi_go
vibe xi_go
set ti 4
do xw_jlabel
slide wx_next
vibe wx_ink
if ntok != 3 wrongparts
set ti 1
do gettape
set ti 2
do getslot
set atv sa
set wlit lp
do e_lit
push xc xn 0x41
push xc xn 0x8B
push xc xn 0x8F
pack xc xn atv
set xr 1
set xl tn
set xcc 135
do xw_cmp
push xc xn 0x41
push xc xn 0x89
push xc xn 0xC8
push xc xn 0x41
push xc xn 0x81
push xc xn 0xC0
pack xc xn tl
set xr 8
set xl tn
set xcc 135
do xw_cmp
set eb tat
do xw_lea
push xc xn 0x48
push xc xn 0x8D
push xc xn 0x3C
push xc xn 0xA
push xc xn 0x48
push xc xn 0x8D
push xc xn 0x35
set fa wlit
do xw_lit
push xc xn 0xB9
pack xc xn tl
push xc xn 0xF3
push xc xn 0xA4
push xc xn 0x45
push xc xn 0x89
push xc xn 0x87
pack xc xn atv
slide wx_next
vibe wx_num
if ntok != 4 wrongparts
set ti 1
do gettape
set ti 2
do getslot
set atv sa
push xc xn 0x45
push xc xn 0x8B
push xc xn 0x87
pack xc xn atv
set xr 8
set xl tn
set xcc 135
do xw_cmp
set ti 3
do getarg
set xr 0
do xw_load
push xc xn 0x41
push xc xn 0x89
push xc xn 0xC1
push xc xn 0x41
push xc xn 0xBA
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0xB9
push xc xn 0xA
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0x31
push xc xn 0xD2
push xc xn 0xF7
push xc xn 0xF1
push xc xn 0x41
push xc xn 0xFF
push xc xn 0xC2
push xc xn 0x85
push xc xn 0xC0
push xc xn 0x75
push xc xn 0xF5
push xc xn 0x47
push xc xn 0x8D
push xc xn 0x1C
push xc xn 0x10
set xr 11
set xl tn
set xcc 135
do xw_cmp
push xc xn 0x49
push xc xn 0x8D
push xc xn 0xBF
pack xc xn tat
push xc xn 0x44
push xc xn 0x89
push xc xn 0xC8
push xc xn 0x45
push xc xn 0x89
push xc xn 0xDA
push xc xn 0x31
push xc xn 0xD2
push xc xn 0xF7
push xc xn 0xF1
push xc xn 0x83
push xc xn 0xC2
push xc xn 0x30
push xc xn 0x41
push xc xn 0xFF
push xc xn 0xCA
push xc xn 0x42
push xc xn 0x88
push xc xn 0x14
push xc xn 0x17
push xc xn 0x85
push xc xn 0xC0
push xc xn 0x75
push xc xn 0xEE
push xc xn 0x45
push xc xn 0x89
push xc xn 0x9F
pack xc xn atv
slide wx_next
vibe wx_spill
if ntok != 3 wrongparts
set ti 1
do gettape
set ti 2
do getarg
set xr 0
do xw_load
set xr 0
set xl tn
set xcc 135
do xw_cmp
if elf = 1 lx_spill
push xc xn 0x41
push xc xn 0x89
push xc xn 0xC4
push xc xn 0x48
push xc xn 0x89
push xc xn 0xE3
push xc xn 0x48
push xc xn 0x83
push xc xn 0xE4
push xc xn 0xF0
push xc xn 0x48
push xc xn 0x81
push xc xn 0xEC
pack xc xn 64
push xc xn 0x48
push xc xn 0xC7
push xc xn 0xC1
push xc xn wxh
push xc xn 0xFF
push xc xn 0xFF
push xc xn 0xFF
set xk 0
do xw_call
push xc xn 0x48
push xc xn 0x89
push xc xn 0xC1
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x97
pack xc xn tat
push xc xn 0x45
push xc xn 0x89
push xc xn 0xE0
push xc xn 0x4C
push xc xn 0x8D
push xc xn 0x4C
push xc xn 0x24
push xc xn 0x30
push xc xn 0x48
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x20
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
set xk 1
do xw_call
push xc xn 0x48
push xc xn 0x89
push xc xn 0xDC
slide wx_next
vibe wx_nap
if ntok != 2 wrongparts
set ti 1
do getarg
set xr 0
do xw_load
if elf = 1 lx_nap
push xc xn 0x89
push xc xn 0xC1
push xc xn 0x48
push xc xn 0x89
push xc xn 0xE3
push xc xn 0x48
push xc xn 0x83
push xc xn 0xE4
push xc xn 0xF0
push xc xn 0x48
push xc xn 0x81
push xc xn 0xEC
pack xc xn 64
set xk 3
do xw_call
push xc xn 0x48
push xc xn 0x89
push xc xn 0xDC
slide wx_next
vibe wx_seed
if ntok != 1 wrongparts
push xc xn 0xF
push xc xn 0x31
push xc xn 0x31
push xc xn 0xD0
push xc xn 0x41
push xc xn 0x89
push xc xn 0x87
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
slide wx_next
vibe wx_roll
if ntok != 3 wrongparts
set ti 1
do getslot
set dst sa
push xc xn 0x41
push xc xn 0x8B
push xc xn 0x87
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0x69
push xc xn 0xC0
pack xc xn 1664525
push xc xn 0x5
pack xc xn 1013904223
push xc xn 0x41
push xc xn 0x89
push xc xn 0x87
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0xC1
push xc xn 0xE8
push xc xn 0x8
set ti 2
do getarg
set xr 1
do xw_load
push xc xn 0x85
push xc xn 0xC9
push xc xn 0x74
push xc xn 0x6
push xc xn 0x31
push xc xn 0xD2
push xc xn 0xF7
push xc xn 0xF1
push xc xn 0x89
push xc xn 0xD0
set xr 0
set xo dst
do xw_store
slide wx_next
vibe wx_do
if ntok != 2 wrongparts
push xc xn 0x41
push xc xn 0x8B
push xc xn 0x87
push xc xn 0xA4
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
set xr 0
set xl 64
set xcc 131
do xw_cmp
push xc xn 0xFF
push xc xn 0xC0
push xc xn 0x41
push xc xn 0x89
push xc xn 0x87
push xc xn 0xA4
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0xE8
set ti 1
do xw_jlabel
slide wx_next
vibe wx_done
if ntok != 1 wrongparts
push xc xn 0x41
push xc xn 0x8B
push xc xn 0x87
push xc xn 0xA4
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0x85
push xc xn 0xC0
push xc xn 0xF
push xc xn 0x84
set fk 4
set fa 0
set fb 0
do xw_fix
pack xc xn 0
push xc xn 0xFF
push xc xn 0xC8
push xc xn 0x41
push xc xn 0x89
push xc xn 0x87
push xc xn 0xA4
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0xC3
slide wx_next
vibe wx_copy
if ntok != 6 wrongparts
set ti 1
do gettape
set ik tat
set iv tn
set ti 2
do getslot
set atv sa
set ti 3
do gettape
set ti 4
do getarg
set xr 0
do xw_load
push xc xn 0x41
push xc xn 0x89
push xc xn 0xC1
set ti 5
do getarg
set xr 0
do xw_load
push xc xn 0x41
push xc xn 0x89
push xc xn 0xC2
push xc xn 0x45
push xc xn 0x8B
push xc xn 0x87
pack xc xn atv
set xr 8
set xl iv
set xcc 135
do xw_cmp
set xr 9
set xl tn
set xcc 135
do xw_cmp
set xr 10
set xl iv
set xcc 135
do xw_cmp
push xc xn 0x47
push xc xn 0x8D
push xc xn 0x1C
push xc xn 0x10
set xr 11
set xl iv
set xcc 135
do xw_cmp
push xc xn 0x43
push xc xn 0x8D
push xc xn 0x4
push xc xn 0x11
set xr 0
set xl tn
set xcc 135
do xw_cmp
push xc xn 0x49
push xc xn 0x8D
push xc xn 0xB7
pack xc xn tat
push xc xn 0x4C
push xc xn 0x1
push xc xn 0xCE
push xc xn 0x49
push xc xn 0x8D
push xc xn 0xBF
pack xc xn ik
push xc xn 0x4C
push xc xn 0x1
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x89
push xc xn 0xD1
push xc xn 0xF3
push xc xn 0xA4
push xc xn 0x45
push xc xn 0x89
push xc xn 0x9F
pack xc xn atv
slide wx_next
vibe wx_amp
if ntok != 1 wrongparts
push xc xn 0x41
push xc xn 0xC7
push xc xn 0x87
set t wwin
add t 200
pack xc xn t
pack xc xn 65537
push xc xn 0x41
push xc xn 0xC7
push xc xn 0x87
set t wwin
add t 204
pack xc xn t
pack xc xn 22050
push xc xn 0x41
push xc xn 0xC7
push xc xn 0x87
set t wwin
add t 208
pack xc xn t
pack xc xn 44100
push xc xn 0x41
push xc xn 0xC7
push xc xn 0x87
set t wwin
add t 212
pack xc xn t
pack xc xn 1048578
push xc xn 0x48
push xc xn 0x89
push xc xn 0xE3
push xc xn 0x48
push xc xn 0x83
push xc xn 0xE4
push xc xn 0xF0
push xc xn 0x48
push xc xn 0x81
push xc xn 0xEC
pack xc xn 64
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x8F
set t wwin
add t 224
pack xc xn t
push xc xn 0xBA
pack xc xn 4294967295
push xc xn 0x4D
push xc xn 0x8D
push xc xn 0x87
set t wwin
add t 200
pack xc xn t
push xc xn 0x45
push xc xn 0x31
push xc xn 0xC9
push xc xn 0x48
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x20
pack xc xn 0
push xc xn 0x48
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x28
pack xc xn 0
set xk 21
do xw_call
push xc xn 0x48
push xc xn 0x89
push xc xn 0xDC
slide wx_next
vibe wx_bump
if ntok != 3 wrongparts
if audiof = 0 needamp
set ti 1
do gettape
set ti 2
do getarg
set xr 0
do xw_load
set xr 0
set xl tn
set xcc 0x87
do xw_cmp
push xc xn 0x3D
pack xc xn 32768
push xc xn 0x76
push xc xn 0x5
push xc xn 0xB8
pack xc xn 32768
push xc xn 0x41
push xc xn 0x89
push xc xn 0xC4
push xc xn 0x48
push xc xn 0x89
push xc xn 0xE3
push xc xn 0x48
push xc xn 0x83
push xc xn 0xE4
push xc xn 0xF0
push xc xn 0x48
push xc xn 0x81
push xc xn 0xEC
pack xc xn 64
push xc xn 0x49
push xc xn 0x8B
push xc xn 0x8F
set t wwin
add t 224
pack xc xn t
set xk 24
do xw_call
push xc xn 0x49
push xc xn 0x8B
push xc xn 0x8F
set t wwin
add t 224
pack xc xn t
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x97
set t wwin
add t 232
pack xc xn t
push xc xn 0x41
push xc xn 0xB8
pack xc xn 48
set xk 25
do xw_call
push xc xn 0x49
push xc xn 0x8D
push xc xn 0xB7
pack xc xn tat
push xc xn 0x49
push xc xn 0x8D
push xc xn 0xBF
pack xc xn wbuf
push xc xn 0x44
push xc xn 0x89
push xc xn 0xE1
push xc xn 0xF3
push xc xn 0xA4
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x87
pack xc xn wbuf
push xc xn 0x49
push xc xn 0x89
push xc xn 0x87
set t wwin
add t 232
pack xc xn t
push xc xn 0x45
push xc xn 0x89
push xc xn 0xA7
set t wwin
add t 240
pack xc xn t
push xc xn 0x41
push xc xn 0xC7
push xc xn 0x87
set t wwin
add t 256
pack xc xn t
pack xc xn 0
push xc xn 0x41
push xc xn 0xC7
push xc xn 0x87
set t wwin
add t 260
pack xc xn t
pack xc xn 0
push xc xn 0x49
push xc xn 0x8B
push xc xn 0x8F
set t wwin
add t 224
pack xc xn t
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x97
set t wwin
add t 232
pack xc xn t
push xc xn 0x41
push xc xn 0xB8
pack xc xn 48
set xk 22
do xw_call
push xc xn 0x49
push xc xn 0x8B
push xc xn 0x8F
set t wwin
add t 224
pack xc xn t
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x97
set t wwin
add t 232
pack xc xn t
push xc xn 0x41
push xc xn 0xB8
pack xc xn 48
set xk 23
do xw_call
push xc xn 0x48
push xc xn 0x89
push xc xn 0xDC
slide wx_next
vibe wx_window
if ntok != 3 wrongparts
set wlit lp
do e_lit
push lit lp 0
push xc xn 0x48
push xc xn 0x89
push xc xn 0xE3
push xc xn 0x48
push xc xn 0x83
push xc xn 0xE4
push xc xn 0xF0
push xc xn 0x48
push xc xn 0x81
push xc xn 0xEC
pack xc xn 112
push xc xn 0x31
push xc xn 0xC9
set xk 8
do xw_call
push xc xn 0x49
push xc xn 0x89
push xc xn 0x87
set t wwin
add t 24
pack xc xn t
push xc xn 0x41
push xc xn 0xC7
push xc xn 0x87
set t wwin
add t 0
pack xc xn t
pack xc xn 35
push xc xn 0x48
push xc xn 0x8B
push xc xn 0x05
set fk 5
set fa 15
set fb 0
do xw_fix
pack xc xn 0
push xc xn 0x49
push xc xn 0x89
push xc xn 0x87
set t wwin
add t 8
pack xc xn t
push xc xn 0x31
push xc xn 0xC9
push xc xn 0xBA
pack xc xn 32512
set xk 19
do xw_call
push xc xn 0x49
push xc xn 0x89
push xc xn 0x87
set t wwin
add t 40
pack xc xn t
push xc xn 0x41
push xc xn 0xC7
push xc xn 0x87
set t wwin
add t 288
pack xc xn t
pack xc xn 7364985
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x87
set t wwin
add t 288
pack xc xn t
push xc xn 0x49
push xc xn 0x89
push xc xn 0x87
set t wwin
add t 64
pack xc xn t
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x8F
set t wwin
add t 0
pack xc xn t
set xk 9
do xw_call
push xc xn 0x41
push xc xn 0xC7
push xc xn 0x87
set t wwin
add t 192
pack xc xn t
pack xc xn winw
push xc xn 0x41
push xc xn 0xC7
push xc xn 0x87
set t wwin
add t 196
pack xc xn t
pack xc xn winh
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x8F
set t wwin
add t 184
pack xc xn t
push xc xn 0xBA
pack xc xn 13565952
push xc xn 0x45
push xc xn 0x31
push xc xn 0xC0
set xk 18
do xw_call
push xc xn 0x41
push xc xn 0x8B
push xc xn 0x87
set t wwin
add t 192
pack xc xn t
push xc xn 0x41
push xc xn 0x2B
push xc xn 0x87
set t wwin
add t 184
pack xc xn t
push xc xn 0x89
push xc xn 0x44
push xc xn 0x24
push xc xn 0x30
push xc xn 0x41
push xc xn 0x8B
push xc xn 0x87
set t wwin
add t 196
pack xc xn t
push xc xn 0x41
push xc xn 0x2B
push xc xn 0x87
set t wwin
add t 188
pack xc xn t
push xc xn 0x89
push xc xn 0x44
push xc xn 0x24
push xc xn 0x38
push xc xn 0xB8
pack xc xn 2147483648
push xc xn 0x89
push xc xn 0x44
push xc xn 0x24
push xc xn 0x20
push xc xn 0x89
push xc xn 0x44
push xc xn 0x24
push xc xn 0x28
push xc xn 0x48
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x40
pack xc xn 0
push xc xn 0x48
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x48
pack xc xn 0
push xc xn 0x49
push xc xn 0x8B
push xc xn 0x87
set t wwin
add t 24
pack xc xn t
push xc xn 0x48
push xc xn 0x89
push xc xn 0x44
push xc xn 0x24
push xc xn 0x50
push xc xn 0x48
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x58
pack xc xn 0
push xc xn 0x31
push xc xn 0xC9
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x97
set t wwin
add t 288
pack xc xn t
push xc xn 0x4C
push xc xn 0x8D
push xc xn 0x5
set fa wlit
do xw_lit
push xc xn 0x41
push xc xn 0xB9
pack xc xn 282001408
set xk 10
do xw_call
push xc xn 0x49
push xc xn 0x89
push xc xn 0x87
set t wwin
add t 72
pack xc xn t
push xc xn 0x48
push xc xn 0x89
push xc xn 0xC1
set xk 17
do xw_call
push xc xn 0x49
push xc xn 0x89
push xc xn 0x87
set t wwin
add t 80
pack xc xn t
push xc xn 0x41
push xc xn 0xC7
push xc xn 0x87
set t wwin
add t 136
pack xc xn t
pack xc xn 40
push xc xn 0x41
push xc xn 0xC7
push xc xn 0x87
set t wwin
add t 140
pack xc xn t
pack xc xn winw
push xc xn 0x41
push xc xn 0xC7
push xc xn 0x87
set t wwin
add t 144
pack xc xn t
pack xc xn wneg
push xc xn 0x41
push xc xn 0xC7
push xc xn 0x87
set t wwin
add t 148
pack xc xn t
pack xc xn 2097153
push xc xn 0x48
push xc xn 0x89
push xc xn 0xDC
slide wx_next
vibe wx_paint
if ntok != 2 wrongparts
if winf = 0 needwindow
set ti 1
do getpixels
set pbytes winw
mul pbytes winh
mul pbytes 4
if tn < pbytes painttoosmall
push xc xn 0x49
push xc xn 0x8D
push xc xn 0xB7
pack xc xn tat
push xc xn 0x49
push xc xn 0x8D
push xc xn 0xBF
set t wwin
add t 352
pack xc xn t
push xc xn 0xB9
pack xc xn wpix
push xc xn 0x8B
push xc xn 0x6
push xc xn 0xF
push xc xn 0xC8
push xc xn 0xC1
push xc xn 0xC8
push xc xn 0x8
push xc xn 0x89
push xc xn 0x7
push xc xn 0x48
push xc xn 0x83
push xc xn 0xC6
push xc xn 0x4
push xc xn 0x48
push xc xn 0x83
push xc xn 0xC7
push xc xn 0x4
push xc xn 0xFF
push xc xn 0xC9
push xc xn 0x75
push xc xn 0xEB
push xc xn 0x48
push xc xn 0x89
push xc xn 0xE3
push xc xn 0x48
push xc xn 0x83
push xc xn 0xE4
push xc xn 0xF0
push xc xn 0x48
push xc xn 0x81
push xc xn 0xEC
pack xc xn 112
push xc xn 0x49
push xc xn 0x8B
push xc xn 0x8F
set t wwin
add t 80
pack xc xn t
push xc xn 0x31
push xc xn 0xD2
push xc xn 0x45
push xc xn 0x31
push xc xn 0xC0
push xc xn 0x41
push xc xn 0xB9
pack xc xn winw
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x20
pack xc xn winh
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x28
pack xc xn 0
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x30
pack xc xn 0
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x38
pack xc xn winw
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x40
pack xc xn winh
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x87
set t wwin
add t 352
pack xc xn t
push xc xn 0x48
push xc xn 0x89
push xc xn 0x44
push xc xn 0x24
push xc xn 0x48
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x87
set t wwin
add t 136
pack xc xn t
push xc xn 0x48
push xc xn 0x89
push xc xn 0x44
push xc xn 0x24
push xc xn 0x50
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x58
pack xc xn 0
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x60
pack xc xn 13369376
set xk 20
do xw_call
push xc xn 0x48
push xc xn 0x89
push xc xn 0xDC
slide wx_next
vibe wx_feel
if ntok != 4 wrongparts
if winf = 0 needwindow
set ti 1
do getslot
set fe1 sa
set ti 2
do getslot
set fe2 sa
set ti 3
do getslot
set fe3 sa
push xc xn 0x48
push xc xn 0x89
push xc xn 0xE3
push xc xn 0x48
push xc xn 0x83
push xc xn 0xE4
push xc xn 0xF0
push xc xn 0x48
push xc xn 0x81
push xc xn 0xEC
pack xc xn 64
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x8F
set t wwin
add t 88
pack xc xn t
push xc xn 0x31
push xc xn 0xD2
push xc xn 0x45
push xc xn 0x31
push xc xn 0xC0
push xc xn 0x45
push xc xn 0x31
push xc xn 0xC9
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x20
pack xc xn 1
set xk 12
do xw_call
push xc xn 0x85
push xc xn 0xC0
push xc xn 0xF
push xc xn 0x84
pack xc xn 133
push xc xn 0x41
push xc xn 0x8B
push xc xn 0x87
set t wwin
add t 96
pack xc xn t
push xc xn 0x3D
pack xc xn 256
push xc xn 0x74
push xc xn 0x32
push xc xn 0x3D
pack xc xn 257
push xc xn 0x74
push xc xn 0x32
push xc xn 0x3D
pack xc xn 513
push xc xn 0x74
push xc xn 0x47
push xc xn 0x3D
pack xc xn 514
push xc xn 0x74
push xc xn 0x47
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x8F
set t wwin
add t 88
pack xc xn t
set xk 14
do xw_call
push xc xn 0xB8
pack xc xn 5
push xc xn 0x31
push xc xn 0xD2
push xc xn 0x45
push xc xn 0x31
push xc xn 0xC0
push xc xn 0xF
push xc xn 0x85
pack xc xn 101
push xc xn 0xB8
pack xc xn 1
push xc xn 0xEB
push xc xn 0x5
push xc xn 0xB8
pack xc xn 4
push xc xn 0x41
push xc xn 0x8B
push xc xn 0x97
set t wwin
add t 104
pack xc xn t
push xc xn 0x8D
push xc xn 0x4A
push xc xn 0xBF
push xc xn 0x83
push xc xn 0xF9
push xc xn 0x19
push xc xn 0x77
push xc xn 0x3
push xc xn 0x83
push xc xn 0xC2
push xc xn 0x20
push xc xn 0x45
push xc xn 0x31
push xc xn 0xC0
push xc xn 0xEB
push xc xn 0x42
push xc xn 0xB8
pack xc xn 2
push xc xn 0xEB
push xc xn 0x5
push xc xn 0xB8
pack xc xn 3
push xc xn 0x45
push xc xn 0x8B
push xc xn 0x87
set t wwin
add t 112
pack xc xn t
push xc xn 0x44
push xc xn 0x89
push xc xn 0xC2
push xc xn 0x81
push xc xn 0xE2
pack xc xn 65535
push xc xn 0x41
push xc xn 0xC1
push xc xn 0xE8
push xc xn 0x10
push xc xn 0xEB
push xc xn 0x20
push xc xn 0x49
push xc xn 0x8B
push xc xn 0x8F
set t wwin
add t 72
pack xc xn t
set xk 16
do xw_call
push xc xn 0x31
push xc xn 0xD2
push xc xn 0x45
push xc xn 0x31
push xc xn 0xC0
push xc xn 0x85
push xc xn 0xC0
push xc xn 0xB8
pack xc xn 0
push xc xn 0x75
push xc xn 0x5
push xc xn 0xB8
pack xc xn 9
push xc xn 0x41
push xc xn 0x89
push xc xn 0x87
pack xc xn fe1
push xc xn 0x41
push xc xn 0x89
push xc xn 0x97
pack xc xn fe2
push xc xn 0x45
push xc xn 0x89
push xc xn 0x87
pack xc xn fe3
push xc xn 0x48
push xc xn 0x89
push xc xn 0xDC
slide wx_next
vibe wx_end
if nunk != 0 unk_report
set progEnd xn
set lunit 1
if elf = 1 lx_end
push xc xn 0x48
push xc xn 0x89
push xc xn 0xE3
push xc xn 0x48
push xc xn 0x83
push xc xn 0xE4
push xc xn 0xF0
push xc xn 0x48
push xc xn 0x81
push xc xn 0xEC
pack xc xn 64
push xc xn 0x31
push xc xn 0xC9
set xk 2
do xw_call
set trappos xn
push xc xn 0x48
push xc xn 0x89
push xc xn 0xE3
push xc xn 0x48
push xc xn 0x83
push xc xn 0xE4
push xc xn 0xF0
push xc xn 0x48
push xc xn 0x81
push xc xn 0xEC
pack xc xn 64
push xc xn 0x48
push xc xn 0xC7
push xc xn 0xC1
push xc xn 0xF4
push xc xn 0xFF
push xc xn 0xFF
push xc xn 0xFF
set xk 0
do xw_call
push xc xn 0x48
push xc xn 0x89
push xc xn 0xC1
set wlit lp
ink lit lp yap: out of bounds (or arg/file bigger than its tape). --debug\s\n
push xc xn 0x48
push xc xn 0x8D
push xc xn 0x15
set fa wlit
do xw_lit
push xc xn 0x41
push xc xn 0xB8
push xc xn 64
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0x4C
push xc xn 0x8D
push xc xn 0x4C
push xc xn 0x24
push xc xn 0x30
push xc xn 0x48
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x20
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
set xk 1
do xw_call
push xc xn 0xB9
push xc xn 0x46
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
set xk 2
do xw_call
set plugpos xn
push xc xn 0x48
push xc xn 0x89
push xc xn 0xE3
push xc xn 0x48
push xc xn 0x83
push xc xn 0xE4
push xc xn 0xF0
push xc xn 0x48
push xc xn 0x81
push xc xn 0xEC
pack xc xn 64
push xc xn 0x48
push xc xn 0xC7
push xc xn 0xC1
push xc xn 0xF4
push xc xn 0xFF
push xc xn 0xFF
push xc xn 0xFF
set xk 0
do xw_call
push xc xn 0x48
push xc xn 0x89
push xc xn 0xC1
set wlit lp
ink lit lp yap: plug or hook not found\n
push xc xn 0x48
push xc xn 0x8D
push xc xn 0x15
set fa wlit
do xw_lit
push xc xn 0x41
push xc xn 0xB8
pack xc xn 28
push xc xn 0x4C
push xc xn 0x8D
push xc xn 0x4C
push xc xn 0x24
push xc xn 0x30
push xc xn 0x48
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x20
pack xc xn 0
set xk 1
do xw_call
push xc xn 0xB9
pack xc xn 71
set xk 2
do xw_call
-- layout and patching
set datavsize wend
add datavsize 0x800
set textrva datavsize
add textrva 0x1000
add textrva 0xFFF
and textrva 0xFFFFF000
set textvsize xn
add textvsize lp
set textraw textvsize
add textraw 0x1FF
and textraw 0xFFFFFE00
set i 0
vibe wr_next
if i >= nf wr_done
grab fp fixP i
grab fk fixK i
grab fa fixA i
grab fb fixB i
grab lineno fixN i
if fk = 2 wr_lit
if fk = 3 wr_data
if fk = 5 wr_iat
if fk = 4 wr_trap
if fk = 6 wr_plug
set lbS fa
set lbL fb
do looklabel
if li = 0xFFFFFFFF nolabel
grab tg labP li
add tg textrva
slide wr_rel
vibe wr_trap
set tg trappos
add tg textrva
slide wr_rel
vibe wr_plug
set tg plugpos
add tg textrva
slide wr_rel
vibe wr_lit
set tg textrva
add tg xn
add tg fa
slide wr_rel
vibe wr_data
set tg 0x1800
if elf = 0 wr_rel
set tg 0x600000
slide wr_rel
vibe wr_iat
grab tg iatoff fa
add tg 0x1000
vibe wr_rel
set d tg
sub d textrva
sub d fp
sub d 4
set op fp
pack xc op d
add i 1
slide wr_next
vibe wr_done
if elf = 1 lx_image
set op 0
pack out op 0x00905A4D
set op 0x3C
pack out op 0x40
pack out op 0x00004550
pack out op 0x00028664
pack out op 0
pack out op 0
pack out op 0
pack out op 0x002300F0
pack out op 0x000E020B
pack out op textraw
pack out op 0x800
pack out op 0
pack out op textrva
pack out op textrva
pack out op 0x40000000
pack out op 1
pack out op 0x1000
pack out op 0x200
pack out op 6
pack out op 0
pack out op 6
pack out op 0
set t textvsize
add t 0xFFF
and t 0xFFFFF000
add t textrva
pack out op t
pack out op 0x400
pack out op 0
pack out op 0x81000003
pack out op 0x100000
pack out op 0
pack out op 0x1000
pack out op 0
pack out op 0x100000
pack out op 0
pack out op 0x1000
pack out op 0
pack out op 0
pack out op 16
pack out op 0
pack out op 0
pack out op 0x1420
pack out op 120
set op 0x148
sub op 32
pack out op 4436
pack out op 240
set op 0x148
pack out op 0x7461642E
pack out op 0x61
pack out op datavsize
pack out op 0x1000
pack out op 0x800
pack out op 0x400
pack out op 0
pack out op 0
pack out op 0
pack out op 0xC0000040
pack out op 0x7865742E
pack out op 0x74
pack out op textvsize
pack out op textrva
pack out op textraw
pack out op 0xC00
pack out op 0
pack out op 0
pack out op 0
pack out op 0x60000020
set op 1024
pack out op 0x1064
set op 1036
pack out op 0x13e2
set op 1040
pack out op 0x1154
set op 1044
pack out op 0x10b4
set op 1056
pack out op 0x13f0
set op 1060
pack out op 0x11a4
set op 1064
pack out op 0x1114
set op 1076
pack out op 0x13fc
set op 1080
pack out op 0x1204
set op 1084
pack out op 0x1124
set op 1096
pack out op 0x1406
set op 1100
pack out op 0x1214
set op 1124
pack out op 0x1244
set op 1364
pack out op 0x1244
set op 1132
pack out op 0x1254
set op 1372
pack out op 0x1254
set op 1140
pack out op 0x1260
set op 1380
pack out op 0x1260
set op 1148
pack out op 0x126e
set op 1388
pack out op 0x126e
set op 1156
pack out op 0x1276
set op 1396
pack out op 0x1276
set op 1164
pack out op 0x1282
set op 1404
pack out op 0x1282
set op 1172
pack out op 0x1290
set op 1412
pack out op 0x1290
set op 1180
pack out op 0x129e
set op 1420
pack out op 0x129e
set op 1188
pack out op 0x12ac
set op 1428
pack out op 0x12ac
set op 1204
pack out op 0x12c0
set op 1444
pack out op 0x12c0
set op 1212
pack out op 0x12d2
set op 1452
pack out op 0x12d2
set op 1220
pack out op 0x12e4
set op 1460
pack out op 0x12e4
set op 1228
pack out op 0x12f2
set op 1468
pack out op 0x12f2
set op 1236
pack out op 0x1302
set op 1476
pack out op 0x1302
set op 1244
pack out op 0x1316
set op 1484
pack out op 0x1316
set op 1252
pack out op 0x132a
set op 1492
pack out op 0x132a
set op 1260
pack out op 0x133c
set op 1500
pack out op 0x133c
set op 1268
pack out op 0x1348
set op 1508
pack out op 0x1348
set op 1276
pack out op 0x1350
set op 1516
pack out op 0x1350
set op 1284
pack out op 0x1364
set op 1524
pack out op 0x1364
set op 1300
pack out op 0x1372
set op 1540
pack out op 0x1372
set op 1316
pack out op 0x1382
set op 1556
pack out op 0x1382
set op 1324
pack out op 0x1390
set op 1564
pack out op 0x1390
set op 1332
pack out op 0x13a8
set op 1572
pack out op 0x13a8
set op 1340
pack out op 0x13b8
set op 1580
pack out op 0x13b8
set op 1348
pack out op 0x13c8
set op 1588
pack out op 0x13c8
set op 1606
ink out op GetStdHandle\0
set op 1622
ink out op WriteFile\0
set op 1634
ink out op ExitProcess\0
set op 1648
ink out op Sleep\0
set op 1656
ink out op ReadFile\0
set op 1668
ink out op CreateFileA\0
set op 1682
ink out op CloseHandle\0
set op 1696
ink out op DeleteFileA\0
set op 1710
ink out op GetModuleHandleA\0
set op 1730
ink out op RegisterClassA\0
set op 1748
ink out op CreateWindowExA\0
set op 1766
ink out op ShowWindow\0
set op 1780
ink out op PeekMessageA\0
set op 1796
ink out op TranslateMessage\0
set op 1816
ink out op DispatchMessageA\0
set op 1836
ink out op DefWindowProcA\0
set op 1854
ink out op IsWindow\0
set op 1866
ink out op GetDC\0
set op 1874
ink out op AdjustWindowRect\0
set op 1894
ink out op LoadCursorA\0
set op 1908
ink out op StretchDIBits\0
set op 1924
ink out op waveOutOpen\0
set op 1938
ink out op waveOutPrepareHeader\0
set op 1962
ink out op waveOutWrite\0
set op 1978
ink out op waveOutReset\0
set op 1994
ink out op waveOutUnprepareHeader\0
set op 2018
ink out op kernel32.dll\0
set op 2032
ink out op user32.dll\0
set op 2044
ink out op gdi32.dll\0
set op 2054
ink out op winmm.dll\0
set op 2080
pack out op 0x1064
pack out op 0
pack out op 0
pack out op 0x13e2
pack out op 0x1154
pack out op 0x10b4
pack out op 0
pack out op 0
pack out op 0x13f0
pack out op 0x11a4
pack out op 0x1114
pack out op 0
pack out op 0
pack out op 0x13fc
pack out op 0x1204
pack out op 0x1124
pack out op 0
pack out op 0
pack out op 0x1406
pack out op 0x1214
pack out op 0x1498
pack out op 0
pack out op 0
pack out op 0x13e2
pack out op 0x14b0
set op 2200
pack out op 0x14c8
pack out op 0
pack out op 0x14d8
pack out op 0
set op 2224
pack out op 0x14c8
pack out op 0
pack out op 0x14d8
pack out op 0
set op 2250
ink out op LoadLibraryA\0
set op 2266
ink out op GetProcAddress\0
set op 0xC00
copy out op xc 0 xn
copy out op lit 0 lp
set op 0xC00
add op textraw
do vibe_done
dump out op outpath ok
if ok = 0 cantwrite
if listMode != 0 listing
dip 0
-- foreign calls on Windows: plug a library, hook a function, ring it, poke an object method
vibe wx_ffi
if hk = 100 wx_yell
if elf = 1 notlinux
if hk = 95 wx_plug
if hk = 96 wx_hook
if hk = 97 wx_ring
if hk = 98 wx_poke
if hk = 99 wx_aim
slide unknownword
vibe wx_yell
if ntok != 3 wrongparts
set lxfd 2
set wxh 0xF4
slide wx_spill
vibe wx_aim
if ntok != 3 wrongparts
set ti 2
do xf_load
set ti 1
set fxw 1
do xf_ret
slide wx_next
vibe wx_plug
if ntok != 3 wrongparts
set ti 2
do xf_name
set fxN 1
do xf_frame
push xc xn 0x48
push xc xn 0x8D
push xc xn 0x0D
set fa wlit
do xw_lit
set xk 26
do xw_call
do xf_found
set ti 1
set fxw 1
do xf_ret
slide wx_next
vibe wx_hook
if ntok != 4 wrongparts
set ti 3
do xf_name
set fxN 2
do xf_frame
set ti 2
do xf_ptr
push xc xn 0x48
push xc xn 0x89
push xc xn 0xC1
push xc xn 0x48
push xc xn 0x8D
push xc xn 0x15
set fa wlit
do xw_lit
set xk 27
do xw_call
do xf_found
set ti 1
set fxw 1
do xf_ret
slide wx_next
vibe wx_ring
if ntok < 3 wrongparts
set fxN ntok
sub fxN 3
do xf_frame
set fxp 0
vibe xf_rloop
if fxp >= fxN xf_rcall
set ti fxp
add ti 3
do xf_load
do xf_place
add fxp 1
slide xf_rloop
vibe xf_rcall
set ti 1
do xf_ptr
push xc xn 0xFF
push xc xn 0xD0
push xc xn 0x48
push xc xn 0x89
push xc xn 0xDC
set ti 2
set fxw 0
do xf_ret
slide wx_next
vibe wx_poke
if ntok < 4 wrongparts
set fxN ntok
sub fxN 3
do xf_frame
set fxp 1
vibe xf_ploop
if fxp >= fxN xf_pcall
set ti fxp
add ti 3
do xf_load
do xf_place
add fxp 1
slide xf_ploop
vibe xf_pcall
grab ds tokS 2
grab dl tokL 2
do decnum
if dok = 0 badnumber
set fxs dv
set ti 1
do xf_ptr
push xc xn 0x48
push xc xn 0x89
push xc xn 0xC1
push xc xn 0x48
push xc xn 0x8B
push xc xn 0x00
push xc xn 0xFF
push xc xn 0x90
set fxt fxs
mul fxt 8
pack xc xn fxt
push xc xn 0x48
push xc xn 0x89
push xc xn 0xDC
set ti 3
set fxw 0
do xf_ret
slide wx_next
vibe xf_found
push xc xn 0x48
push xc xn 0x89
push xc xn 0xDC
push xc xn 0x48
push xc xn 0x85
push xc xn 0xC0
push xc xn 0x0F
push xc xn 0x84
set fk 6
set fa 0
set fb 0
do xw_fix
pack xc xn 0
done
vibe xf_frame
set fxz fxN
if fxz >= 4 xf_fbig
set fxz 4
vibe xf_fbig
mul fxz 8
add fxz 15
and fxz 0xFFFFFFF0
push xc xn 0x48
push xc xn 0x89
push xc xn 0xE3
push xc xn 0x48
push xc xn 0x83
push xc xn 0xE4
push xc xn 0xF0
push xc xn 0x48
push xc xn 0x81
push xc xn 0xEC
pack xc xn fxz
done
vibe xf_name
grab fxls tokS ti
grab fxll tokL ti
set wlit lp
set fxj 0
vibe xf_nloop
if fxj >= fxll xf_nend
set fxc fxls
add fxc fxj
grab fxc src fxc
push lit lp fxc
add fxj 1
slide xf_nloop
vibe xf_nend
push lit lp 0
done
vibe xf_span
grab fxS tokS ti
grab fxL tokL ti
set fxo 0
set fxd 0
set fxf 0
grab fxc src fxS
if fxc = '* xf_star
if fxc = '% xf_pct
if fxc = '^ xf_hat
if fxc = '~ xf_tilde
slide xf_dot
vibe xf_star
set fxd 1
add fxS 1
sub fxL 1
slide xf_dot
vibe xf_pct
set fxf 1
add fxS 1
sub fxL 1
slide xf_dot
vibe xf_hat
set fxf 2
set fxd 1
add fxS 1
sub fxL 1
slide xf_dot
vibe xf_tilde
set fxf 3
add fxS 1
sub fxL 1
vibe xf_dot
set fxj 0
vibe xf_dloop
if fxj >= fxL xf_nodot
set fxc fxS
add fxc fxj
grab fxc src fxc
if fxc = '. xf_hasdot
add fxj 1
slide xf_dloop
vibe xf_hasdot
set ds fxS
add ds fxj
add ds 1
set dl fxL
sub dl fxj
sub dl 1
do decnum
if dok = 0 badnumber
set fxo dv
set fxL fxj
vibe xf_nodot
if fxL = 0 badname
drop tokS ti fxS
drop tokL ti fxL
done
vibe xf_load
do xf_span
if fxd = 1 xf_lptr
do lookname
if si = 0xFFFFFFFF xf_lval
grab fxk symK si
if fxk = 0 xf_lval
grab fxa symA si
grab fxb symN si
if fxk = 2 xf_lblk
mul fxb 4
vibe xf_lblk
if fxo >= fxb ffirange
add fxa fxo
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x87
pack xc xn fxa
done
vibe xf_lval
if fxo != 0 ffirange
do getarg
set xr 0
do xw_load
done
vibe xf_ptr
do xf_span
vibe xf_lptr
do gettape
set fxt fxo
add fxt 8
if fxt > tn ffirange
set fxt tat
add fxt fxo
push xc xn 0x49
push xc xn 0x8B
push xc xn 0x87
pack xc xn fxt
done
vibe xf_place
if fxp >= 4 xf_stack
if fxf = 1 xf_float
if fxp = 0 xf_rcx
if fxp = 1 xf_rdx
if fxp = 2 xf_r8
push xc xn 0x49
push xc xn 0x89
push xc xn 0xC1
done
vibe xf_rcx
push xc xn 0x48
push xc xn 0x89
push xc xn 0xC1
done
vibe xf_rdx
push xc xn 0x48
push xc xn 0x89
push xc xn 0xC2
done
vibe xf_r8
push xc xn 0x49
push xc xn 0x89
push xc xn 0xC0
done
vibe xf_float
push xc xn 0x66
push xc xn 0x0F
push xc xn 0x6E
set fxt fxp
shl fxt 3
or fxt 0xC0
push xc xn fxt
done
vibe xf_stack
set fxt fxp
sub fxt 4
mul fxt 8
add fxt 32
push xc xn 0x48
push xc xn 0x89
push xc xn 0x84
push xc xn 0x24
pack xc xn fxt
done
vibe xf_ret
do xf_span
if fxd = 1 badname
do lookname
if si = 0xFFFFFFFF unknownname
grab fxk symK si
grab fxa symA si
if fxk = 0 xf_rslot
if fxk != 2 wrongkind
grab fxb symN si
set fxt fxo
add fxt 8
if fxt > fxb ffirange
add fxa fxo
push xc xn 0x49
push xc xn 0x89
push xc xn 0x87
pack xc xn fxa
done
vibe xf_rslot
if fxw = 1 wrongkind
if fxo != 0 ffirange
push xc xn 0x41
push xc xn 0x89
push xc xn 0x87
pack xc xn fxa
done
vibe xf_nul
push xc xn 0x49
push xc xn 0x8D
push xc xn 0xBF
pack xc xn tat
push xc xn 0xB9
pack xc xn tn
push xc xn 0x31
push xc xn 0xC0
push xc xn 0xF2
push xc xn 0xAE
push xc xn 0x0F
push xc xn 0x85
set fk 4
set fa 0
set fb 0
do xw_fix
pack xc xn 0
done
vibe wx_arg
if ntok != 4 wrongparts
set ti 1
do gettape
set ti 3
do getslot
set atv sa
set ti 2
do getarg
set xr 0
do xw_load
if elf = 1 lx_arg
push xc xn 0x89
push xc xn 0xC1
push xc xn 0x65
push xc xn 0x48
push xc xn 0x8B
push xc xn 0x04
push xc xn 0x25
push xc xn 0x60
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x48
push xc xn 0x8B
push xc xn 0x40
push xc xn 0x20
push xc xn 0x48
push xc xn 0x8B
push xc xn 0x70
push xc xn 0x78
push xc xn 0x31
push xc xn 0xD2
push xc xn 0x49
push xc xn 0x8D
push xc xn 0xBF
pack xc xn tat
push xc xn 0x0F
push xc xn 0xB7
push xc xn 0x06
push xc xn 0x83
push xc xn 0xF8
push xc xn 0x20
push xc xn 0x74
push xc xn 0x05
push xc xn 0x83
push xc xn 0xF8
push xc xn 0x09
push xc xn 0x75
push xc xn 0x06
push xc xn 0x48
push xc xn 0x83
push xc xn 0xC6
push xc xn 0x02
push xc xn 0xEB
push xc xn 0xED
push xc xn 0x85
push xc xn 0xC0
push xc xn 0x74
push xc xn 0x4B
push xc xn 0x45
push xc xn 0x31
push xc xn 0xC9
push xc xn 0x0F
push xc xn 0xB7
push xc xn 0x06
push xc xn 0x85
push xc xn 0xC0
push xc xn 0x74
push xc xn 0x35
push xc xn 0x83
push xc xn 0xF8
push xc xn 0x22
push xc xn 0x75
push xc xn 0x06
push xc xn 0x41
push xc xn 0x83
push xc xn 0xF1
push xc xn 0x01
push xc xn 0xEB
push xc xn 0x24
push xc xn 0x45
push xc xn 0x85
push xc xn 0xC9
push xc xn 0x75
push xc xn 0x0A
push xc xn 0x83
push xc xn 0xF8
push xc xn 0x20
push xc xn 0x74
push xc xn 0x20
push xc xn 0x83
push xc xn 0xF8
push xc xn 0x09
push xc xn 0x74
push xc xn 0x1B
push xc xn 0x85
push xc xn 0xC9
push xc xn 0x75
push xc xn 0x11
set xr 2
set xl tn
sub xl 1
set xcc 0x83
do xw_cmp
push xc xn 0x88
push xc xn 0x04
push xc xn 0x17
push xc xn 0xFF
push xc xn 0xC2
push xc xn 0x48
push xc xn 0x83
push xc xn 0xC6
push xc xn 0x02
push xc xn 0xEB
push xc xn 0xC4
push xc xn 0x85
push xc xn 0xC9
push xc xn 0x74
push xc xn 0x04
push xc xn 0xFF
push xc xn 0xC9
push xc xn 0xEB
push xc xn 0xA2
push xc xn 0xC6
push xc xn 0x04
push xc xn 0x17
push xc xn 0x00
push xc xn 0x41
push xc xn 0x89
push xc xn 0x97
pack xc xn atv
slide wx_next
vibe lx_arg
push xc xn 0x31
push xc xn 0xD2
push xc xn 0x41
push xc xn 0x3B
push xc xn 0x87
push xc xn 0xA0
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x73
push xc xn 0x31
push xc xn 0x49
push xc xn 0x8B
push xc xn 0xB7
push xc xn 0x98
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x48
push xc xn 0x8B
push xc xn 0x34
push xc xn 0xC6
push xc xn 0x49
push xc xn 0x8D
push xc xn 0xBF
pack xc xn tat
push xc xn 0x0F
push xc xn 0xB6
push xc xn 0x04
push xc xn 0x16
push xc xn 0x85
push xc xn 0xC0
push xc xn 0x74
push xc xn 0x13
set xr 2
set xl tn
sub xl 1
set xcc 0x83
do xw_cmp
push xc xn 0x88
push xc xn 0x04
push xc xn 0x17
push xc xn 0xFF
push xc xn 0xC2
push xc xn 0xEB
push xc xn 0xE5
push xc xn 0xC6
push xc xn 0x04
push xc xn 0x17
push xc xn 0x00
push xc xn 0x41
push xc xn 0x89
push xc xn 0x97
pack xc xn atv
slide wx_next
vibe wx_slurp
if ntok != 4 wrongparts
set ti 2
do gettape
do xf_nul
set fxa tat
set ti 1
do gettape
set fxb tat
set fxn tn
set ti 3
do getslot
set fxt sa
if elf = 1 lx_slurp
push xc xn 0x48
push xc xn 0x89
push xc xn 0xE3
push xc xn 0x48
push xc xn 0x83
push xc xn 0xE4
push xc xn 0xF0
push xc xn 0x48
push xc xn 0x81
push xc xn 0xEC
push xc xn 0x60
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x8F
pack xc xn fxa
push xc xn 0xBA
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x80
push xc xn 0x41
push xc xn 0xB8
push xc xn 0x01
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x45
push xc xn 0x31
push xc xn 0xC9
push xc xn 0x48
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x20
push xc xn 0x03
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x48
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x28
push xc xn 0x80
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x48
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x30
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
set xk 5
do xw_call
push xc xn 0x48
push xc xn 0x89
push xc xn 0x44
push xc xn 0x24
push xc xn 0x40
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x48
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x48
push xc xn 0x83
push xc xn 0xF8
push xc xn 0xFF
push xc xn 0x75
push xc xn 0x07
push xc xn 0xB8
push xc xn 0xFF
push xc xn 0xFF
push xc xn 0xFF
push xc xn 0xFF
push xc xn 0xEB
push xc xn 0x53
push xc xn 0x48
push xc xn 0x8B
push xc xn 0x4C
push xc xn 0x24
push xc xn 0x40
push xc xn 0x8B
push xc xn 0x44
push xc xn 0x24
push xc xn 0x48
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x97
pack xc xn fxb
push xc xn 0x48
push xc xn 0x01
push xc xn 0xC2
push xc xn 0x41
push xc xn 0xB8
pack xc xn fxn
push xc xn 0x41
push xc xn 0x29
push xc xn 0xC0
push xc xn 0x74
push xc xn 0x26
push xc xn 0x4C
push xc xn 0x8D
push xc xn 0x4C
push xc xn 0x24
push xc xn 0x50
push xc xn 0x48
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x20
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
set xk 4
do xw_call
push xc xn 0x85
push xc xn 0xC0
push xc xn 0x74
push xc xn 0x0E
push xc xn 0x8B
push xc xn 0x44
push xc xn 0x24
push xc xn 0x50
push xc xn 0x85
push xc xn 0xC0
push xc xn 0x74
push xc xn 0x06
push xc xn 0x01
push xc xn 0x44
push xc xn 0x24
push xc xn 0x48
push xc xn 0xEB
push xc xn 0xBC
push xc xn 0x48
push xc xn 0x8B
push xc xn 0x4C
push xc xn 0x24
push xc xn 0x40
set xk 6
do xw_call
push xc xn 0x8B
push xc xn 0x44
push xc xn 0x24
push xc xn 0x48
push xc xn 0x48
push xc xn 0x89
push xc xn 0xDC
push xc xn 0x41
push xc xn 0x89
push xc xn 0x87
pack xc xn fxt
slide wx_next
vibe wx_dump
if ntok != 5 wrongparts
set ti 3
do gettape
do xf_nul
set fxa tat
set ti 1
do gettape
set fxb tat
set fxn tn
set ti 4
do getslot
set fxt sa
set ti 2
do getarg
set xr 0
do xw_load
set xr 0
set xl fxn
set xcc 135
do xw_cmp
if elf = 1 lx_dump
push xc xn 0x48
push xc xn 0x89
push xc xn 0xE3
push xc xn 0x48
push xc xn 0x83
push xc xn 0xE4
push xc xn 0xF0
push xc xn 0x48
push xc xn 0x81
push xc xn 0xEC
push xc xn 0x60
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x89
push xc xn 0x44
push xc xn 0x24
push xc xn 0x58
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x8F
pack xc xn fxa
push xc xn 0xBA
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x40
push xc xn 0x45
push xc xn 0x31
push xc xn 0xC0
push xc xn 0x45
push xc xn 0x31
push xc xn 0xC9
push xc xn 0x48
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x20
push xc xn 0x02
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x48
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x28
push xc xn 0x80
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x48
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x30
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
set xk 5
do xw_call
push xc xn 0x48
push xc xn 0x89
push xc xn 0x44
push xc xn 0x24
push xc xn 0x40
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x48
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x48
push xc xn 0x83
push xc xn 0xF8
push xc xn 0xFF
push xc xn 0x75
push xc xn 0x04
push xc xn 0x31
push xc xn 0xC0
push xc xn 0xEB
push xc xn 0x5C
push xc xn 0x48
push xc xn 0x8B
push xc xn 0x4C
push xc xn 0x24
push xc xn 0x40
push xc xn 0x8B
push xc xn 0x44
push xc xn 0x24
push xc xn 0x48
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x97
pack xc xn fxb
push xc xn 0x48
push xc xn 0x01
push xc xn 0xC2
push xc xn 0x44
push xc xn 0x8B
push xc xn 0x44
push xc xn 0x24
push xc xn 0x58
push xc xn 0x41
push xc xn 0x29
push xc xn 0xC0
push xc xn 0x74
push xc xn 0x26
push xc xn 0x4C
push xc xn 0x8D
push xc xn 0x4C
push xc xn 0x24
push xc xn 0x50
push xc xn 0x48
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x20
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
set xk 1
do xw_call
push xc xn 0x85
push xc xn 0xC0
push xc xn 0x74
push xc xn 0x0E
push xc xn 0x8B
push xc xn 0x44
push xc xn 0x24
push xc xn 0x50
push xc xn 0x85
push xc xn 0xC0
push xc xn 0x74
push xc xn 0x06
push xc xn 0x01
push xc xn 0x44
push xc xn 0x24
push xc xn 0x48
push xc xn 0xEB
push xc xn 0xBD
push xc xn 0x48
push xc xn 0x8B
push xc xn 0x4C
push xc xn 0x24
push xc xn 0x40
set xk 6
do xw_call
push xc xn 0x8B
push xc xn 0x44
push xc xn 0x24
push xc xn 0x48
push xc xn 0x3B
push xc xn 0x44
push xc xn 0x24
push xc xn 0x58
push xc xn 0x0F
push xc xn 0x94
push xc xn 0xC0
push xc xn 0x0F
push xc xn 0xB6
push xc xn 0xC0
push xc xn 0x48
push xc xn 0x89
push xc xn 0xDC
push xc xn 0x41
push xc xn 0x89
push xc xn 0x87
pack xc xn fxt
slide wx_next
-- x86-64 builders
vibe xw_fix
drop fixP nf xn
drop fixK nf fk
drop fixA nf fa
drop fixB nf fb
drop fixN nf lineno
add nf 1
done
vibe xw_idxcheck
if ak != 0 xic_end
if av >= bn idxpast
vibe xic_end
done
vibe xw_load
if ak = 1 xwl_slot
set t 0xB8
add t xr
push xc xn t
pack xc xn av
done
vibe xwl_slot
push xc xn 0x41
push xc xn 0x8B
set t xr
shl t 3
or t 0x87
push xc xn t
pack xc xn av
done
vibe xw_store
push xc xn 0x41
push xc xn 0x89
set t xr
shl t 3
or t 0x87
push xc xn t
pack xc xn xo
done
vibe xw_lea
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x97
pack xc xn eb
done
vibe xw_cmp
if xr < 8 xwc_lo
push xc xn 0x41
vibe xwc_lo
push xc xn 0x81
set t xr
and t 7
or t 0xF8
push xc xn t
pack xc xn xl
push xc xn 0x0F
push xc xn xcc
set fk 4
set fa 0
set fb 0
do xw_fix
pack xc xn 0
done
vibe xw_call
push xc xn 0xFF
push xc xn 0x15
set fk 5
set fa xk
set fb 0
do xw_fix
pack xc xn 0
done
vibe xw_jlabel
grab fa tokS ti
grab fb tokL ti
set fk 0
do xw_fix
pack xc xn 0
done
vibe xw_lit
set fk 2
set fb 0
do xw_fix
pack xc xn 0
done
-- foreign calls on the Mac: plug opens a library with dlopen, hook finds a function with dlsym, ring calls it by the arm64 rules
vibe w_plug
if ntok != 3 wrongparts
set ti 1
do gettape
if tn < 8 ffirange
set mfo tat
set ti 2
do xf_name
set fa wlit
set ar 0
do e_adr
push code pc 0x52800041
set nr 17
set nv fbase
do e_num
push code pc 0xF8716B90
push code pc 0xD63F0200
do m_found
set nr 17
set nv mfo
do e_num
push code pc 0xF8316B80
slide e_next
vibe w_hook
if ntok != 4 wrongparts
set ti 1
do gettape
if tn < 8 ffirange
set mfo tat
set ti 2
do gettape
if tn < 8 ffirange
set nr 17
set nv tat
do e_num
push code pc 0xF8716B80
set ti 3
do xf_name
set fa wlit
set ar 1
do e_adr
set nr 17
set nv fbase
add nv 8
do e_num
push code pc 0xF8716B90
push code pc 0xD63F0200
do m_found
set nr 17
set nv mfo
do e_num
push code pc 0xF8316B80
slide e_next
vibe m_found
push code pc 0xF100001F
set bc 0
do e_btrap
done
vibe w_aim
if ntok != 3 wrongparts
set ti 2
do xf_span
set mreg 0
do m_load
set ti 1
do xf_span
if fxd = 1 badname
do gettape
set t fxo
add t 8
if t > tn ffirange
set nv tat
add nv fxo
set nr 17
do e_num
push code pc 0xF8316B80
slide e_next
vibe w_ring
if ntok < 3 wrongparts
set mns 0
set mvar 0
set ti 3
vibe mr_count
if ti >= ntok mr_counted
do m_marker
if mtc = 1 mr_mark
add mns mvar
add ti 1
slide mr_count
vibe mr_mark
set mvar 1
add ti 1
slide mr_count
vibe mr_counted
set mstk mns
mul mstk 8
add mstk 15
and mstk 0xFFF0
if mstk = 0 mr_go
set ins mstk
shl ins 10
or ins 0xD10003FF
push code pc ins
vibe mr_go
set mni 0
set mnf 0
set mki 0
set mvar 0
set ti 3
vibe mr_loop
if ti >= ntok mr_call
do m_marker
if mtc = 1 mr_varon
do xf_span
if mvar = 1 mr_stack
if fxf != 0 mr_float
if mni >= 8 toomany
set mreg mni
do m_load
add mni 1
add ti 1
slide mr_loop
vibe mr_float
if mnf >= 8 toomany
set mreg mnf
do m_load
add mnf 1
add ti 1
slide mr_loop
vibe mr_stack
if fxf != 0 badname
set mreg 9
do m_load
set ins mki
shl ins 10
or ins 0xF90003E9
push code pc ins
add mki 1
add ti 1
slide mr_loop
vibe mr_varon
set mvar 1
add ti 1
slide mr_loop
vibe mr_call
set ti 1
do gettape
if tn < 8 ffirange
set nr 17
set nv tat
do e_num
push code pc 0xF8716B90
push code pc 0xD63F0200
if mstk = 0 mr_ret
set ins mstk
shl ins 10
or ins 0x910003FF
push code pc ins
vibe mr_ret
set ti 2
do xf_span
do lookname
if si = 0xFFFFFFFF unknownname
grab fxk symK si
grab fxa symA si
if fxk = 0 mr_rslot
if fxk != 2 wrongkind
grab fxb symN si
set t fxo
add t 8
if t > fxb ffirange
add fxa fxo
set nr 17
set nv fxa
do e_num
if fxf = 2 mr_rdouble
push code pc 0xF8316B80
slide e_next
vibe mr_rdouble
push code pc 0xFC316B80
slide e_next
vibe mr_rslot
if fxo != 0 ffirange
if fxd = 1 wrongkind
if fxf != 3 mr_rint
push code pc 0x1E780000
vibe mr_rint
set pr 0
set po fxa
do e_str
slide e_next
vibe m_marker
set mtc 0
grab t tokL ti
if t != 3 mm_end
grab t tokS ti
grab t src t
if t != '. mm_end
set mtc 1
vibe mm_end
done
vibe m_load
if fxd = 1 ml_deref
do lookname
if si = 0xFFFFFFFF ml_val
grab fxk symK si
if fxk = 0 ml_val
grab fxa symA si
grab fxb symN si
if fxk = 2 ml_blk
mul fxb 4
vibe ml_blk
if fxo >= fxb ffirange
add fxa fxo
set nr 17
set nv fxa
do e_num
set ins mreg
or ins 0x8B110380
push code pc ins
done
vibe ml_val
if fxo != 0 ffirange
do getarg
if fxf != 0 ml_fval
set lr mreg
do e_load
done
vibe ml_fval
set lr 17
do e_load
set ins mreg
or ins 0x1E270220
if fxf = 1 ml_fput
set ins mreg
or ins 0x1E620220
vibe ml_fput
push code pc ins
done
vibe ml_deref
do gettape
set t fxo
add t 8
if t > tn ffirange
set nv tat
add nv fxo
set nr 17
do e_num
set ins mreg
if fxf = 2 ml_dd
or ins 0xF8716B80
push code pc ins
done
vibe ml_dd
or ins 0xFC716B80
push code pc ins
done
-- Linux on arm64: the Mac instructions, Linux system calls through small stubs, an ELF file
vibe la_calls
set nstub 0
set lai 1
vibe la_find
if lai >= pc la_emit
grab lax code lai
if lax != 0xD4001001 la_find_next
set lat lai
sub lat 1
grab lay code lat
and laz lay 0xFFE0001F
if laz != 0xD2800010 la_noreg
shr lan lay 5
and lan 0xFFFF
do la_slot
vibe la_find_next
add lai 1
slide la_find
vibe la_emit
set laorig pc
set lak 0
vibe la_emit_next
if lak >= nstub la_patch
grab lan stubN lak
drop stubP lak pc
do la_stub
add lak 1
slide la_emit_next
vibe la_patch
set lai 1
vibe la_patch_scan
if lai >= laorig la_patched
grab lax code lai
if lax != 0xD4001001 la_patch_next
set lat lai
sub lat 1
grab lay code lat
shr lan lay 5
and lan 0xFFFF
do la_slot
grab lap stubP lak
drop code lat 0x10000050
set lad lap
sub lad lai
and lad 0x3FFFFFF
or lad 0x14000000
drop code lai lad
vibe la_patch_next
add lai 1
slide la_patch_scan
vibe la_patched
done
vibe la_slot
set lak 0
vibe la_slot_scan
if lak >= nstub la_slot_new
grab lam stubN lak
if lam = lan la_slot_found
add lak 1
slide la_slot_scan
vibe la_slot_new
if nstub >= 16 la_unsupported
drop stubN nstub lan
set lak nstub
add nstub 1
vibe la_slot_found
done
vibe la_stub
if lan = 1 las_exit
if lan = 2 las_fork
if lan = 3 las_read
if lan = 4 las_write
if lan = 5 las_open
if lan = 6 las_close
if lan = 7 las_wait
if lan = 10 las_unlink
if lan = 230 las_nap
if lan = 39 las_parent
if lan = 197 las_map
slide la_unsupported
vibe las_exit
set lal 94
slide las_direct
vibe las_parent
set lal 173
slide las_direct
vibe las_read
set lal 63
slide las_direct
vibe las_write
set lal 64
slide las_direct
vibe las_close
set lal 57
slide las_direct
vibe las_wait
set lal 260
vibe las_direct
push code pc 0xA9BF0FE8
set ins lal
shl ins 5
or ins 0xD2800008
push code pc ins
push code pc 0xD4000001
push code pc 0xB13FFC1F
push code pc 0xA8C10FE8
push code pc 0xD61F0200
done
vibe las_open
push code pc 0xA9BF0FE8
push code pc 0xA9BF2BE9
push code pc 0xA9BF0BE1
push code pc 0xAA0203E3
push code pc 0x92400429
push code pc 0xD349242A
push code pc 0xAA0A1929
push code pc 0xD34A282A
push code pc 0xAA0A2529
push code pc 0xD34B2C2A
push code pc 0xAA0A1D29
push code pc 0xD3430C2A
push code pc 0xAA0A2929
push code pc 0xD342082A
push code pc 0xAA0A2D29
push code pc 0xAA0903E2
push code pc 0xAA0003E1
push code pc 0x92800C60
push code pc 0xD2800708
push code pc 0xD4000001
push code pc 0xB13FFC1F
push code pc 0xA8C10BE1
push code pc 0xA8C12BE9
push code pc 0xA8C10FE8
push code pc 0xD61F0200
done
vibe las_unlink
push code pc 0xA9BF0FE8
push code pc 0xA9BF0BE1
push code pc 0xAA0003E1
push code pc 0x92800C60
push code pc 0xD2800002
push code pc 0xD2800468
push code pc 0xD4000001
push code pc 0xB13FFC1F
push code pc 0xA8C10BE1
push code pc 0xA8C10FE8
push code pc 0xD61F0200
done
vibe las_fork
push code pc 0xA9BF0FE8
push code pc 0xD2800220
push code pc 0xD2800001
push code pc 0xD2801B88
push code pc 0xD4000001
push code pc 0xF100001F
push code pc 0x9A9F17E1
push code pc 0xB13FFC1F
push code pc 0xA8C10FE8
push code pc 0xD61F0200
done
vibe las_nap
push code pc 0xA9BF0FE8
push code pc 0xA9BF2BE9
push code pc 0xA9BF0BE1
push code pc 0x52807D09
push code pc 0x1AC9084A
push code pc 0x1B098949
push code pc 0xD2884801
push code pc 0xF2A001E1
push code pc 0x9B017D29
push code pc 0xA9BF27EA
push code pc 0x910003E0
push code pc 0xD2800001
push code pc 0xD2800CA8
push code pc 0xD4000001
push code pc 0x910043FF
push code pc 0xB13FFC1F
push code pc 0xA8C10BE1
push code pc 0xA8C12BE9
push code pc 0xA8C10FE8
push code pc 0xD61F0200
done
vibe las_map
push code pc 0xA9BF0FE8
push code pc 0xA9BF2BE9
push code pc 0x92401069
push code pc 0xD347FC6A
push code pc 0x927B014A
push code pc 0xAA0A0123
push code pc 0xD2801BC8
push code pc 0xD4000001
push code pc 0xB13FFC1F
push code pc 0xA8C12BE9
push code pc 0xA8C10FE8
push code pc 0xD61F0200
done
vibe la_image
set op 0
pack out op 0x464C457F
pack out op 0x00010102
pack out op 0
pack out op 0
pack out op 0x00B70002
pack out op 1
pack out op 0x400400
pack out op 0
pack out op 64
pack out op 0
pack out op 0
pack out op 0
pack out op 0
pack out op 0x00380040
pack out op 3
pack out op 0
set fsz codelen
add fsz lp
add fsz 1024
pack out op 1
pack out op 5
pack out op 0
pack out op 0
pack out op 0x400000
pack out op 0
pack out op 0x400000
pack out op 0
pack out op fsz
pack out op 0
pack out op fsz
pack out op 0
pack out op 0x4000
pack out op 0
pack out op 1
pack out op 6
pack out op 0
pack out op 0
set t 0x400000
add t textsize
pack out op t
pack out op 0
pack out op t
pack out op 0
pack out op 0
pack out op 0
pack out op datasize
pack out op 0
pack out op 0x4000
pack out op 0
pack out op 0x6474E551
pack out op 6
set i 0
vibe la_zero
if i >= 12 la_code
pack out op 0
add i 1
slide la_zero
vibe la_code
vibe la_pad
if op >= 1024 la_words
push out op 0
slide la_pad
vibe la_words
set i 0
vibe la_word
if i >= pc la_text
grab x code i
pack out op x
add i 1
slide la_word
vibe la_text
copy out op lit 0 lp
do vibe_done
dump out op outpath ok
if ok = 0 cantwrite
dip 0
vibe la_noreg
set ma 0
ink msg ma yap: a system call without its number in x16, linux arm64 cannot place it
slide m_end
vibe la_unsupported
set ma 0
ink msg ma not on linux arm64 yet: system call\s
num msg ma lan
ink msg ma \s(raw keys and other Mac-only calls)
slide m_end
vibe la_noimports
set ma 0
ink msg ma not on linux arm64 yet: window, sound and 3D words
slide m_end
-- Linux on x86-64: a static ELF program, bytes written directly
vibe lx_slurp
push xc xn 0x49
push xc xn 0x8D
push xc xn 0xBF
pack xc xn fxa
push xc xn 0x31
push xc xn 0xF6
push xc xn 0x31
push xc xn 0xD2
push xc xn 0xB8
push xc xn 0x02
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x0F
push xc xn 0x05
push xc xn 0x85
push xc xn 0xC0
push xc xn 0x79
push xc xn 0x07
push xc xn 0xBA
push xc xn 0xFF
push xc xn 0xFF
push xc xn 0xFF
push xc xn 0xFF
push xc xn 0xEB
push xc xn 0x33
push xc xn 0x41
push xc xn 0x89
push xc xn 0xC4
push xc xn 0x31
push xc xn 0xDB
push xc xn 0x44
push xc xn 0x89
push xc xn 0xE7
push xc xn 0x49
push xc xn 0x8D
push xc xn 0xB7
pack xc xn fxb
push xc xn 0x48
push xc xn 0x01
push xc xn 0xDE
push xc xn 0xBA
pack xc xn fxn
push xc xn 0x29
push xc xn 0xDA
push xc xn 0x74
push xc xn 0x0C
push xc xn 0x31
push xc xn 0xC0
push xc xn 0x0F
push xc xn 0x05
push xc xn 0x85
push xc xn 0xC0
push xc xn 0x7E
push xc xn 0x04
push xc xn 0x01
push xc xn 0xC3
push xc xn 0xEB
push xc xn 0xDE
push xc xn 0x44
push xc xn 0x89
push xc xn 0xE7
push xc xn 0xB8
push xc xn 0x03
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x0F
push xc xn 0x05
push xc xn 0x89
push xc xn 0xDA
push xc xn 0x41
push xc xn 0x89
push xc xn 0x97
pack xc xn fxt
slide wx_next
vibe lx_dump
push xc xn 0x89
push xc xn 0xC3
push xc xn 0x49
push xc xn 0x8D
push xc xn 0xBF
pack xc xn fxa
push xc xn 0xB8
push xc xn 0x57
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x0F
push xc xn 0x05
push xc xn 0x49
push xc xn 0x8D
push xc xn 0xBF
pack xc xn fxa
push xc xn 0xBE
push xc xn 0x41
push xc xn 0x02
push xc xn 0x00
push xc xn 0x00
push xc xn 0xBA
push xc xn 0xED
push xc xn 0x01
push xc xn 0x00
push xc xn 0x00
push xc xn 0xB8
push xc xn 0x02
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x0F
push xc xn 0x05
push xc xn 0x31
push xc xn 0xD2
push xc xn 0x85
push xc xn 0xC0
push xc xn 0x78
push xc xn 0x26
push xc xn 0x41
push xc xn 0x89
push xc xn 0xC4
push xc xn 0x89
push xc xn 0xC7
push xc xn 0x49
push xc xn 0x8D
push xc xn 0xB7
pack xc xn fxb
push xc xn 0x89
push xc xn 0xDA
push xc xn 0xB8
push xc xn 0x01
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x0F
push xc xn 0x05
push xc xn 0x31
push xc xn 0xD2
push xc xn 0x39
push xc xn 0xD8
push xc xn 0x0F
push xc xn 0x94
push xc xn 0xC2
push xc xn 0x44
push xc xn 0x89
push xc xn 0xE7
push xc xn 0xB8
push xc xn 0x03
push xc xn 0x00
push xc xn 0x00
push xc xn 0x00
push xc xn 0x0F
push xc xn 0x05
push xc xn 0x41
push xc xn 0x89
push xc xn 0x97
pack xc xn fxt
slide wx_next
vibe lx_yap
set wlit lp
do e_lit
push lit lp 10
add tl 1
push xc xn 0x48
push xc xn 0x8D
push xc xn 0x35
set fa wlit
do xw_lit
push xc xn 0xBA
pack xc xn tl
slide lx_stdout
vibe lx_spill
push xc xn 0x89
push xc xn 0xC2
push xc xn 0x49
push xc xn 0x8D
push xc xn 0xB7
pack xc xn tat
vibe lx_stdout
push xc xn 0xBF
pack xc xn lxfd
push xc xn 0xB8
pack xc xn 1
push xc xn 0x0F
push xc xn 0x05
slide wx_next
vibe lx_nap
push xc xn 0x31
push xc xn 0xD2
push xc xn 0xB9
pack xc xn 1000
push xc xn 0xF7
push xc xn 0xF1
push xc xn 0x69
push xc xn 0xD2
pack xc xn 1000000
push xc xn 0x52
push xc xn 0x50
push xc xn 0x48
push xc xn 0x89
push xc xn 0xE7
push xc xn 0x31
push xc xn 0xF6
push xc xn 0xB8
pack xc xn 35
push xc xn 0x0F
push xc xn 0x05
push xc xn 0x48
push xc xn 0x83
push xc xn 0xC4
push xc xn 0x10
slide wx_next
vibe lx_raw
if ntok != 1 wrongparts
push xc xn 0x41
push xc xn 0x83
push xc xn 0x7F
push xc xn 0x04
push xc xn 0x00
push xc xn 0x75
set op xn
push xc xn 0
push xc xn 0x31
push xc xn 0xFF
push xc xn 0xBE
pack xc xn 0x5401
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x57
push xc xn 0x08
push xc xn 0xB8
pack xc xn 16
push xc xn 0x0F
push xc xn 0x05
push xc xn 0x85
push xc xn 0xC0
push xc xn 0x75
set atv xn
push xc xn 0
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x77
push xc xn 0x08
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x7F
push xc xn 0x40
push xc xn 0xB9
pack xc xn 36
push xc xn 0xF3
push xc xn 0xA4
push xc xn 0x41
push xc xn 0x83
push xc xn 0x67
push xc xn 0x4C
push xc xn 0xF4
push xc xn 0x41
push xc xn 0xC6
push xc xn 0x47
push xc xn 0x56
push xc xn 0x00
push xc xn 0x41
push xc xn 0xC6
push xc xn 0x47
push xc xn 0x55
push xc xn 0x00
push xc xn 0x31
push xc xn 0xFF
push xc xn 0xBE
pack xc xn 0x5402
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x57
push xc xn 0x40
push xc xn 0xB8
pack xc xn 16
push xc xn 0x0F
push xc xn 0x05
push xc xn 0x85
push xc xn 0xC0
push xc xn 0x41
push xc xn 0x0F
push xc xn 0x94
push xc xn 0x47
push xc xn 0x04
set t xn
sub t op
sub t 1
drop xc op t
set t xn
sub t atv
sub t 1
drop xc atv t
slide wx_next
vibe lx_peep
if ntok != 4 wrongparts
set ti 1
do gettape
set ti 2
do getarg
set xr 0
do xw_load
set xr 0
set xl tn
set xcc 135
do xw_cmp
push xc xn 0x41
push xc xn 0x89
push xc xn 0xC4
push xc xn 0x48
push xc xn 0x83
push xc xn 0xEC
push xc xn 0x08
push xc xn 0x48
push xc xn 0xC7
push xc xn 0x04
push xc xn 0x24
pack xc xn 0
push xc xn 0x66
push xc xn 0xC7
push xc xn 0x44
push xc xn 0x24
push xc xn 0x04
push xc xn 0x01
push xc xn 0x00
push xc xn 0x48
push xc xn 0x89
push xc xn 0xE7
push xc xn 0xBE
pack xc xn 1
push xc xn 0x31
push xc xn 0xD2
push xc xn 0xB8
pack xc xn 7
push xc xn 0x0F
push xc xn 0x05
push xc xn 0x48
push xc xn 0x83
push xc xn 0xC4
push xc xn 0x08
push xc xn 0x85
push xc xn 0xC0
push xc xn 0x7E
push xc xn 0x10
push xc xn 0x31
push xc xn 0xFF
push xc xn 0x49
push xc xn 0x8D
push xc xn 0xB7
pack xc xn tat
push xc xn 0x44
push xc xn 0x89
push xc xn 0xE2
push xc xn 0x31
push xc xn 0xC0
push xc xn 0x0F
push xc xn 0x05
push xc xn 0x31
push xc xn 0xD2
push xc xn 0x85
push xc xn 0xC0
push xc xn 0x0F
push xc xn 0x48
push xc xn 0xC2
set ti 3
do getslot
set xr 0
set xo sa
do xw_store
slide wx_next
vibe lx_dip
do lx_exit
slide wx_next
vibe lx_exit
if rawf = 0 lx_exit_code
push xc xn 0x41
push xc xn 0x83
push xc xn 0x7F
push xc xn 0x04
push xc xn 0x00
push xc xn 0x74
push xc xn 0x12
push xc xn 0x31
push xc xn 0xFF
push xc xn 0xBE
pack xc xn 0x5402
push xc xn 0x49
push xc xn 0x8D
push xc xn 0x57
push xc xn 0x08
push xc xn 0xB8
pack xc xn 16
push xc xn 0x0F
push xc xn 0x05
vibe lx_exit_code
push xc xn 0xBF
pack xc xn dv
push xc xn 0xB8
pack xc xn 60
push xc xn 0x0F
push xc xn 0x05
done
vibe lx_end
set dv 0
do lx_exit
set trappos xn
set wlit lp
ink lit lp yap: out of bounds (or arg/file bigger than its tape). --debug\s\n
push xc xn 0x48
push xc xn 0x8D
push xc xn 0x35
set fa wlit
do xw_lit
push xc xn 0xBA
pack xc xn 64
push xc xn 0xBF
pack xc xn 2
push xc xn 0xB8
pack xc xn 1
push xc xn 0x0F
push xc xn 0x05
set dv 70
do lx_exit
set textrva 0x4000E8
set i 0
slide wr_next
vibe lx_image
set total xn
add total lp
add total 232
set op 0
pack out op 0x464c457f
pack out op 0x10102
pack out op 0
pack out op 0
pack out op 0x3e0002
pack out op 1
pack out op 0x4000e8
pack out op 0
pack out op 0x40
pack out op 0
pack out op 0
pack out op 0
pack out op 0
pack out op 0x380040
pack out op 3
pack out op 0
pack out op 1
pack out op 5
pack out op 0
pack out op 0
pack out op 0x400000
pack out op 0
pack out op 0x400000
pack out op 0
pack out op total
pack out op 0
pack out op total
pack out op 0
pack out op 0x1000
pack out op 0
pack out op 1
pack out op 6
pack out op 0
pack out op 0
pack out op 0x600000
pack out op 0
pack out op 0x600000
pack out op 0
pack out op 0
pack out op 0
pack out op datasize
pack out op 0
pack out op 0x1000
pack out op 0
pack out op 0x6474e551
pack out op 6
pack out op 0
pack out op 0
pack out op 0
pack out op 0
pack out op 0
pack out op 0
pack out op 0
pack out op 0
pack out op 0
pack out op 0
pack out op 0x10
pack out op 0
copy out op xc 0 xn
copy out op lit 0 lp
do vibe_done
dump out op outpath ok
if ok = 0 cantwrite
if listMode != 0 listing
dip 0
-- teaching commands: yap help, yap words, yap word name, yap example
vibe teach_gate
grab c inpath 0
if got = 4 tg_four
if got = 5 tg_five
if got = 7 tg_seven
done
vibe tg_four
grab tgc inpath 1
grab tgd inpath 2
grab tge inpath 3
if c != 'h tg_word
if tgc != 'e tg_none
if tgd != 'l tg_none
if tge = 'p teach_help
vibe tg_none
done
vibe tg_word
if c != 'w tg_none
if tgc != 'o tg_none
if tgd != 'r tg_none
if tge = 'd teach_word
done
vibe tg_five
grab tgc inpath 4
if c != 'w tg_none
if tgc = 's teach_words
done
vibe tg_seven
grab tgc inpath 6
if c != 'e tg_none
if tgc = 'e teach_example
done
vibe teach_help
set ma 0
ink msg ma yap builds Yap straight to machine code. no compiler pipeline, no runtime, no cap.\n\n
ink msg ma \s\s./yap app.yap app\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sMac, Apple Silicon, signed\n
ink msg ma \s\s./yap app.yap app.exe windows\s\s\s\sWindows x86-64\n
ink msg ma \s\s./yap app.yap app.elf linux\s\s\s\s\s\sLinux x86-64, static\n
ink msg ma \s\s./yap app.yap app linux-arm64\s\sLinux arm64, static\n\n
ink msg ma write x = a + b * 2, if a < b { }, while, for i in 0..n { }, print a, "text" and one word per line for the rest (yap words).\n
ink msg ma names are made the first time they get a value. numbers are unsigned 32-bit and wrap around. stash, row and tape still declare names up front.\n
ink msg ma a part is vibe name ... done, run it with do name. ./yap app.yap --lowered shows the plain words a program becomes.\n\n
ink msg ma \s\syap words\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\severy word, one line each\n
ink msg ma \s\syap word set\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sone word\n
ink msg ma \s\syap example\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sa whole program to copy\n
ink msg ma \s\s./yap app.yap --map\s\s\s\s\s\s\s\s\s\s\s\sparts, blocks and calls with byte costs\n
ink msg ma \s\s./yap app.yap --symbols\s\s\s\s\s\s\s\s\severy value, block and part with its line\n
ink msg ma \s\s./yap app.yap --find text\s\s\s\s\s\s\s\slines containing text\n
ink msg ma \s\s./yap app.yap --uses name\s\s\s\s\s\s\s\swhere a name is declared, written and read\n
ink msg ma \s\s./yap app.yap --part name\s\s\s\s\s\s\s\sone part, line by line\n
ink msg ma \s\s./yap app.yap --brief name\s\s\s\s\s\s\sone line: definition, reads, writes, calls, write sites\n
ink msg ma \s\s./yap app.yap --writes name\s\s\s\s\s\severy line that writes name\n
ink msg ma \s\s./yap app.yap --color\s\s\s\s\s\s\s\s\s\s\s\ssource with colors, - reads stdin\n
ink msg ma \s\s./yap app.yap --spans\s\s\s\s\s\s\s\s\s\s\s\sline start size kind for every token\n
ink msg ma \s\s./yap app.yap out mac lines\s\s\s\s\s\sline to byte map of the built file\n
ink msg ma \s\s./yap app.yap --debug out\s\s\s\s\s\s\s\sa build that names the source line when a check fails\n
spill msg ma
dip 0
vibe teach_fill
set thl 0
ink helpt thl x = a + b * 2\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sa name is made the first time it gets a value; + - * / % & | ^ << >> ~ and ( ); numbers are unsigned 32-bit and wrap | e.g. total = total + n * 2\n
ink helpt thl x += v\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\salso -= *= /= %= &= |= ^= <<= >>=, and x++ x-- | e.g. count++\n
ink helpt thl t[i] = v\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sone byte of a tape or one number of a row; a new name used with [ ] is a 16 MB byte tape, so declare row r n for numbers | e.g. buf[i] = c - 32\n
ink helpt thl if a < b { ... }\s\s\s\s\s\s\s\s\s\s\s\s== != < <= > >=, && || !, then } else { or } else if c {. the block can sit on one line | e.g. if c == 10 { lines++ }\n
ink helpt thl while a < b { ... }\s\s\s\s\s\s\s\s\srepeat while it holds; break leaves, continue starts the next round; loop { } repeats until break | e.g. while i < n { i++ }\n
ink helpt thl for i in a..b { ... }\s\s\s\s\s\s\si goes from a up to b-1; also for i = 0; i < n; i += 2 { } | e.g. for i in 0..n { sum += d[i] }\n
ink helpt thl print a, "text", t[s:e]\s\s\s\s\snumbers in decimal, text, or bytes s..e-1 of a tape, joined by spaces, then a newline | e.g. print "total", total\n
ink helpt thl slurp t 1 n\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sread the file named by argument 1 into t; n = its size; exits with 1 when it cannot be read | e.g. slurp data 1 n\n
ink helpt thl dump t n 2\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\swrite n bytes of t to the file named by argument 2; exits with 1 when it cannot be written | e.g. dump data n 2\n
ink helpt thl arg n 1\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sn = argument 1 read as a decimal number | e.g. arg limit 1\n
ink helpt thl stash n\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sone number slot, starts at 0 | e.g. stash score\n
ink helpt thl row r size\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\ssize numbers r[0..size-1], every access bounds-checked | e.g. row board 64\n
ink helpt thl squad s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sfour numbers worked on at once in one vector register: set add sub mul and or xor shl shr sar abs take a squad first, grab s r i and drop r i s move r[i..i+3], pick m s s > m keeps the biggest | e.g. squad v\n
ink helpt thl tape t size\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\ssize bytes for text, files, pixels and raw structs | e.g. tape buf 4096\n
ink helpt thl use file.yap\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sappend another .yap file once; put dip before the parts it adds | e.g. use windows.yap\n
ink helpt thl set a v\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sa = v; v is a number (42, 0xFF), a char ('q) or a name | e.g. set x 0\n
ink helpt thl add a v\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sa += v; same shape: sub mul div mod and or xor shl shr ror; mul d a b c is d = a*b + c | e.g. add score 10\n
ink helpt thl add t a b\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\st = a + b; every maths word also takes this 3-part form | e.g. mul area w h\n
ink helpt thl sar a n\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\ssigned shift right; also: abs a, sdiv a b (signed divide), swap a (byte order) | e.g. sar dx 2\n
ink helpt thl root a x\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sa = floor of the square root of x | e.g. root d sq\n
ink helpt thl pick a x b op c\s\s\s\s\s\s\s\s\s\s\s\s\sa = x when b op c holds, without a jump | e.g. pick thi y y > thi\n
ink helpt thl grab a block i\s\s\s\s\s\s\s\s\s\s\s\s\s\sa = block[i]: one cell of a row or one byte of a tape | e.g. grab c text i\n
ink helpt thl drop block i v\s\s\s\s\s\s\s\s\s\s\s\s\s\sblock[i] = v | e.g. drop board 3 1\n
ink helpt thl push block at v\s\s\s\s\s\s\s\s\s\s\s\s\sblock[at] = v, then at += 1 | e.g. push out at 10\n
ink helpt thl pack tape at v\s\s\s\s\s\s\s\s\s\s\s\s\s\swrite v as 4 little-endian bytes at tape[at], then at += 4 | e.g. pack hdr at 40\n
ink helpt thl unpack a tape at\s\s\s\s\s\s\s\s\s\s\s\sa = the 4 little-endian bytes at tape[at] | e.g. unpack w data 8\n
ink helpt thl copy tape at from start n\s\s\scopy n bytes from block from at start into tape at at, then at += n | e.g. copy out at name 0 8\n
ink helpt thl vibe name\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\smark a place: a jump target or the start of a part | e.g. vibe loop\n
ink helpt thl slide name\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sjump to vibe name | e.g. slide loop\n
ink helpt thl if a op b name\s\s\s\s\s\s\s\s\s\s\s\s\s\sjump to name when a op b holds; op is = != < >= > <= | e.g. if n < 10 loop\n
ink helpt thl do name\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\srun the part at vibe name until done, then come back (64 deep) | e.g. do draw\n
ink helpt thl done\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sreturn from a part | e.g. done\n
ink helpt thl yap text\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sprint a line of text | e.g. yap ayo\n
ink helpt thl ink tape at text\s\s\s\s\s\s\s\s\s\s\s\swrite text into a tape at at, then advance at; escapes \\n \\s \\0 \\e | e.g. ink out at hp\\s\n
ink helpt thl num tape at v\s\s\s\s\s\s\s\s\s\s\s\s\s\s\swrite v as decimal text into a tape | e.g. num out at score\n
ink helpt thl yell tape n\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\slike spill, but to stderr | e.g. yell out at\n
ink helpt thl spill tape n\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sprint the first n bytes of a tape | e.g. spill out at\n
ink helpt thl peep tape n got\s\s\s\s\s\s\s\s\s\s\s\s\sread up to n waiting key bytes without blocking | e.g. peep keys 8 got\n
ink helpt thl raw\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sraw keyboard: no echo, no line buffering | e.g. raw\n
ink helpt thl nap ms\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\ssleep | e.g. nap 16\n
ink helpt thl seed\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sseed the random numbers; roll a n gives a number below n | e.g. roll dice 6\n
ink helpt thl arg tape i got\s\s\s\s\s\s\s\s\s\s\s\s\s\scopy program argument i into a tape with a NUL; got = length or 0 | e.g. arg name 1 got\n
ink helpt thl slurp tape name got\s\s\s\s\s\s\s\s\sread the file named in tape name; got = size or 0xFFFFFFFF | e.g. slurp data fname got\n
ink helpt thl dump tape n name ok\s\s\s\s\s\s\s\s\swrite n bytes to the file named in tape name; ok = 1 or 0 | e.g. dump img n fname ok\n
ink helpt thl team n id\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\ssplit into n workers on separate cores, id 0..n-1; meet joins them (Mac) | e.g. team 8 id\n
ink helpt thl amp\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sopen the speakers: 22050 Hz 16-bit mono; bump tape n plays n bytes | e.g. bump pcm 4410\n
ink helpt thl window w h title\s\s\s\s\s\s\s\s\s\s\s\sopen a window (Mac, Windows); paint tape shows w*h*4 pixel bytes | e.g. window 640 480 snake\n
ink helpt thl feel ev a b\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\snext window event: ev 1 key, 2 mouse down, 3 mouse up, 4 key up, 6 mouse drag, 9 closed; a b are the key or x y | e.g. feel ev a b\n
ink helpt thl dip code\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sexit with a code 0..255 | e.g. dip 0\n
ink helpt thl plug lib path\s\s\s\s\s\s\s\s\s\s\s\s\sload a library (dlopen on Mac, LoadLibrary on Windows), its handle goes in tape lib (8 bytes) | e.g. plug lc /usr/lib/libSystem.B.dylib\n
ink helpt thl hook fn lib Name\s\s\s\s\s\s\s\s\s\s\s\sfind function Name in lib (dlsym on Mac), store it in tape fn | e.g. hook fn lc strlen\n
ink helpt thl ring fn ret args\s\s\s\s\s\s\s\s\s\s\s\scall fn: tape name = its address, *t.8 = 8 bytes stored there, %v = float bits, ~v = whole number as a double, ^t.0 = double stored there, ... = variadic args follow (Mac); ret is a slot, ~slot (double turned whole) or t.off | e.g. ring fn n buf 64 fmt ... 7\n
ink helpt thl poke obj slot ret args\s\s\s\s\s\sWindows: call COM method number slot on the object held in tape obj | e.g. poke device 8 r desc iid queue\n
ink helpt thl aim tape.off value\s\s\s\s\s\s\s\s\s\sstore a 64-bit value: an address, *tape or a number | e.g. aim desc.8 params\n
ink helpt thl args\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sring/poke/aim parts: 42 or a name = number, tape = address, tape.16 = address+16, *tape = 8-byte value inside, %bits = float | e.g. ring f r *dev buf.16 %0x3F800000\n
ink helpt thl meter t\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\scount runs per line for ./yap file.yap --hot t | e.g. meter hits\n
ink helpt thl scene\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sMac 3D words: scene node position rotation scale orient hidden clone batch lens begin present clock sound play sense | e.g. scene world\n
ink helpt thl -- text\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\s\sa comment line | e.g. -- the main loop\n
done
vibe teach_words
do teach_fill
spill helpt thl
dip 0
vibe teach_word
do teach_fill
arg query 2 thq
if thq = 0 usage
set thi 0
vibe tw_line
if thi >= thl tw_end
set thj 0
vibe tw_cmp
if thj >= thq tw_space
add t thi thj
grab c helpt t
grab tgc query thj
if c != tgc tw_skip
add thj 1
slide tw_cmp
vibe tw_space
add t thi thj
grab c helpt t
if c != 32 tw_skip
set ma 0
vibe tw_copy
grab c helpt thi
push msg ma c
add thi 1
if c != 10 tw_copy
spill msg ma
set thf 1
slide tw_line
vibe tw_skip
grab c helpt thi
add thi 1
if c != 10 tw_skip
slide tw_line
vibe tw_end
if thf = 1 tw_done
set ma 0
ink msg ma no word starts with that. try: yap words\n
spill msg ma
dip 1
vibe tw_done
dip 0
vibe teach_example
set ma 0
ink msg ma -- upper.yap: build ./yap upper.yap upper, run ./upper in.txt out.txt\n
ink msg ma -- copies a file in capitals and prints its lines and bytes; exits 1 if a file cannot be read or written\n
ink msg ma slurp data 1 n\n
ink msg ma for i in 0..n {\n
ink msg ma \s\sc = data[i]\n
ink msg ma \s\sif c == 10 { lines++ }\n
ink msg ma \s\sif c >= 'a' && c <= 'z' { data[i] = c - 32 }\n
ink msg ma }\n
ink msg ma dump data n 2\n
ink msg ma print lines, "lines", n, "bytes"\n
spill msg ma
dip 0
-- build visuals on stderr: what is cooking, a real line-count progress bar, and what came out
vibe vibe_start
set vnext 0xFFFFFFFF
if queryMode != 0 vs_end
set vtotal 0
set vi 0
vibe vs_count
if vi >= size vs_counted
grab t src vi
add vi 1
if t != 10 vs_count
add vtotal 1
slide vs_count
vibe vs_counted
if vtotal != 0 vs_some
set vtotal 1
vibe vs_some
set vquiet 0
if vtotal >= 1000 vs_loud
set vquiet 1
done
vibe vs_loud
set vstep vtotal
div vstep 48
add vstep 1
set vnext vstep
set ma 0
ink msg ma yap: cookin'\s
set vi 0
vibe vs_name
grab t inpath vi
if t = 0 vs_named
push msg ma t
add vi 1
slide vs_name
vibe vs_named
ink msg ma \sfor\s
if vc = 1 vs_win
if vc = 2 vs_lin
if vc = 3 vs_larm
ink msg ma mac arm64
slide vs_lines
vibe vs_larm
ink msg ma linux arm64
slide vs_lines
vibe vs_win
ink msg ma windows x86-64
slide vs_lines
vibe vs_lin
ink msg ma linux x86-64
vibe vs_lines
ink msg ma ,\s
num msg ma vtotal
ink msg ma \slines, no cap. ./yap words lists every word\n
yell msg ma
vibe vs_end
done
vibe vibe_tick
add vnext vstep
set vpct lineno
mul vpct 100
div vpct vtotal
if vpct <= 100 vt_bar
set vpct 100
vibe vt_bar
set ma 0
push msg ma 13
do vibe_bar
ink msg ma \s\sline\s
num msg ma lineno
ink msg ma /
num msg ma vtotal
ink msg ma \s\s\s
yell msg ma
done
vibe vibe_bar
ink msg ma \s\s[
set vi 0
vibe vb_cell
if vi >= 24 vb_end
set t vi
mul t 100
div t 24
set ins 35
if t < vpct vb_put
set ins 46
vibe vb_put
push msg ma ins
add vi 1
slide vb_cell
vibe vb_end
ink msg ma ]\s
if vpct >= 100 vb_pct
push msg ma 32
if vpct >= 10 vb_pct
push msg ma 32
vibe vb_pct
num msg ma vpct
ink msg ma %
done
vibe vibe_done
if queryMode != 0 vd_end
set ma 0
if vquiet = 1 vd_q
set vpct 100
push msg ma 13
do vibe_bar
ink msg ma \s\s
slide vd_b
vibe vd_q
ink msg ma yap:\s
vibe vd_b
ink msg ma bet.\s
num msg ma op
ink msg ma \sbytes of\s
if vc = 1 vd_win
if vc = 2 vd_lin
if vc = 3 vd_larm
ink msg ma arm64, signed. it ate ->\s
slide vd_out
vibe vd_larm
ink msg ma arm64 ELF. it ate ->\s
slide vd_out
vibe vd_win
ink msg ma x86-64 PE. it ate ->\s
slide vd_out
vibe vd_lin
ink msg ma x86-64 ELF. it ate ->\s
vibe vd_out
set vi 0
vibe vd_name
grab t outpath vi
if t = 0 vd_named
push msg ma t
add vi 1
slide vd_name
vibe vd_named
ink msg ma \s\s\s\s\n
yell msg ma
vibe vd_end
done
-- code intelligence: --writes, --brief, --color and --spans
vibe opt_extra
set oa2 0
ink optw oa2 --writes\0
do opt_cmp
if optOk = 1 opt_writes
set oa2 0
ink optw oa2 --brief\0
do opt_cmp
if optOk = 1 opt_brief
set oa2 0
ink optw oa2 --color\0
do opt_cmp
if optOk = 1 opt_color
set oa2 0
ink optw oa2 --spans\0
do opt_cmp
if optOk = 1 opt_spans
set oa2 0
ink optw oa2 --symbols\0
do opt_cmp
if optOk = 1 opt_symbols
done
vibe opt_writes
set queryMode 9
done
vibe opt_brief
set queryMode 10
done
vibe opt_color
set queryMode 11
done
vibe opt_spans
set queryMode 12
done
vibe opt_symbols
set queryMode 1
set symOnly 1
done
vibe opt_cmp
set optOk 0
set oi2 0
vibe oc_loop
grab c optw oi2
grab t outpath oi2
if c != t oc_end
if c = 0 oc_yes
add oi2 1
slide oc_loop
vibe oc_yes
set optOk 1
vibe oc_end
done
vibe stdin_path
grab c inpath 0
if c != '- sp_keep
grab c inpath 1
if c != 0 sp_keep
set oa2 0
ink inpath oa2 /dev/stdin\0
vibe sp_keep
done
-- what a token does in its line: roleW written, roleR read, roleK 1 definition 2 label 3 call 4 branch 5 operator
vibe token_role
set roleW 0
set roleR 1
set roleK 0
if hk <= 2 tr_def
if hk = 5 tr_labeldef
if hk = 6 tr_branch
if hk = 33 tr_call
if hk = 24 tr_if
if hk = 53 tr_pick
if hk = 7 tr_w1
if hk <= 18 tr_math
if hk = 19 tr_rw1
if hk = 20 tr_w1
if hk = 21 tr_w1
if hk <= 23 tr_seq
if hk = 25 tr_seq
if hk = 26 tr_seq
if hk = 28 tr_w13
if hk = 32 tr_w1
if hk = 35 tr_w13
if hk = 36 tr_w13
if hk = 37 tr_w4
if hk = 38 tr_seq
if hk = 43 tr_w123
if hk = 50 tr_math
if hk = 51 tr_rw1
if hk = 52 tr_math
if hk = 54 tr_w2
if hk = 56 tr_w1
if hk = 57 tr_w1
if hk = 58 tr_w1
if hk = 71 tr_w1
if hk = 75 tr_w1234
if hk = 79 tr_w23
if hk = 80 tr_w3
if hk = 81 tr_w46
if hk = 84 tr_w3
if hk = 89 tr_w1
if hk = 92 tr_w2
if hk = 93 tr_w5
if hk = 95 tr_w1
if hk = 96 tr_w1
if hk = 97 tr_w2
if hk = 98 tr_w3
if hk = 99 tr_w1
done
vibe tr_def
if rti != 1 tr_end
set roleK 1
set roleR 0
done
vibe tr_labeldef
set roleK 2
set roleR 0
done
vibe tr_branch
set roleK 4
set roleR 0
done
vibe tr_call
set roleK 3
set roleR 0
done
vibe tr_if
if rti = 2 tr_op
if rti != 4 tr_end
set roleK 4
set roleR 0
done
vibe tr_pick
if rti = 4 tr_op
if rti = 1 tr_wonly
done
vibe tr_op
set roleK 5
set roleR 0
done
vibe tr_w1
if rti = 1 tr_wonly
done
vibe tr_rw1
if rti != 1 tr_end
set roleW 1
done
vibe tr_math
if ntok = 4 tr_w1
slide tr_rw1
vibe tr_seq
if rti = 1 tr_wonly
if rti != 2 tr_end
set roleW 1
done
vibe tr_wonly
set roleW 1
set roleR 0
done
vibe tr_w13
if rti = 1 tr_wonly
if rti = 3 tr_wonly
done
vibe tr_w4
if rti = 4 tr_wonly
done
vibe tr_w123
if rti <= 3 tr_wonly
done
vibe tr_w2
if rti = 2 tr_wonly
done
vibe tr_w1234
if rti <= 4 tr_wonly
done
vibe tr_w23
if rti = 2 tr_wonly
if rti = 3 tr_wonly
done
vibe tr_w3
if rti = 3 tr_wonly
done
vibe tr_w46
if rti = 4 tr_wonly
if rti = 6 tr_wonly
done
vibe tr_w5
if rti = 5 tr_wonly
vibe tr_end
done
-- --writes and --brief walk every token of every line in the project
vibe map_roles
set rti 1
vibe mr_tok
if rti >= ntok map_next
grab matchAt tokS rti
grab matchLen tokL rti
do query_match
if matchOk = 0 mr_skip
do token_role
if queryMode = 10 mr_brief
if roleW = 1 map_show
slide mr_skip
vibe mr_brief
do brief_count
vibe mr_skip
add rti 1
slide mr_tok
vibe brief_count
if roleK = 1 bc_def
if roleK = 2 bc_def
if roleK = 3 bc_call
if roleK = 4 bc_branch
if roleK = 5 bc_end
if roleR = 0 bc_w
add breads 1
vibe bc_w
if roleW = 0 bc_end
add bwrites 1
if bsites >= 6 bc_more
do loc_into
push bsite bsp 32
copy bsite bsp bloc 0 blp
add bsites 1
done
vibe bc_more
add bmore 1
done
vibe bc_def
if bdefs != 0 bc_end
set bdefs 1
do loc_into
copy bdef bdp bloc 0 blp
push bdef bdp 32
copy bdef bdp src hs hl
push bdef bdp 32
copy bdef bdp query 0 queryLen
done
vibe bc_call
add bcalls 1
done
vibe bc_branch
add bbranch 1
vibe bc_end
done
vibe loc_into
set blp 0
do locate_line
if fileId != 0 li_import
set t 0
set u 0
vibe li_scan
grab c inpath t
if c = 0 li_base
add t 1
if c != '/ li_scan
set u t
slide li_scan
vibe li_base
grab c inpath u
if c = 0 li_colon
push bloc blp c
add u 1
slide li_base
vibe li_import
grab t fileStart fileId
grab u fileLen fileId
copy bloc blp src t u
vibe li_colon
push bloc blp 58
num bloc blp lineLocal
done
vibe brief_emit
set t breads
add t bwrites
add t bcalls
add t bbranch
add t bdefs
set ma 0
if t != 0 be_found
ink msg ma not found:\s
copy msg ma query 0 queryLen
push msg ma 10
spill msg ma
dip 1
vibe be_found
if bdefs = 0 be_counts
copy msg ma bdef 0 bdp
push msg ma 32
vibe be_counts
ink msg ma reads=
num msg ma breads
ink msg ma \swrites=
num msg ma bwrites
ink msg ma \scalls=
num msg ma bcalls
ink msg ma \sbranches=
num msg ma bbranch
if bsites = 0 be_end
ink msg ma \swritten at
copy msg ma bsite 0 bsp
if bmore = 0 be_end
ink msg ma \s+
num msg ma bmore
ink msg ma \smore
vibe be_end
push msg ma 10
spill msg ma
dip 0
-- --color and --spans read the raw file, line by line, without following use
vibe lex_mode
set p 0
set lineno 0
set resultAt 0
vibe lx_line
if p >= size lx_done
set rawls p
do readline
set rawle p
sub rawle 1
set cend rawle
if cend <= rawls lx_cr_ok
set t cend
sub t 1
grab c src t
if c != 13 lx_cr_ok
set cend t
vibe lx_cr_ok
set lq rawls
set t rawls
vibe lx_lead
if t >= cend lx_rest
grab c src t
if c = 32 lx_skip
if c = 9 lx_skip
slide lx_first
vibe lx_skip
add t 1
slide lx_lead
vibe lx_first
if c != '- lx_nocomment
set u t
add u 1
if u >= cend lx_nocomment
grab c src u
if c != '- lx_nocomment
set ls t
set lsS ls
set lsL cend
sub lsL ls
set lsK 10
do lx_span
slide lx_rest
vibe lx_nocomment
if ls >= le lx_rest
vibe lx_code
do headword
do split
grab lsS tokS 0
grab lsL tokL 0
set lsK 0
if hk != 0xFFFFFFFF lx_word
set lsK 11
if lsL != 3 lx_word
grab c src lsS
if c != 'u lx_word
set lsK 0
vibe lx_word
do lx_span
set rti 1
vibe lx_tok
if rti >= ntok lx_tail
grab lsS tokS rti
grab lsL tokL rti
grab c src lsS
set lsK 8
if c = 39 lx_emit
if c < '0 lx_named
if c <= '9 lx_emit
vibe lx_named
set lsK 9
if hk = 0xFFFFFFFF lx_emit
do token_role
set lsK 7
if roleW = 0 lx_k1
set lsK 6
vibe lx_k1
if roleK = 0 lx_emit
set lsK 5
if roleK = 5 lx_emit
set lsK 2
if roleK != 1 lx_emit
set lsK 1
vibe lx_emit
do lx_span
add rti 1
slide lx_tok
vibe lx_tail
if rs >= re lx_rest
set lsS rs
set lsL re
sub lsL rs
set lsK 9
do lx_span
vibe lx_rest
if queryMode = 12 lx_next
set lsS rawle
do lx_plain
if rawle >= size lx_next
push listing resultAt 10
vibe lx_next
if resultAt < 1040000 lx_line
spill listing resultAt
set resultAt 0
slide lx_line
vibe lx_done
spill listing resultAt
dip 0
vibe lx_span
if queryMode = 12 lx_spanline
do lx_plain
ink listing resultAt \e[
if lsK = 0 lc_word
if lsK = 1 lc_def
if lsK = 2 lc_label
if lsK = 5 lc_op
if lsK = 6 lc_write
if lsK = 8 lc_number
if lsK = 9 lc_string
if lsK = 10 lc_comment
if lsK = 11 lc_invalid
ink listing resultAt 39m
slide lc_body
vibe lc_word
ink listing resultAt 1;35m
slide lc_body
vibe lc_def
ink listing resultAt 1;36m
slide lc_body
vibe lc_label
ink listing resultAt 33m
slide lc_body
vibe lc_op
ink listing resultAt 35m
slide lc_body
vibe lc_write
ink listing resultAt 32m
slide lc_body
vibe lc_number
ink listing resultAt 34m
slide lc_body
vibe lc_string
ink listing resultAt 92m
slide lc_body
vibe lc_comment
ink listing resultAt 90m
slide lc_body
vibe lc_invalid
ink listing resultAt 4;31m
vibe lc_body
set t lsS
add t lsL
set lsS t
do lx_plain
ink listing resultAt \e[0m
done
vibe lx_plain
if lq >= lsS lp_end
grab c src lq
if c != 27 lp_put
set c '?
vibe lp_put
push listing resultAt c
add lq 1
slide lx_plain
vibe lp_end
done
vibe lx_spanline
num listing resultAt lineno
push listing resultAt 32
set t lsS
sub t rawls
num listing resultAt t
push listing resultAt 32
num listing resultAt lsL
push listing resultAt 32
if lsK = 0 ls_word
if lsK = 1 ls_def
if lsK = 2 ls_label
if lsK = 5 ls_op
if lsK = 6 ls_write
if lsK = 7 ls_read
if lsK = 8 ls_number
if lsK = 9 ls_string
if lsK = 10 ls_comment
ink listing resultAt invalid\n
done
vibe ls_word
ink listing resultAt word\n
done
vibe ls_def
ink listing resultAt definition\n
done
vibe ls_label
ink listing resultAt label\n
done
vibe ls_op
ink listing resultAt operator\n
done
vibe ls_write
ink listing resultAt write\n
done
vibe ls_read
ink listing resultAt read\n
done
vibe ls_number
ink listing resultAt number\n
done
vibe ls_string
ink listing resultAt string\n
done
vibe ls_comment
ink listing resultAt comment\n
done
-- line to byte map: yap prog.yap out [mac|linux|windows] lines
vibe listing
set i 1
vibe ls_next
if i > lineno ls_done
grab lstart lineCode i
set lnext progEnd
if i = lineno ls_have
set t i
add t 1
grab lnext lineCode t
vibe ls_have
if lstart = lnext ls_skip
set ma 0
ink msg ma line\s
num msg ma i
ink msg ma \s
mul lstart lunit
num msg ma lstart
ink msg ma \s
mul lnext lunit
sub lnext lstart
num msg ma lnext
ink msg ma \n
spill msg ma
vibe ls_skip
add i 1
slide ls_next
vibe ls_done
dip 0
-- reading lines and words
vibe readline
set rlcont 0
if p = 0 rl_new
set t p
sub t 1
grab c src t
if c != 30 rl_new
set rlcont 1
slide rl_same
vibe rl_new
add lineno 1
vibe rl_same
set ls p
set e p
vibe rl_scan
if e >= size rl_eol
grab c src e
if c = 10 rl_eol
if c = 30 rl_eol
add e 1
slide rl_scan
vibe rl_eol
set le e
set p e
add p 1
vibe rl_lead
if ls >= le rl_done
grab c src ls
if c = 32 rl_ls
if c = 9 rl_ls
if c = 13 rl_ls
if c = 11 rl_ls
if c = 12 rl_ls
slide rl_trail
vibe rl_ls
add ls 1
slide rl_lead
vibe rl_trail
set t le
sub t 1
grab c src t
if c = 32 rl_le
if c = 9 rl_le
if c = 13 rl_le
slide rl_comment
vibe rl_le
sub le 1
slide rl_trail
vibe rl_comment
grab c src ls
if c = 35 rl_blank
set t le
sub t ls
if t < 2 rl_done
grab c src ls
if c = 47 rl_slash
if c != '- rl_done
set t ls
add t 1
grab c src t
if c != '- rl_done
vibe rl_blank
set le ls
slide rl_done
vibe rl_slash
set t ls
add t 1
grab c src t
if c = 47 rl_blank
vibe rl_done
done
vibe headword
set e ls
vibe hw_scan
if e >= le hw_end
grab c src e
if c = 32 hw_end
add e 1
slide hw_scan
vibe hw_end
set hs ls
set hl e
sub hl ls
set fs hs
set fl hl
do find
set hk fi
done
vibe find
set fi 0xFFFFFFFF
set fx 0
set fj 0
vibe f_word
if fj >= kwn f_done
set ft fj
vibe f_scan
if ft >= kwn f_have
grab fc kw ft
if fc = 32 f_have
add ft 1
slide f_scan
vibe f_have
set fu ft
sub fu fj
if fu != fl f_skip
set fu 0
vibe f_cmp
if fu >= fl f_match
set fc fj
add fc fu
grab fc kw fc
set fi fs
add fi fu
grab fi src fi
if fc != fi f_miss
add fu 1
slide f_cmp
vibe f_match
set fi fx
done
vibe f_miss
set fi 0xFFFFFFFF
vibe f_skip
set fj ft
add fj 1
add fx 1
slide f_word
vibe f_done
done
vibe split
set fixed 16
if hk = 3 sp_one
if hk = 25 sp_three
if hk = 41 sp_three
slide sp_go
vibe sp_one
set fixed 1
slide sp_go
vibe sp_three
set fixed 3
vibe sp_go
set ntok 0
set q ls
set n 0
vibe sp_loop
if n >= fixed sp_end
set e q
vibe sp_scan
if e >= le sp_last
grab c src e
if c = 32 sp_found
add e 1
slide sp_scan
vibe sp_found
set t e
sub t q
if t = 0 sp_skip1
drop tokS ntok q
drop tokL ntok t
add ntok 1
vibe sp_skip1
set q e
add q 1
add n 1
slide sp_loop
vibe sp_last
set t le
sub t q
if t = 0 sp_skip2
drop tokS ntok q
drop tokL ntok t
add ntok 1
vibe sp_skip2
set q le
add n 1
slide sp_loop
vibe sp_end
set rs q
set re le
done
-- numbers and names
vibe decnum
set dv 0
set dok 0
set dj 0
if dl = 0 dn_end
vibe dn_loop
if dj >= dl dn_ok
set dc ds
add dc dj
grab dc src dc
if dc < '0 dn_end
if dc > '9 dn_end
sub dc '0
if dv > 429496729 dn_end
if dv < 429496729 dn_add
if dc > 5 dn_end
vibe dn_add
mul dv 10
add dv dc
add dj 1
slide dn_loop
vibe dn_ok
set dok 1
vibe dn_end
done
vibe hexnum
set dv 0
set dok 0
set dj 0
if dl = 0 hx_end
vibe hx_loop
if dj >= dl hx_ok
set dc ds
add dc dj
grab dc src dc
if dc < '0 hx_end
if dc <= '9 hx_digit
if dc < 'A hx_end
if dc <= 'F hx_upper
if dc < 'a hx_end
if dc > 'f hx_end
sub dc 87
slide hx_add
vibe hx_upper
sub dc 55
slide hx_add
vibe hx_digit
sub dc '0
vibe hx_add
if dv >= 0x10000000 hx_end
shl dv 4
or dv dc
add dj 1
slide hx_loop
vibe hx_ok
set dok 1
vibe hx_end
done
vibe getarg
grab gS tokS ti
grab gL tokL ti
grab gc src gS
if gL < 2 ga_notx
set gu gS
add gu 1
grab gu src gu
if gc != '0 ga_notx
if gu != 'x ga_notx
set ds gS
add ds 2
set dl gL
sub dl 2
do hexnum
if dok = 0 badnumber
set ak 0
set av dv
done
vibe ga_notx
if gc = 39 ga_char
if gc < '0 ga_name
if gc > '9 ga_name
set ds gS
set dl gL
do decnum
if dok = 0 badnumber
set ak 0
set av dv
done
vibe ga_char
if gL = 2 ga_char_ok
if gL != 3 badchar
set gu gS
add gu 2
grab gu src gu
if gu != 39 badchar
vibe ga_char_ok
set gu gS
add gu 1
grab gu src gu
if gu >= 128 badchar
set ak 0
set av gu
done
vibe ga_name
do getslot
set ak 1
set av sa
done
vibe same
set sj 0
vibe sm_loop
if sj >= nmL sm_yes
set sc sk
add sc sj
grab sc src sc
set st nmS
add st sj
grab st src st
if sc != st sm_no
add sj 1
slide sm_loop
vibe sm_yes
set sj 1
done
vibe sm_no
set sj 0
done
vibe lookname
grab nmS tokS ti
grab nmL tokL ti
set hS nmS
set hL nmL
do nmhash
vibe ln_loop
grab si symH nh
if si = 0 ln_none
sub si 1
if si >= ns ln_skip
grab st symL si
if st != nmL ln_skip
grab sk symS si
do same
if sj = 1 ln_found
vibe ln_skip
add nh 1
and nh 131071
slide ln_loop
vibe ln_none
set si 0xFFFFFFFF
vibe ln_found
done
vibe e_flow
set lbS fa
set lbL fb
do looklabelall
if li = 0xFFFFFFFF ef_end
if li < nl ef_end
grab t flowSeen li
add t 1
drop flowSeen li t
if t != 1 ef_merge
drop flowS1 li ck1s
drop flowB1 li ck1b
drop flowS2 li ck2s
drop flowB2 li ck2b
drop flowIdx li lastidx
done
vibe ef_merge
grab efs flowS1 li
grab efb flowB1 li
do ef_meet
drop flowS1 li efs
drop flowB1 li efb
grab efs flowS2 li
grab efb flowB2 li
do ef_meet
drop flowS2 li efs
drop flowB2 li efb
grab t flowIdx li
if t = lastidx ef_end
drop flowIdx li 0xFFFFFFFF
vibe ef_end
done
vibe ef_meet
if efs = 0xFFFFFFFF em_end
if efs != ck1s em_2
if ck1b <= efb em_end
set efb ck1b
done
vibe em_2
if efs != ck2s em_none
if ck2b <= efb em_end
set efb ck2b
done
vibe em_none
set efs 0xFFFFFFFF
vibe em_end
done
vibe looklabelall
set nmS lbS
set nmL lbL
set hS lbS
set hL lbL
do nmhash
vibe lla_loop
grab li labHA nh
if li = 0 lla_none
sub li 1
if li >= nlAll lla_skip
grab st labL li
if st != nmL lla_skip
grab sk labS li
do same
if sj = 1 lla_found
vibe lla_skip
add nh 1
and nh 131071
slide lla_loop
vibe lla_none
set li 0xFFFFFFFF
vibe lla_found
done
vibe looklabel
set nmS lbS
set nmL lbL
set hS lbS
set hL lbL
do nmhash
vibe ll_loop
grab li labH nh
if li = 0 ll_none
sub li 1
if li >= nl ll_skip
grab st labL li
if st != nmL ll_skip
grab sk labS li
do same
if sj = 1 ll_found
vibe ll_skip
add nh 1
and nh 131071
slide ll_loop
vibe ll_none
set li 0xFFFFFFFF
vibe ll_found
done
vibe nmhash
set nh 2166136261
set hj 0
vibe nh_loop
if hj >= hL nh_end
set hsc hS
add hsc hj
grab hsc src hsc
xor nh hsc
mul nh 16777619
add hj 1
slide nh_loop
vibe nh_end
and nh 131071
done
vibe hput
do nmhash
vibe hp_probe
if htab = 0 hp_s
if htab = 1 hp_l
grab hz labHA nh
slide hp_have
vibe hp_s
grab hz symH nh
slide hp_have
vibe hp_l
grab hz labH nh
vibe hp_have
if hz = 0 hp_put
add nh 1
and nh 131071
slide hp_probe
vibe hp_put
if htab = 0 hp_ps
if htab = 1 hp_pl
drop labHA nh hv
done
vibe hp_ps
drop symH nh hv
done
vibe hp_pl
drop labH nh hv
done
vibe labclear
set hj 0
vibe lc_loop
if hj >= 131072 lc_end
drop labH hj 0
if htab != 2 lc_next
drop labHA hj 0
vibe lc_next
add hj 1
slide lc_loop
vibe lc_end
done
vibe getslot
do lookname
if si != 0xFFFFFFFF gs_have
if queryMode != 0 unknownname
set unkk 0
do unk_add
vibe gs_have
grab st symK si
if st != 0 wrongkind
grab sa symA si
done
vibe getblock
do lookname
if si != 0xFFFFFFFF gb_have
if queryMode != 0 notblock
set unkk 2
do unk_add
vibe gb_have
grab bk symK si
if bk = 0 notblock
if bk > 2 notblock
grab bat symA si
grab bn symN si
done
vibe getpixels
do lookname
if si = 0xFFFFFFFF gp_tape
grab tk symK si
if tk != 1 gp_tape
grab tat symA si
grab tn symN si
mul tn 4
done
vibe gp_tape
do gettape
done
vibe gettape
do lookname
if si != 0xFFFFFFFF gt_have
if queryMode != 0 unknownname
set unkk 2
do unk_add
vibe gt_have
grab tk symK si
if tk != 2 wrongkind
grab tat symA si
grab tn symN si
done
vibe unk_add
if nunk >= 32 unk_report
drop unkS nunk nmS
drop unkL nunk nmL
drop unkK nunk unkk
drop unkN nunk lineno
add nunk 1
drop symS ns nmS
drop symL ns nmL
set hS nmS
set hL nmL
set hv ns
add hv 1
set htab 0
do hput
drop symK ns unkk
drop symA ns 688
drop symN ns 65536
set si ns
add ns 1
done
vibe unk_report
set ma 0
ink msg ma line\s
grab u unkN 0
set unki 0
vibe ur_min
if unki >= nunk ur_minok
grab t unkN unki
add unki 1
if t >= u ur_min
set u t
slide ur_min
vibe ur_minok
num msg ma u
ink msg ma : these names are not declared yet. add these lines at the top of the file, then build again:\n
set unki 0
vibe ur_loop
if unki >= nunk ur_end
grab t unkK unki
if t = 0 ur_stash
ink msg ma tape\s
slide ur_name
vibe ur_stash
ink msg ma stash\s
vibe ur_name
grab mS unkS unki
grab mL unkL unki
do m_tok
grab t unkK unki
if t = 0 ur_nl
ink msg ma \s65536
vibe ur_nl
ink msg ma \n
add unki 1
slide ur_loop
vibe ur_end
spill msg ma
dip 1
vibe checkname
grab nmS tokS ti
grab nmL tokL ti
grab sc src nmS
if sc < '0 cn_start
if sc > '9 cn_start
slide badname
vibe cn_start
set sj 0
vibe cn_loop
if sj >= nmL cn_ok
set sc nmS
add sc sj
grab sc src sc
add sj 1
if sc = '_ cn_loop
if sc < '0 badname
if sc <= '9 cn_loop
if sc < 'A badname
if sc <= 'Z cn_loop
if sc < 'a badname
if sc <= 'z cn_loop
slide badname
vibe cn_ok
done
vibe e_lit
set lt0 lp
set lj rs
vibe el_loop
if lj >= re el_end
grab lc src lj
add lj 1
if lc = 92 el_esc
if lc >= 128 notascii
push lit lp lc
slide el_loop
vibe el_esc
if lj >= re badescape
grab lc src lj
add lj 1
if lc = 'e el_e
if lc = 'n el_n
if lc = 's el_s
if lc = '0 el_z
if lc = 92 el_b
slide badescape
vibe el_e
push lit lp 27
slide el_loop
vibe el_n
push lit lp 10
slide el_loop
vibe el_s
push lit lp 32
slide el_loop
vibe el_z
push lit lp 0
slide el_loop
vibe el_b
push lit lp 92
slide el_loop
vibe el_end
set tl lp
sub tl lt0
if tl = 0 emptytext
if tl > 65535 longtext
done
-- instruction builders
vibe e_num
if nr != 10 en_emit
if curkeep = 0 en_emit
if w10ok = 0 en_new
if w10k = nv en_end
vibe en_new
set w10ok 1
set w10k nv
vibe en_emit
set ins nv
and ins 0xFFFF
shl ins 5
or ins 0x52800000
or ins nr
push code pc ins
set ins nv
shr ins 16
if ins = 0 en_end
shl ins 5
or ins 0x72A00000
or ins nr
push code pc ins
vibe en_end
done
vibe e_load
if ak = 1 eld_slot
set nr lr
set nv av
do e_num
done
vibe eld_slot
set pr lr
set po av
do e_ldr
done
vibe e_ldr
if pr != 10 eldr_go
set w10ok 0
vibe eldr_go
do e_slotreg
if rr = 0 eldr_mem
set ins rr
shl ins 16
or ins 0x2A0003E0
or ins pr
push code pc ins
done
vibe eldr_mem
set ins po
shr ins 2
shl ins 10
or ins 0xB9400380
or ins pr
push code pc ins
done
vibe e_slotreg
set rr 0
if rmode = 0 esr_end
if po < 688 esr_end
set rk po
sub rk 688
shr rk 2
if rk >= 4096 esr_end
grab rr slotreg rk
vibe esr_end
done
vibe e_spill
set rk 0
vibe esp_loop
if rk >= nreg esp_end
grab rr pool rk
grab ins regslot rk
add ins 172
shl ins 10
or ins 0xB9000380
or ins rr
push code pc ins
add rk 1
slide esp_loop
vibe esp_end
if nsq = 0 esp_nq
set sqop 0x3D800000
do q_homes
vibe esp_nq
if nreg < 21 esp_fp
push code pc 0xD280001D
vibe esp_fp
done
vibe e_reload
set rk 0
vibe erl_loop
if rk >= nreg erl_end
grab rr pool rk
grab ins regslot rk
add ins 172
shl ins 10
or ins 0xB9400380
or ins rr
push code pc ins
add rk 1
slide erl_loop
vibe erl_end
if nsq = 0 erl_nq
set sqop 0x3DC00000
do q_homes
vibe erl_nq
done
vibe e_str
do e_slotreg
if rr = 0 estr_mem
set ins pr
shl ins 16
or ins 0x2A0003E0
or ins rr
push code pc ins
done
vibe estr_mem
set ins po
shr ins 2
shl ins 10
or ins 0xB9000380
or ins pr
push code pc ins
done
vibe e_sys
set ins sn
shl ins 5
or ins 0xD2800010
push code pc ins
push code pc 0xD4001001
done
vibe e_fix
drop fixP nf pc
drop fixK nf fk
drop fixA nf fa
drop fixB nf fb
drop fixN nf lineno
add nf 1
done
vibe e_adr
set fk 2
set fb 0
if farText = 1 e_adrfar
do e_fix
set ins ar
or ins 0x10000000
push code pc ins
done
vibe e_adrfar
set fk 5
do e_fix
set ins ar
or ins 0x90000000
push code pc ins
set ins ar
shl ins 5
or ins ar
or ins 0x91000000
push code pc ins
done
vibe e_jump
grab fa tokS ti
grab fb tokL ti
set fk 0
do e_fix
push code pc 0x14000000
done
vibe e_btrap
set fk 4
set fa 0
set fb 0
if farText = 1 e_btrapfar
do e_fix
set ins bc
or ins 0x54000000
push code pc ins
done
vibe e_btrapfar
set ins bc
xor ins 1
or ins 0x54000040
push code pc ins
set fk 7
do e_fix
push code pc 0x14000000
done
vibe e_base
set lastidx 0xFFFFFFFF
if eb >= 4096 eb_big
set ins eb
shl ins 10
or ins 0x9100038B
push code pc ins
done
vibe eb_big
set nr 11
set nv eb
do e_num
push code pc 0x8B0B038B
done
vibe e_cbase
if lastbase = bat ecb_end
set eb bat
do e_base
set lastbase bat
vibe ecb_end
done
vibe e_killck
if lastidx != dst ekc_1
set lastidx 0xFFFFFFFF
vibe ekc_1
if ck1s != dst ekc_2
set ck1s 0xFFFFFFFF
vibe ekc_2
if ck2s != dst ekc_end
set ck2s 0xFFFFFFFF
vibe ekc_end
done
vibe e_index
set ri 10
if ak = 0 ei_const
set po av
do e_slotreg
if rr = 0 ei_load
set ri rr
slide ei_check
vibe ei_const
if av >= bn idxpast
set lr 10
do e_load
done
vibe ei_load
set lr 10
do e_load
vibe ei_check
if ck1s != av ei_f2
if ck1b <= bn ei_proven
vibe ei_f2
if ck2s != av ei_test
if ck2b <= bn ei_proven
vibe ei_test
if av = dst ei_norec
if cknext = 1 ei_rec2
set ck1s av
set ck1b bn
set cknext 1
slide ei_norec
vibe ei_rec2
set ck2s av
set ck2b bn
set cknext 0
vibe ei_norec
if bn >= 4096 ei_big
set ins bn
shl ins 10
or ins 0x7100001F
set t ri
shl t 5
or ins t
push code pc ins
set bc 2
do e_btrap
done
vibe ei_proven
done
vibe ei_big
set bdr ri
set bdl bn
set bdc 2
do e_bound
done
vibe e_bound
set nr 17
set nv bdl
do e_num
set ins bdr
shl ins 5
or ins 0x6B11001F
push code pc ins
set bc bdc
do e_btrap
done
vibe e_restore
if rawf = 0 er_end
push code pc 0xB9400789
push code pc 0x340000E9
push code pc 0xD2800000
push code pc 0xD28E8281
push code pc 0xF2B00901
push code pc 0x91002382
push code pc 0xD28006D0
push code pc 0xD4001001
vibe er_end
done
-- SHA-256 of one 4 KiB page of out, written big-endian at op
vibe be
set x bv
swap x
pack out op x
done
vibe sha_page
drop H 0 0x6A09E667
drop H 1 0xBB67AE85
drop H 2 0x3C6EF372
drop H 3 0xA54FF53A
drop H 4 0x510E527F
drop H 5 0x9B05688C
drop H 6 0x1F83D9AB
drop H 7 0x5BE0CD19
set blk 0
vibe sh_block
if blk >= 64 sh_final
set i 0
vibe sh_load
if i >= 16 sh_go
set t blk
mul t 64
add t pg
set u i
mul u 4
add t u
grab w out t
shl w 24
add t 1
grab x out t
shl x 16
or w x
add t 1
grab x out t
shl x 8
or w x
add t 1
grab x out t
or w x
drop W i w
add i 1
slide sh_load
vibe sh_go
do compress
add blk 1
slide sh_block
vibe sh_final
drop W 0 0x80000000
set i 1
vibe sh_zero
drop W i 0
add i 1
if i < 15 sh_zero
drop W 15 32768
do compress
set i 0
vibe sh_out
grab bv H i
do be
add i 1
if i < 8 sh_out
done
vibe compress
set i 16
vibe cx_loop
if i >= 64 cx_done
set t i
sub t 15
grab x W t
set s0 x
ror s0 7
set y x
ror y 18
xor s0 y
shr x 3
xor s0 x
set t i
sub t 2
grab x W t
set s1 x
ror s1 17
set y x
ror y 19
xor s1 y
shr x 10
xor s1 x
set t i
sub t 16
grab x W t
add x s0
set t i
sub t 7
grab y W t
add x y
add x s1
drop W i x
add i 1
slide cx_loop
vibe cx_done
grab ha H 0
grab hb H 1
grab hc H 2
grab hd H 3
grab he H 4
grab hf H 5
grab hg H 6
grab hh H 7
set i 0
vibe cr_loop
if i >= 64 cr_done
set s1 he
ror s1 6
set y he
ror y 11
xor s1 y
set y he
ror y 25
xor s1 y
set ch he
and ch hf
set y he
xor y 0xFFFFFFFF
and y hg
xor ch y
set t1 hh
add t1 s1
add t1 ch
grab y K i
add t1 y
grab y W i
add t1 y
set s0 ha
ror s0 2
set y ha
ror y 13
xor s0 y
set y ha
ror y 22
xor s0 y
set mj ha
and mj hb
set y ha
and y hc
xor mj y
set y hb
and y hc
xor mj y
set t2 s0
add t2 mj
set hh hg
set hg hf
set hf he
set he hd
add he t1
set hd hc
set hc hb
set hb ha
set ha t1
add ha t2
add i 1
slide cr_loop
vibe cr_done
grab x H 0
add x ha
drop H 0 x
grab x H 1
add x hb
drop H 1 x
grab x H 2
add x hc
drop H 2 x
grab x H 3
add x hd
drop H 3 x
grab x H 4
add x he
drop H 4 x
grab x H 5
add x hf
drop H 5 x
grab x H 6
add x hg
drop H 6 x
grab x H 7
add x hh
drop H 7 x
done
-- messages
vibe e_watch
set nr 9
set nv lineno
do e_num
set po watchSlot
set pr 10
do e_ldr
push code pc 0xA9BF2BE9
push code pc 0xD2800040
push code pc 0x910003E1
push code pc 0xD2800202
set sn 4
do e_sys
push code pc 0x910043FF
set pkpc 0xFFFFFFFF
done
vibe written_token
set tokenIx 0
if hk < 7 wt_end
if hk <= 20 wt_first
if hk = 21 wt_first
if hk <= 23 wt_second
if hk = 25 wt_second
if hk = 26 wt_second
if hk = 28 wt_third
if hk = 32 wt_first
if hk = 35 wt_third
if hk = 36 wt_third
if hk = 37 wt_fourth
if hk = 38 wt_second
if hk = 43 wt_first
if hk < 50 wt_end
if hk <= 53 wt_first
if hk = 54 wt_second
if hk = 58 wt_second
if hk = 57 wt_first
if hk != 56 wt_end
vibe wt_first
set tokenIx 1
done
vibe wt_second
set tokenIx 2
done
vibe wt_third
set tokenIx 3
done
vibe wt_fourth
set tokenIx 4
vibe wt_end
done
vibe query_match
set matchOk 0
if queryLen > matchLen qm_end
if queryMode = 2 qm_start
if queryLen != matchLen qm_end
vibe qm_start
set matchFrom 0
vibe qm_next
set matchPos 0
vibe qm_char
if matchPos >= queryLen qm_yes
set t matchAt
add t matchFrom
add t matchPos
grab matchChar src t
grab t query matchPos
if t != matchChar qm_miss
add matchPos 1
slide qm_char
vibe qm_miss
add matchFrom 1
set t matchFrom
add t queryLen
if t <= matchLen qm_next
vibe qm_end
done
vibe qm_yes
set matchOk 1
done
vibe locate_line
set fileId 0
vibe loc_more
set t fileId
add t 1
if t >= fileCount loc_done
grab u fileLine t
if u > lineno loc_done
set fileId t
slide loc_more
vibe loc_done
grab t fileLine fileId
set lineLocal lineno
sub lineLocal t
add lineLocal 1
done
vibe print_location
do locate_line
if fileId != 0 print_import
set t 0
vibe root_name
grab c inpath t
if c = 0 root_end
push listing resultAt c
add t 1
slide root_name
vibe print_import
grab t fileStart fileId
grab u fileLen fileId
copy listing resultAt src t u
vibe root_end
push listing resultAt 58
num listing resultAt lineLocal
push listing resultAt 32
done
vibe project_map
if queryMode != 7 map_open
if meterBase = 0 stale_meter
slurp out query diffSize
if diffSize != meterBytes stale_meter
set diffAt 0
do diff_decode
if diffWord != meterHash stale_meter
set diffAt 4
do diff_decode
if diffWord != meterCount stale_meter
slide map_open
vibe stale_meter
set ma 0
ink msg ma missing or stale counters: run the current metered program
slide m_end
vibe map_open
set p 0
set lineno 0
set resultAt 0
set resultN 0
set partOn 0
set labelL 0
arg query 3 queryLen
if queryMode = 8 map_next
arg tgt 4 got
set querySkip 0
set queryCount 0
set i 0
vibe page_parse
if i >= got map_next
grab c tgt i
if c < '0 usage
if c > '9 usage
if querySkip > 262144 usage
mul querySkip 10
add querySkip c
sub querySkip 48
add i 1
slide page_parse
vibe map_next
if p >= size map_end
do readline
if le = ls map_next
do headword
do split
if hk != 5 map_filter
grab labelS tokS 1
grab labelL tokL 1
do locate_line
set labelFile fileId
set matchAt labelS
set matchLen labelL
do query_match
set partOn matchOk
vibe map_filter
if symOnly = 1 map_symbols
if queryMode >= 9 map_roles
if queryMode = 8 pc_line
if queryMode = 4 map_part
if queryMode = 3 map_uses
if queryMode = 2 map_find
if queryMode = 7 map_hot
if hk = 5 map_show
if hk = 33 map_show
if hk = 1 map_show
if hk = 2 map_show
slide map_next
vibe map_symbols
if hk <= 2 map_show
if hk = 5 map_show
slide map_next
vibe map_hot
if hk != 5 map_next
add diffAt 4
do diff_decode
set meterValue diffWord
if meterValue = 0 map_next
slide map_show
vibe map_part
if partOn = 0 map_next
slide map_show
vibe map_find
set matchAt ls
set matchLen le
sub matchLen ls
do query_match
if matchOk = 0 map_next
slide map_show
vibe map_uses
set i 1
vibe map_operand
if i >= ntok map_next
grab matchAt tokS i
grab matchLen tokL i
do query_match
if matchOk = 1 map_show
add i 1
slide map_operand
vibe map_show
add queryCount 1
if queryCount <= querySkip map_next
if resultN >= 40 map_more
if resultAt >= 8000 map_more
do print_location
if queryMode != 7 normal_map
num listing resultAt meterValue
ink listing resultAt x\s
vibe normal_map
if queryMode != 3 map_size
do written_token
if hk <= 2 map_def
if hk = 5 map_def
if i = tokenIx map_write
ink listing resultAt read\s
slide map_label
vibe map_write
ink listing resultAt write\s
slide map_label
vibe map_def
ink listing resultAt def\s
slide map_size
vibe map_label
if labelL = 0 map_size
copy listing resultAt src labelS labelL
push listing resultAt 32
vibe map_size
grab t lineCode lineno
set u lineno
add u 1
grab codeSize lineCode u
sub codeSize t
mul codeSize 4
num listing resultAt codeSize
ink listing resultAt B\s
set t le
sub t ls
if t <= 300 map_line
set t 300
vibe map_line
copy listing resultAt src ls t
push listing resultAt 10
add resultN 1
if queryMode = 8 map_end
slide map_next
vibe map_more
ink listing resultAt next=
add querySkip resultN
num listing resultAt querySkip
push listing resultAt 10
vibe map_end
if queryMode = 10 brief_emit
if queryMode != 8 map_emit
if resultN = 0 bad_pc
vibe map_emit
spill listing resultAt
dip 0
vibe trace_diff
slurp out query diffSize
arg query 4 got
if got = 0 usage
slurp importData query diffOther
if diffSize >= 1048576 usage
if diffOther >= 1048576 usage
set diffIndex 0
vibe diff_next
if diffIndex >= diffSize diff_end
if diffIndex >= diffOther diff_short
grab t out diffIndex
grab u importData diffIndex
if t != u diff_found
add diffIndex 1
slide diff_next
vibe diff_end
if diffSize != diffOther diff_short
yap identical
dip 0
vibe diff_short
yap trace length differs
dip 1
vibe diff_found
and diffIndex 0xFFFFFFF0
set t diffIndex
add t 16
if t > diffSize diff_short
if t > diffOther diff_short
set resultAt 0
set diffAt diffIndex
do diff_decode
set lineno diffWord
do print_location
ink listing resultAt record=
shr t diffIndex 4
num listing resultAt t
ink listing resultAt \swas=
add diffAt 8
do diff_decode
num listing resultAt diffWord
ink listing resultAt \snow=
copy out diffAt importData diffAt 4
sub diffAt 4
do diff_decode
num listing resultAt diffWord
push listing resultAt 10
spill listing resultAt
dip 1
vibe diff_decode
set diffShift 0
set diffWord 0
vibe diff_byte
set t diffShift
shr t 3
add t diffAt
grab t out t
shl t diffShift
or diffWord t
add diffShift 8
if diffShift < 32 diff_byte
done
vibe m_line
set ma 0
ink msg ma line\s
num msg ma lineno
ink msg ma :\s
done
vibe m_tok
copy msg ma src mS mL
done
vibe m_end
ink msg ma \n
spill msg ma
if nunk != 0 unk_report
dip 1
vibe toobig
set ma 0
ink msg ma memory map is larger than 1 GiB
slide m_end
vibe farjump
do m_line
ink msg ma this jump reaches more than 1 MB of code; split the program
slide m_end
vibe fartext
do m_line
ink msg ma this text is more than 1 MB of code away
slide m_end
vibe needwindow
do m_line
ink msg ma paint and feel need a window line in the program
slide m_end
vibe idxpast
do m_line
ink msg ma the index is past the end of the block
slide m_end
vibe badwindow
do m_line
ink msg ma window takes a width and a height, each 1..4096, then a title
slide m_end
vibe painttoosmall
do m_line
ink msg ma the tape must hold width x height x 4 bytes
slide m_end
vibe notlinux
do m_line
ink msg ma not on linux yet:\s
set mS hs
set mL hl
do m_tok
slide m_end
vibe notmac
do m_line
ink msg ma not on mac yet:\s
set mS hs
set mL hl
do m_tok
slide m_end
vibe ffirange
do m_line
ink msg ma offset past the end of the block
slide m_end
vibe notwin
do m_line
ink msg ma not on windows yet:\s
set mS hs
set mL hl
do m_tok
slide m_end
vibe needamp
do m_line
ink msg ma bump needs amp somewhere in the program
slide m_end
vibe usage
set ma 0
ink msg ma usage: yap program.yap out [mac|linux|linux-arm64|windows] or --map | --find text | --uses name | --part name | --hot counters | --watch slot out | --diff a b | --pc offset [binary] | --debug out | --brief name | --writes name | --color | --spans | --rules words | help
slide m_end
vibe cantread
set ma 0
ink msg ma cannot read\s
copy msg ma inpath 0 got
slide m_end
vibe cantwrite
set ma 0
ink msg ma cannot write\s
arg outpath 2 got
copy msg ma outpath 0 got
slide m_end
vibe w_fence
if ntok != 1 wrongparts
push code pc 0xD5033BBF
push code pc 0xD503203F
slide e_next
vibe w_parent
if ntok != 2 wrongparts
set ti 1
do getslot
set dst sa
push code pc 0xD28004F0
push code pc 0xD4001001
set pr 0
set po dst
do e_str
slide e_next
vibe wx_coreword
if elf = 0 nocores
if hk = 104 wx_fence
if hk = 105 wx_parent
if hk = 54 wx_team
slide wx_meet
vibe wx_fence
if ntok != 1 wrongparts
push xc xn 0xF
push xc xn 0xAE
push xc xn 0xF0
push xc xn 0xF3
push xc xn 0x90
slide wx_next
vibe wx_parent
if ntok != 2 wrongparts
set ti 1
do getslot
set xo sa
push xc xn 0xB8
push xc xn 0x6E
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0xF
push xc xn 0x5
set xr 0
do xw_store
slide wx_next
vibe wx_team
if ntok != 3 wrongparts
set ti 2
do getslot
set xdst sa
set ti 1
do getarg
set xr 0
do xw_load
push xc xn 0x41
push xc xn 0x89
push xc xn 0x87
push xc xn 0xAC
push xc xn 0x2
push xc xn 0x0
push xc xn 0x0
push xc xn 0x41
push xc xn 0xC7
push xc xn 0x87
push xc xn 0xA8
push xc xn 0x2
push xc xn 0x0
push xc xn 0x0
push xc xn 0x1
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0x41
push xc xn 0x8B
push xc xn 0x87
push xc xn 0xA8
push xc xn 0x2
push xc xn 0x0
push xc xn 0x0
push xc xn 0x41
push xc xn 0x3B
push xc xn 0x87
push xc xn 0xAC
push xc xn 0x2
push xc xn 0x0
push xc xn 0x0
push xc xn 0x73
push xc xn 0x28
push xc xn 0xB8
push xc xn 0x39
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0xF
push xc xn 0x5
push xc xn 0x85
push xc xn 0xC0
push xc xn 0x74
push xc xn 0x9
push xc xn 0x41
push xc xn 0xFF
push xc xn 0x87
push xc xn 0xA8
push xc xn 0x2
push xc xn 0x0
push xc xn 0x0
push xc xn 0xEB
push xc xn 0xDC
push xc xn 0x41
push xc xn 0x8B
push xc xn 0x87
push xc xn 0xA8
push xc xn 0x2
push xc xn 0x0
push xc xn 0x0
push xc xn 0x41
push xc xn 0xC7
push xc xn 0x87
push xc xn 0xA8
push xc xn 0x2
push xc xn 0x0
push xc xn 0x0
push xc xn 0xFF
push xc xn 0xFF
push xc xn 0xFF
push xc xn 0xFF
push xc xn 0xEB
push xc xn 0x2
push xc xn 0x31
push xc xn 0xC0
set xo xdst
set xr 0
do xw_store
slide wx_next
vibe wx_meet
if ntok != 1 wrongparts
push xc xn 0x41
push xc xn 0x83
push xc xn 0xBF
push xc xn 0xA8
push xc xn 0x2
push xc xn 0x0
push xc xn 0x0
push xc xn 0xFF
push xc xn 0x75
push xc xn 0x9
push xc xn 0x31
push xc xn 0xFF
push xc xn 0xB8
push xc xn 0x3C
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0xF
push xc xn 0x5
push xc xn 0x41
push xc xn 0x8B
push xc xn 0x87
push xc xn 0xAC
push xc xn 0x2
push xc xn 0x0
push xc xn 0x0
push xc xn 0xFF
push xc xn 0xC8
push xc xn 0x41
push xc xn 0x89
push xc xn 0x87
push xc xn 0xA8
push xc xn 0x2
push xc xn 0x0
push xc xn 0x0
push xc xn 0x41
push xc xn 0x83
push xc xn 0xBF
push xc xn 0xA8
push xc xn 0x2
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0x74
push xc xn 0x1E
push xc xn 0x48
push xc xn 0xC7
push xc xn 0xC7
push xc xn 0xFF
push xc xn 0xFF
push xc xn 0xFF
push xc xn 0xFF
push xc xn 0x31
push xc xn 0xF6
push xc xn 0x31
push xc xn 0xD2
push xc xn 0x45
push xc xn 0x31
push xc xn 0xD2
push xc xn 0xB8
push xc xn 0x3D
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0xF
push xc xn 0x5
push xc xn 0x41
push xc xn 0xFF
push xc xn 0x8F
push xc xn 0xA8
push xc xn 0x2
push xc xn 0x0
push xc xn 0x0
push xc xn 0xEB
push xc xn 0xD8
push xc xn 0x41
push xc xn 0xC7
push xc xn 0x87
push xc xn 0xA8
push xc xn 0x2
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
push xc xn 0x0
slide wx_next
vibe nocores
do m_line
ink msg ma not on Windows yet: cores, bond, fence and parent
slide m_end
vibe unknownword
do m_line
ink msg ma unknown word\s
set mS hs
set mL hl
do m_tok
slide m_end
vibe wrongparts
do m_line
ink msg ma wrong number of parts for\s
set mS hs
set mL hl
do m_tok
do wp_form
slide m_end
vibe wp_form
do teach_fill
set thi 0
vibe wf_line
if thi >= thl wf_done
set thj 0
vibe wf_cmp
if thj >= hl wf_space
add t thi thj
grab c helpt t
set u hs
add u thj
grab tgc src u
if c != tgc wf_skip
add thj 1
slide wf_cmp
vibe wf_space
add t thi thj
grab c helpt t
if c != 32 wf_skip
ink msg ma ; the form is:\s
vibe wf_copy
grab c helpt thi
if c = 10 wf_done
push msg ma c
add thi 1
slide wf_copy
vibe wf_skip
grab c helpt thi
add thi 1
if c != 10 wf_skip
slide wf_line
vibe wf_done
done
vibe squadform
do m_line
ink msg ma squads take: squad s, set add sub mul and or xor shl shr sar abs, grab s row i, drop row i s, pick n s s > n
slide m_end
vibe toomanysq
do m_line
ink msg ma at most 16 squads
slide m_end
vibe shape
do m_line
ink msg ma stash name | row name size | tape name size
slide m_end
vibe badsize
do m_line
ink msg ma size must be 1..16777216
slide m_end
vibe badname
do m_line
ink msg ma bad name\s
set mS nmS
set mL nmL
do m_tok
slide m_end
vibe dupname
do m_line
set mS nmS
set mL nmL
do m_tok
ink msg ma \sdeclared twice
slide m_end
vibe toomany
do m_line
ink msg ma too many stash slots
slide m_end
vibe badnumber
do m_line
ink msg ma bad number\s
set mS gS
set mL gL
do m_tok
slide m_end
vibe badchar
do m_line
ink msg ma bad character\s
set mS gS
set mL gL
do m_tok
slide m_end
vibe unknownname
do m_line
ink msg ma unknown name\s
set mS nmS
set mL nmL
do m_tok
ink msg ma ; declare it first: stash\s
do m_tok
ink msg ma \sfor a number, or tape\s
do m_tok
ink msg ma \s256 for bytes
slide m_end
vibe flag_first
grab c inpath 2
if c != 'h flag_say
grab c inpath 3
if c != 'e flag_say
grab c inpath 6
if c = 0 teach_help
vibe flag_say
set ma 0
ink msg ma the program comes first: ./yap app.yap\s
copy msg ma inpath 0 got
ink msg ma \s... (try ./yap help)
slide m_end
vibe wrongkind
do m_line
set mS nmS
set mL nmL
do m_tok
ink msg ma \sis the wrong kind here
slide m_end
vibe notblock
do m_line
set mS nmS
set mL nmL
do m_tok
ink msg ma \sis not a row or tape
slide m_end
vibe nottape
do m_line
grab mS tokS 1
grab mL tokL 1
do m_tok
ink msg ma \sis not a tape
slide m_end
vibe badcompare
do m_line
ink msg ma compare with = != < >= > <=
slide m_end
vibe dipcode
do m_line
ink msg ma dip takes 0..255
slide m_end
vibe vibetwice
do m_line
ink msg ma vibe\s
set mS lbS
set mL lbL
do m_tok
ink msg ma \stwice
slide m_end
vibe nolabel
do m_line
ink msg ma no vibe\s
set mS lbS
set mL lbL
do m_tok
slide m_end
vibe notascii
do m_line
ink msg ma text must be ASCII
slide m_end
vibe badescape
do m_line
ink msg ma escapes are \\e \\n \\s \\0 \\\\
slide m_end
vibe emptytext
do m_line
ink msg ma empty text
slide m_end
vibe longtext
do m_line
ink msg ma text longer than 65535 bytes
slide m_end
-- rules: table, shared, ticks and rule lines, written out as parts and a driver before the sugar pass
tape ruo 16777216
tape rukw 128
tape rusw 256
row rfS 4096
row rfL 4096
row rfP 4096
row rfQ 4096
row rfB 4096
row rfE 4096
row rsI 16
row rsE 16
row rfaS 8
row rfaE 8
row rpmS 8
row rpmL 8
row rtS 4096
row rtL 4096
row rtNS 4096
row rtNL 4096
row rtC 4096
row rtK 4096
row rcS 65536
row rcL 65536
row rvGS 16384
row rvGL 16384
row rvS 16384
row rvL 16384
row rrS 65536
row rrL 65536
row rrE 65536
row rhS 66
row rhL 66
row rrH 65536
row rrHS 65536
row rrHE 65536
row rrLn 65536
row rrR 65536
row itS 131072
row itE 131072
row itLn 131072
row inS 4096
row inE 4096
row inHS 4096
row inNS 4096
row inNL 4096
row inLn 4096
row rqwS 16
row rqwL 16
tape ruqx 4096
tape ruqt 65536
row rwS 64
row rwL 64
row ruFS 256
vibe rules
ruat = 0
ink rukw ruat table shared rule ticks writes start tick end id now instead formula cores
rusn = 0
ink rusw rusn print paint feel roll seed window nap dip spill dump slurp yap bump amp team meet do ink num copy peep raw arg push pack fence parent
rtn = 0
rcn = 0
rvn = 0
rrn = 0
rin = 0
rfn = 0
ruitn = 0
ruitopen = 0
ruCores = 1
ruJn = 0
ruTkS = 0
ruTkL = 0
p = 0
lineno = 0
while p < size {
  rup0 = p
  do readline
  rukind = 0
  if ls < le && ls == rup0 {
    if ruitopen == 1 {
      itE[ruitn - 1] = rup0
      ruitopen = 0
    }
    ruq = ls
    do ru_next
    do ru_kind
  }
  if rukind == 1 || rukind == 2 || rukind == 3 || rukind == 5 || rukind == 6 {
    if ruitn < 131072 {
      itS[ruitn] = rup0
      itLn[ruitn] = lineno
      ruitn++
      ruitopen = 1
    }
  }
  if rukind == 5 {
    do ru_scaninstead
  }
  if rukind == 6 {
    do ru_scanformula
  }
  if rukind == 8 {
    do ru_next
    ruCores = 0
    rubq = 0
    while rubq < ruaL {
      ruCores = ruCores * 10 + src[ruaS + rubq] - 48
      rubq++
    }
    if ruCores < 1 || ruCores > 255 {
      slide ru_badcores
    }
  }
  if rukind == 1 {
    do ru_scanrule
  }
  if rukind == 2 {
    do ru_scantable
  }
  if rukind == 3 {
    do ru_scanshared
  }
  if rukind == 4 {
    do ru_next
    ruTkS = ruaS
    ruTkL = ruaL
  }
}
if ruitopen == 1 {
  itE[ruitn - 1] = size
}
if rulesQuery == 1 {
  do ru_query
}
ruk = 0
while ruk < rin {
  do ru_resolve
  ruk++
}
if rrn == 0 {
  slide ru_off
}
ruso = 0
ruopen = 0
rucond = 0
rut = 0xFFFFFFFF
rwn = 0
rufirst = 1
ruik = 0
rulk = 0
rurk = 0
ruskip = 0
ruj = 1
while ruj < fileCount {
  ruFS[ruj] = fileStart[ruj]
  ruj++
}
p = 0
lineno = 0
while p < size {
  rup0 = p
  do readline
  rueol = p - 1
  ruln = 0
  if rufirst == 1 {
    do ru_driver
    rufirst = 0
  }
  rukind = 0
  rutop = 0
  if ls < le && ls == rup0 {
    rutop = 1
    ruq = ls
    do ru_next
    do ru_kind
  }
  if rutop == 1 && ruopen == 1 {
    do ru_close
  }
  if rutop == 1 {
    ruskip = 0
  }
  if rukind == 1 {
    if rrR[rurk] != 0 {
      ruskip = 1
      rukind = 7
    }
    rurk++
  }
  if rukind == 1 || rukind == 5 {
    do ru_head
  } else if rukind == 7 {
    rukind = 7
  } else if ruskip == 1 {
    ruskip = 1
  } else if rukind == 2 {
    do ru_emtable
  } else if rukind == 3 {
    do ru_emshared
  } else if rukind == 4 {
    rukind = 4
  } else if rukind == 6 {
    rukind = 6
  } else if rukind == 8 {
    rukind = 8
  } else if ruopen == 1 && ls < le {
    do ru_seg
    rbS = ls
    rbE = le
    rubl = 1
    do ru_body
  } else {
    do ru_raw
  }
  if rueol < size {
    push ruo ruso 10
  }
}
if ruopen == 1 {
  ruln = 0
  if rueol >= size {
    ruln = 1
  }
  do ru_close
}
if ruCores > 1 {
  ruln = 1
  do ru_cparts
}
if ruso >= 16777216 {
  slide ru_toobig
}
ruat = 0
copy src ruat ruo 0 ruso
size = ruso
ruj = 1
while ruj < fileCount {
  fileStart[ruj] = ruFS[ruj]
  ruj++
}
vibe ru_off
done
vibe ru_next
while ruq < le {
  if src[ruq] != 32 {
    break
  }
  ruq++
}
ruaS = ruq
while ruq < le {
  if src[ruq] == 32 {
    break
  }
  ruq++
}
ruaL = ruq - ruaS
done
vibe ru_eq
ruz = 0
if ruaL == rukL {
  ruz = 1
  rui1 = 0
  while rui1 < ruaL {
    if src[ruaS + rui1] != rukw[rukS + rui1] {
      ruz = 0
      break
    }
    rui1++
  }
}
done
vibe ru_cmp
ruz = 0
if rpL == rqL {
  ruz = 1
  rui2 = 0
  while rui2 < rpL {
    if src[rpS + rui2] != src[rqS + rui2] {
      ruz = 0
      break
    }
    rui2++
  }
}
done
vibe ru_kind
rukind = 0
rukS = 13
rukL = 4
do ru_eq
if ruz == 1 {
  rukind = 1
}
rukS = 0
rukL = 5
do ru_eq
if ruz == 1 {
  rukind = 2
}
rukS = 6
rukL = 6
do ru_eq
if ruz == 1 {
  rukind = 3
}
rukS = 18
rukL = 5
do ru_eq
if ruz == 1 {
  rukind = 4
}
rukS = 53
rukL = 7
do ru_eq
if ruz == 1 {
  rukind = 5
}
rukS = 61
rukL = 7
do ru_eq
if ruz == 1 {
  rukind = 6
}
rukS = 69
rukL = 5
do ru_eq
if ruz == 1 {
  rukind = 8
}
done
vibe ru_scanrule
if rrn >= 65536 {
  slide ru_toomany
}
do ru_next
if ruaL == 0 {
  slide ru_noname
}
rrS[rrn] = ruaS
rrL[rrn] = ruaL
rrH[rrn] = ls
rrHS[rrn] = ruq
rrHE[rrn] = le
rrLn[rrn] = lineno
rrR[rrn] = 0
do ru_next
if ruaL > 0 {
  if src[ruaS + ruaL - 1] == ':' {
    ruaL--
  }
}
ruev = 9
rukS = 31
rukL = 5
do ru_eq
if ruz == 1 {
  ruev = 0
}
rukS = 37
rukL = 4
do ru_eq
if ruz == 1 {
  ruev = 1
}
rukS = 42
rukL = 3
do ru_eq
if ruz == 1 {
  ruev = 2
}
if ruev == 9 {
  slide ru_noevent
}
rrE[rrn] = ruev
rrn++
done
vibe ru_scantable
if rtn >= 4096 {
  slide ru_toomany
}
do ru_next
if ruaL == 0 {
  slide ru_badtable
}
rtS[rtn] = ruaS
rtL[rtn] = ruaL
do ru_next
if ruaL == 0 {
  slide ru_badtable
}
rtNS[rtn] = ruaS
rtNL[rtn] = ruaL
rtC[rtn] = rcn
loop {
  do ru_next
  if ruaL == 0 {
    break
  }
  if rcn >= 65536 {
    slide ru_toomany
  }
  rcS[rcn] = ruaS
  rcL[rcn] = ruaL
  rcn++
}
rtK[rtn] = rcn - rtC[rtn]
if rtK[rtn] == 0 {
  slide ru_badtable
}
rtn++
done
vibe ru_scanshared
do ru_next
if ruaL == 0 {
  slide ru_badshared
}
rugS = ruaS
rugL = ruaL
loop {
  do ru_next
  if ruaL == 0 {
    break
  }
  if rvn >= 16384 {
    slide ru_toomany
  }
  rvGS[rvn] = rugS
  rvGL[rvn] = rugL
  rvS[rvn] = ruaS
  rvL[rvn] = ruaL
  rvn++
}
done
vibe ru_seg
if ruln == 1 {
  push ruo ruso 30
}
ruln = 1
done
vibe ru_raw
if ruln == 1 {
  push ruo ruso 30
}
ruj = 1
while ruj < fileCount {
  ruf = fileStart[ruj]
  if ruf >= rup0 && ruf < rueol {
    ruFS[ruj] = ruso + ruf - rup0
  }
  ruj++
}
rulen = rueol - rup0
copy ruo ruso src rup0 rulen
done
vibe ru_driver
if ruCores > 1 {
  do ru_cdriver
  done
}
do ru_seg
ink ruo ruso stash id
do ru_seg
ink ruo ruso stash now
ruev = 0
do ru_calls
do ru_seg
ink ruo ruso now = 0
do ru_seg
ink ruo ruso while now <\s
if ruTkL == 0 {
  ink ruo ruso 1
} else {
  copy ruo ruso src ruTkS ruTkL
}
ink ruo ruso \s{
ruev = 1
do ru_calls
do ru_seg
ink ruo ruso now++
do ru_seg
ink ruo ruso }
ruev = 2
do ru_calls
do ru_seg
ink ruo ruso dip 0
done
vibe ru_cdriver
do ru_seg
ink ruo ruso bond
do ru_seg
ink ruo ruso row _sync 4
do ru_seg
ink ruo ruso row _done 256
do ru_seg
ink ruo ruso row _now 1
do ru_seg
ink ruo ruso stash id
do ru_seg
ink ruo ruso stash _w
do ru_seg
ink ruo ruso stash _wid
do ru_seg
ink ruo ruso team\s
num ruo ruso ruCores
ink ruo ruso \s_w
do ru_seg
ink ruo ruso if _w = 0 _wmain
do ru_seg
ink ruo ruso do _worker
do ru_seg
ink ruo ruso vibe _wmain
ruev = 0
do ru_calls
do ru_seg
ink ruo ruso _now[0] = 0
do ru_seg
ink ruo ruso while _now[0] <\s
if ruTkL == 0 {
  ink ruo ruso 1
} else {
  copy ruo ruso src ruTkS ruTkL
}
ink ruo ruso \s{
ruev = 1
do ru_calls
do ru_seg
ink ruo ruso _now[0] += 1
do ru_seg
ink ruo ruso }
ruev = 2
do ru_calls
do ru_seg
ink ruo ruso _sync[1] = 0xFFFFFFFF
do ru_seg
ink ruo ruso fence
do ru_seg
ink ruo ruso _sync[0] += 1
do ru_seg
ink ruo ruso meet
do ru_seg
ink ruo ruso dip 0
done
vibe ru_cparts
do ru_seg
ink ruo ruso vibe _wait
do ru_seg
ink ruo ruso fence
do ru_seg
ink ruo ruso grab _wg _sync 0
do ru_seg
ink ruo ruso set _wk 1
do ru_seg
ink ruo ruso vibe _wscan
do ru_seg
ink ruo ruso if _wk >=\s
num ruo ruso ruCores
ink ruo ruso \s_wall
do ru_seg
ink ruo ruso grab _wd _done _wk
do ru_seg
ink ruo ruso if _wd != _wg _wait
do ru_seg
ink ruo ruso add _wk 1
do ru_seg
ink ruo ruso slide _wscan
do ru_seg
ink ruo ruso vibe _wall
do ru_seg
ink ruo ruso fence
do ru_seg
ink ruo ruso done
do ru_seg
ink ruo ruso vibe _worker
do ru_seg
ink ruo ruso set _wid _w
do ru_seg
ink ruo ruso set _wseen 0
do ru_seg
ink ruo ruso set _wspin 0
do ru_seg
ink ruo ruso vibe _wloop
do ru_seg
ink ruo ruso fence
do ru_seg
ink ruo ruso grab _wg _sync 0
do ru_seg
ink ruo ruso if _wg = _wseen _widle
do ru_seg
ink ruo ruso set _wseen _wg
do ru_seg
ink ruo ruso grab _wj _sync 1
do ru_seg
ink ruo ruso if _wj = 0xFFFFFFFF _wquit
rubq = 0
while rubq < ruJn {
  do ru_seg
  ink ruo ruso if _wj =\s
  num ruo ruso rubq
  ink ruo ruso \s_wd
  num ruo ruso rubq
  rubq++
}
do ru_seg
ink ruo ruso slide _wdone
rubq = 0
while rubq < ruJn {
  do ru_seg
  ink ruo ruso vibe _wd
  num ruo ruso rubq
  do ru_seg
  ink ruo ruso do _p
  num ruo ruso rubq
  do ru_seg
  ink ruo ruso slide _wdone
  rubq++
}
do ru_seg
ink ruo ruso vibe _wdone
do ru_seg
ink ruo ruso fence
do ru_seg
ink ruo ruso drop _done _wid _wg
do ru_seg
ink ruo ruso set _wspin 0
do ru_seg
ink ruo ruso slide _wloop
do ru_seg
ink ruo ruso vibe _widle
do ru_seg
ink ruo ruso add _wspin 1
do ru_seg
ink ruo ruso if _wspin < 200000 _wloop
do ru_seg
ink ruo ruso set _wspin 0
do ru_seg
ink ruo ruso parent _wpp
do ru_seg
ink ruo ruso if _wpp = 1 _wquit
do ru_seg
ink ruo ruso nap 1
do ru_seg
ink ruo ruso slide _wloop
do ru_seg
ink ruo ruso vibe _wquit
do ru_seg
ink ruo ruso dip 0
do ru_seg
ink ruo ruso unbond
done
vibe ru_calls
ruk = 0
while ruk < rrn {
  if rrE[ruk] == ruev {
    do ru_seg
    if rrR[ruk] != 0 {
      ink ruo ruso do _rule
      rux = rrR[ruk] - 1
      num ruo ruso rux
    } else {
      ink ruo ruso do\s
      rux = rrS[ruk]
      ruy = rrL[ruk]
      copy ruo ruso src rux ruy
    }
  }
  ruk++
}
done
vibe ru_emtable
ruq = ls
do ru_next
do ru_next
rutS = ruaS
rutL = ruaL
do ru_next
runS = ruaS
runL = ruaL
loop {
  do ru_next
  if ruaL == 0 {
    break
  }
  do ru_seg
  ink ruo ruso row\s
  copy ruo ruso src rutS rutL
  push ruo ruso 95
  copy ruo ruso src ruaS ruaL
  push ruo ruso 32
  copy ruo ruso src runS runL
}
done
vibe ru_emshared
ruq = ls
do ru_next
do ru_next
rugS = ruaS
rugL = ruaL
loop {
  do ru_next
  if ruaL == 0 {
    break
  }
  do ru_seg
  if ruCores > 1 {
    ink ruo ruso row\s
  } else {
    ink ruo ruso stash\s
  }
  copy ruo ruso src rugS rugL
  push ruo ruso 95
  copy ruo ruso src ruaS ruaL
  if ruCores > 1 {
    ink ruo ruso \s1
  }
}
done
vibe ru_head
rhn = 0
ruq = ls
loop {
  do ru_next
  if ruaL == 0 {
    break
  }
  if rhn >= 64 {
    slide ru_longhead
  }
  rhS[rhn] = ruaS
  rhL[rhn] = ruaL
  rhn++
}
ruinst = 0
if rukind == 5 {
  ruinst = 1
  ruaS = rhS[1]
  ruaL = rhL[1]
  do ru_strip
  do ru_event
  if ruev != 9 {
    ruk = rhn
    while ruk > 1 {
      rhS[ruk] = rhS[ruk - 1]
      rhL[ruk] = rhL[ruk - 1]
      ruk--
    }
    rhn++
  }
}
do ru_seg
if ruinst == 1 {
  ink ruo ruso vibe _rule
  num ruo ruso ruik
  ruik++
} else {
  ruNS = rhS[1]
  ruNL = rhL[1]
  ink ruo ruso vibe\s
  copy ruo ruso src ruNS ruNL
}
ruw = rhn
ruk = 2
while ruk < rhn {
  ruaS = rhS[ruk]
  ruaL = rhL[ruk]
  rukS = 24
  rukL = 6
  do ru_eq
  if ruz == 1 {
    ruw = ruk
    break
  }
  ruk++
}
rut = 0xFFFFFFFF
rucA = 0
rux = rhS[2] + rhL[2] - 1
if src[rux] == ':' {
  rucA = 3
} else if ruw > 3 {
  ruaS = rhS[3]
  ruaL = rhL[3]
  rux = ruaS + ruaL - 1
  if src[rux] == ':' {
    ruaL--
    rucA = 4
  } else if ruw > 4 {
    slide ru_nocolon
  }
  do ru_findtable
}
if rucA != 0 && rucA >= ruw {
  slide ru_nocond
}
rwn = 0
ruk = ruw + 1
while ruk < rhn {
  rwS[rwn] = rhS[ruk]
  rwL[rwn] = rhL[ruk]
  do ru_checkwrite
  rwn++
  ruk++
}
rupar = 0
if rut != 0xFFFFFFFF && ruCores > 1 {
  rupar = 1
  ruk = 0
  while ruk < rwn {
    rux = 0
    while rux < rwL[ruk] {
      if src[rwS[ruk] + rux] == 46 {
        rupar = 0
      }
      rux++
    }
    ruk++
  }
  if rupar == 1 {
    do ru_bodyscan
  }
}
if rupar == 1 {
  rujob = ruJn
  ruJn++
  do ru_seg
  ink ruo ruso _sync[1] =\s
  num ruo ruso rujob
  do ru_seg
  ink ruo ruso fence
  do ru_seg
  ink ruo ruso _sync[0] += 1
  do ru_seg
  ink ruo ruso do _p
  num ruo ruso rujob
  do ru_seg
  ink ruo ruso do _wait
  do ru_seg
  ink ruo ruso done
  do ru_seg
  ink ruo ruso vibe _p
  num ruo ruso rujob
  do ru_seg
  ink ruo ruso _wlo =\s
  rux = rtNS[rut]
  ruy = rtNL[rut]
  copy ruo ruso src rux ruy
  ink ruo ruso \s* _wid /\s
  num ruo ruso ruCores
  do ru_seg
  ink ruo ruso _whi =\s
  copy ruo ruso src rux ruy
  ink ruo ruso \s* (_wid + 1) /\s
  num ruo ruso ruCores
  do ru_seg
  ink ruo ruso id = _wlo
  do ru_seg
  ink ruo ruso if _wlo >= _whi _pe
  num ruo ruso rujob
}
if rut != 0xFFFFFFFF {
  if rupar == 0 {
    do ru_seg
    ink ruo ruso id = 0
  }
  do ru_seg
  ink ruo ruso vibe _rl
  num ruo ruso rulk
  do ru_extent
  ruk = rtC[rut]
  ruk2 = ruk + rtK[rut]
  while ruk < ruk2 {
    do ru_colused
    if ruused == 1 {
      do ru_seg
      rux = rcS[ruk]
      ruy = rcL[ruk]
      copy ruo ruso src rux ruy
      ink ruo ruso \s=\s
      do ru_colname
      ink ruo ruso [id]
    }
    ruk++
  }
}
rucond = 0
if rucA != 0 {
  rucond = 1
  do ru_seg
  ink ruo ruso if\s
  rbS = rhS[rucA]
  rux = ruw - 1
  rbE = rhS[rux] + rhL[rux]
  rubl = 0
  do ru_body
  ink ruo ruso \s{
}
ruopen = 1
done
vibe ru_colname
rux = rtS[rut]
ruy = rtL[rut]
copy ruo ruso src rux ruy
push ruo ruso 95
rux = rcS[ruk]
ruy = rcL[ruk]
copy ruo ruso src rux ruy
done
vibe ru_findtable
rut = 0xFFFFFFFF
rusk = 0
while rusk < rtn {
  rpS = ruaS
  rpL = ruaL
  rqS = rtS[rusk]
  rqL = rtL[rusk]
  do ru_cmp
  if ruz == 1 {
    rut = rusk
    break
  }
  rusk++
}
if rut == 0xFFFFFFFF {
  slide ru_notable
}
done
vibe ru_dot
rudot = 0xFFFFFFFF
rux2 = 0
while rux2 < ruaL {
  if src[ruaS + rux2] == 46 {
    rudot = rux2
    break
  }
  rux2++
}
done
vibe ru_findshared
rufound = 0
rusk = 0
while rusk < rvn {
  rpS = ruaS
  rpL = rudot
  rqS = rvGS[rusk]
  rqL = rvGL[rusk]
  do ru_cmp
  if ruz == 1 {
    rpS = ruaS + rudot + 1
    rpL = ruaL - rudot - 1
    rqS = rvS[rusk]
    rqL = rvL[rusk]
    do ru_cmp
    if ruz == 1 {
      rufound = 1
      break
    }
  }
  rusk++
}
if rufound == 0 {
  rusk = 0
  while rusk < rtn {
    rpS = ruaS
    rpL = rudot
    rqS = rtS[rusk]
    rqL = rtL[rusk]
    do ru_cmp
    if ruz == 1 {
      rudk1 = rtC[rusk]
      rudk2 = rudk1 + rtK[rusk]
      while rudk1 < rudk2 {
        rpS = ruaS + rudot + 1
        rpL = ruaL - rudot - 1
        rqS = rcS[rudk1]
        rqL = rcL[rudk1]
        do ru_cmp
        if ruz == 1 {
          rufound = 2
          break
        }
        rudk1++
      }
      break
    }
    rusk++
  }
}
if rufound == 0 {
  slide ru_noshared
}
done
vibe ru_findcol
rucol = 0xFFFFFFFF
if rut != 0xFFFFFFFF {
  rusk = rtC[rut]
  rusk2 = rusk + rtK[rut]
  while rusk < rusk2 {
    rpS = ruaS
    rpL = ruaL
    rqS = rcS[rusk]
    rqL = rcL[rusk]
    do ru_cmp
    if ruz == 1 {
      rucol = rusk
      break
    }
    rusk++
  }
}
done
vibe ru_checkwrite
ruaS = rwS[rwn]
ruaL = rwL[rwn]
do ru_dot
if rudot != 0xFFFFFFFF {
  do ru_findshared
} else {
  do ru_findcol
  if rucol == 0xFFFFFFFF {
    slide ru_badwrite
  }
}
done
vibe ru_close
if rut != 0xFFFFFFFF {
  ruk3 = 0
  while ruk3 < rwn {
    ruaS = rwS[ruk3]
    ruaL = rwL[ruk3]
    do ru_findcol
    if rucol != 0xFFFFFFFF {
      do ru_seg
      ruk = rucol
      do ru_colname
      ink ruo ruso [id] =\s
      copy ruo ruso src ruaS ruaL
    }
    ruk3++
  }
}
if rucond == 1 {
  do ru_seg
  ink ruo ruso }
}
if rut != 0xFFFFFFFF {
  do ru_seg
  ink ruo ruso id++
  do ru_seg
  if rupar == 1 {
    ink ruo ruso if id < _whi _rl
    num ruo ruso rulk
    do ru_seg
    ink ruo ruso vibe _pe
    num ruo ruso rujob
  } else {
    ink ruo ruso if id <\s
    rux = rtNS[rut]
    ruy = rtNL[rut]
    copy ruo ruso src rux ruy
    ink ruo ruso \s_rl
    num ruo ruso rulk
  }
  rulk++
}
do ru_seg
ink ruo ruso done
ruopen = 0
done
vibe ru_isname
runm = 0
rudig = 0
if ruc >= 'a' && ruc <= 'z' {
  runm = 1
}
if ruc >= 'A' && ruc <= 'Z' {
  runm = 1
}
if ruc >= '0' && ruc <= '9' {
  runm = 1
  rudig = 1
}
if ruc == 95 || ruc == 46 {
  runm = 1
}
done
vibe ru_body
if rubl == 1 {
  do headword
  ruw2 = 0
  if hk >= 7 && hk <= 20 {
    ruw2 = 1
  }
  if hk == 32 || hk == 56 {
    ruw2 = 1
  }
  if hk >= 50 && hk <= 53 {
    ruw2 = 1
  }
  if ruw2 == 1 {
    ruq = ls
    do ru_next
    do ru_next
    do ru_target
  }
}
rui = rbS
rupn = 0
rfd = 0
rzb = size + 1
loop {
  if rui >= rbE {
    if rfd == 0 {
      break
    }
    rfd--
    rui = rsI[rfd]
    rbE = rsE[rfd]
    rupn = 1
    continue
  }
  ruc = src[rui]
  if ruc == 34 {
    push ruo ruso ruc
    rui++
    while rui < rbE {
      ruc = src[rui]
      push ruo ruso ruc
      rui++
      if ruc == 34 {
        break
      }
    }
    rupn = 0
    continue
  }
  if ruc == 39 {
    push ruo ruso ruc
    rui++
    if rui < rbE {
      ruc = src[rui]
      push ruo ruso ruc
      rui++
    }
    if rui < rbE {
      if src[rui] == 39 {
        push ruo ruso 39
        rui++
      }
    }
    rupn = 0
    continue
  }
  do ru_isname
  if runm == 1 && rupn == 0 && rudig == 0 && ruc != 46 {
    ruiS = rui
    while rui < rbE {
      ruc = src[rui]
      do ru_isname
      if runm == 0 {
        break
      }
      rui++
    }
    ruiL = rui - ruiS
    rff = 0xFFFFFFFF
    if rui < rbE && rfn > 0 {
      if src[rui] == 40 {
        do ru_findformula
      }
    }
    if rff != 0xFFFFFFFF {
      do ru_expand
      rupn = 0
      continue
    }
    do ru_ident
    rupn = 1
    continue
  }
  push ruo ruso ruc
  rupn = runm
  rui++
}
done
vibe ru_scanformula
if rfn >= 4096 {
  slide ru_toomany
}
do ru_next
if ruaL == 0 {
  slide ru_badformula
}
rfS[rfn] = ruaS
rfL[rfn] = ruaL
rfP[rfn] = ruq
loop {
  do ru_next
  if ruaL == 0 {
    slide ru_badformula
  }
  if ruaL == 1 && src[ruaS] == 61 {
    break
  }
}
rfQ[rfn] = ruaS
rfB[rfn] = ruq
rfE[rfn] = le
rfn++
done
vibe ru_findformula
rpk = 0
while rpk < rfn {
  rpS = ruiS
  rpL = ruiL
  rqS = rfS[rpk]
  rqL = rfL[rpk]
  do ru_cmp
  if ruz == 1 {
    rff = rpk
    break
  }
  rpk++
}
done
vibe ru_expand
rfan = 0
rux = rui + 1
rfaS[0] = rux
rdep = 0
loop {
  if rux >= rbE {
    slide ru_badcall
  }
  ruc = src[rux]
  if ruc == 40 {
    rdep++
  }
  if ruc == 41 {
    if rdep == 0 {
      break
    }
    rdep--
  }
  if ruc == 44 && rdep == 0 {
    rfaE[rfan] = rux
    rfan++
    if rfan >= 8 {
      slide ru_badcall
    }
    rfaS[rfan] = rux + 1
  }
  rux++
}
rfaE[rfan] = rux
rfan++
rcl = rux + 1
rle = le
le = rfQ[rff]
ruq = rfP[rff]
rpn = 0
loop {
  do ru_next
  if ruaL == 0 {
    break
  }
  if rpn >= 8 {
    slide ru_badcall
  }
  rpmS[rpn] = ruaS
  rpmL[rpn] = ruaL
  rpn++
}
le = rle
if rpn != rfan {
  slide ru_badargs
}
if rfd >= 16 {
  slide ru_deepformula
}
rsI[rfd] = rcl
rsE[rfd] = rbE
rfd++
rqe2 = rfE[rff]
if rzb + rqe2 - rfB[rff] + rbE - rbS + 64 >= 16777216 {
  slide ru_toobig
}
rzs = rzb
src[rzb] = 40
rzb++
rqq = rfB[rff]
while rqq < rqe2 {
  ruc = src[rqq]
  rfx = 0
  if ruc >= 'a' && ruc <= 'z' {
    rfx = 1
  }
  if ruc >= 'A' && ruc <= 'Z' {
    rfx = 1
  }
  if rfx == 1 && rqq > rfB[rff] {
    ruc = src[rqq - 1]
    do ru_isname
    if runm == 1 {
      rfx = 0
    }
    ruc = src[rqq]
  }
  if rfx == 1 {
    ruiS = rqq
    while rqq < rqe2 {
      ruc = src[rqq]
      do ru_isname
      if runm == 0 {
        break
      }
      rqq++
    }
    ruiL = rqq - ruiS
    rpk = 0
    rfx = 0xFFFFFFFF
    while rpk < rpn {
      rpS = ruiS
      rpL = ruiL
      rqS = rpmS[rpk]
      rqL = rpmL[rpk]
      do ru_cmp
      if ruz == 1 {
        rfx = rpk
        break
      }
      rpk++
    }
    if rfx == 0xFFFFFFFF {
      copy src rzb src ruiS ruiL
    } else {
      src[rzb] = 40
      rzb++
      rux = rfaS[rfx]
      ruy = rfaE[rfx] - rux
      copy src rzb src rux ruy
      src[rzb] = 41
      rzb++
    }
    continue
  }
  src[rzb] = ruc
  rzb++
  rqq++
}
src[rzb] = 41
rzb++
rui = rzs
rbE = rzb
done
vibe ru_badformula
do m_line
ink msg ma a formula line is: formula name value value = expression
slide m_end
vibe ru_badcall
do m_line
ink msg ma a formula call closes its ( on the same line and passes at most 8 values
slide m_end
vibe ru_badargs
do m_line
copy msg ma src ruiS ruiL
ink msg ma \stakes\s
num msg ma rpn
ink msg ma \svalues, given\s
num msg ma rfan
slide m_end
vibe ru_deepformula
do m_line
ink msg ma formulas call each other more than 16 deep
slide m_end
vibe ru_ident
rudot = 0xFFFFFFFF
rux = 0
while rux < ruiL {
  ruc = src[ruiS + rux]
  if ruc == 95 {
    slide ru_under
  }
  if ruc == 46 && rudot == 0xFFFFFFFF {
    rudot = rux
  }
  rux++
}
if rudot == 0xFFFFFFFF {
  ruz = 0
  if ruCores > 1 {
    ruaS = ruiS
    ruaL = ruiL
    rukS = 49
    rukL = 3
    do ru_eq
  }
  if ruz == 1 {
    ink ruo ruso _now[0]
  } else {
    copy ruo ruso src ruiS ruiL
  }
} else {
  ruaS = ruiS
  ruaL = ruiL
  do ru_findshared
  copy ruo ruso src ruiS rudot
  push ruo ruso 95
  rux = ruiS + rudot + 1
  ruy = ruiL - rudot - 1
  copy ruo ruso src rux ruy
  if ruCores > 1 && rufound == 1 {
    ink ruo ruso [0]
  }
}
do ru_isassign
if ruas == 1 {
  ruaS = ruiS
  ruaL = ruiL
  do ru_target
}
done
vibe ru_isassign
ruas = 0
rux = rui
while rux < rbE {
  if src[rux] != 32 {
    break
  }
  rux++
}
if rux < rbE && src[rux] == 91 {
  rudep = 0
  while rux < rbE {
    if src[rux] == 91 {
      rudep++
    }
    if src[rux] == 93 {
      rudep--
      if rudep == 0 {
        rux++
        break
      }
    }
    rux++
  }
  while rux < rbE {
    if src[rux] != 32 {
      break
    }
    rux++
  }
}
ruc1 = 0
ruc2 = 0
ruc3 = 0
if rux < rbE {
  ruc1 = src[rux]
}
if rux + 1 < rbE {
  ruc2 = src[rux + 1]
}
if rux + 2 < rbE {
  ruc3 = src[rux + 2]
}
if ruc1 == '=' && ruc2 != '=' {
  ruas = 1
}
if ruc2 == '=' {
  if ruc1 == '+' || ruc1 == '-' || ruc1 == '*' || ruc1 == '/' {
    ruas = 1
  }
  if ruc1 == '%' || ruc1 == '&' || ruc1 == '|' || ruc1 == '^' {
    ruas = 1
  }
}
if ruc1 == '<' && ruc2 == '<' && ruc3 == '=' {
  ruas = 1
}
if ruc1 == '>' && ruc2 == '>' && ruc3 == '=' {
  ruas = 1
}
if ruc1 == '+' && ruc2 == '+' {
  ruas = 1
}
if ruc1 == '-' && ruc2 == '-' {
  ruas = 1
}
done
vibe ru_target
rukS = 46
rukL = 2
do ru_eq
if ruz == 1 {
  slide ru_readonly
}
rukS = 49
rukL = 3
do ru_eq
if ruz == 1 {
  slide ru_readonly
}
do ru_dot
rulim = 0
if rudot != 0xFFFFFFFF {
  rulim = 1
} else {
  do ru_findcol
  if rucol != 0xFFFFFFFF {
    rulim = 1
  }
}
if rulim == 1 {
  ruin = 0
  ruk4 = 0
  while ruk4 < rwn {
    rpS = ruaS
    rpL = ruaL
    rqS = rwS[ruk4]
    rqL = rwL[ruk4]
    do ru_cmp
    if ruz == 1 {
      ruin = 1
      break
    }
    ruk4++
  }
  if ruin == 0 {
    slide ru_unlisted
  }
}
done
vibe ru_strip
if ruaL > 0 {
  if src[ruaS + ruaL - 1] == ':' {
    ruaL--
  }
}
done
vibe ru_event
ruev = 9
rukS = 31
rukL = 5
do ru_eq
if ruz == 1 {
  ruev = 0
}
rukS = 37
rukL = 4
do ru_eq
if ruz == 1 {
  ruev = 1
}
rukS = 42
rukL = 3
do ru_eq
if ruz == 1 {
  ruev = 2
}
done
vibe ru_scaninstead
if rin >= 4096 {
  slide ru_toomany
}
inS[rin] = ls
inE[rin] = le
inLn[rin] = lineno
inNL[rin] = 0
do ru_next
if ruaL == 0 {
  slide ru_insteadshape
}
inHS[rin] = ruaS
rux = ruaS
ruy = ruaL
do ru_strip
do ru_event
if ruev == 9 {
  inNS[rin] = rux
  inNL[rin] = ruy
  inHS[rin] = ruq
}
rin++
done
vibe ru_resolve
lineno = inLn[ruk]
rufound = 0xFFFFFFFF
le = inE[ruk]
ruq = inHS[ruk]
do ru_next
do ru_strip
do ru_event
if ruev == 9 {
  slide ru_insteadshape
}
if inNL[ruk] != 0 {
  rusk = 0
  while rusk < rrn {
    rpS = inNS[ruk]
    rpL = inNL[ruk]
    rqS = rrS[rusk]
    rqL = rrL[rusk]
    do ru_cmp
    if ruz == 1 {
      rufound = rusk
      break
    }
    rusk++
  }
  if rufound == 0xFFFFFFFF {
    slide ru_noreplace
  }
  if rrE[rufound] != ruev {
    slide ru_insteadevent
  }
} else {
  rusk = 0
  while rusk < rrn {
    rsA = rrHS[rusk]
    rsAE = rrHE[rusk]
    rsB = inHS[ruk]
    rsBE = inE[ruk]
    do ru_sig
    if rusig == 1 {
      rufound = rusk
      break
    }
    rusk++
  }
  if rufound == 0xFFFFFFFF {
    slide ru_nomatch
  }
}
rrR[rufound] = ruk + 1
done
vibe ru_sig
rusig = 1
ruwr = 0
rqa = rsA
rqb = rsB
loop {
  le = rsAE
  ruq = rqa
  do ru_next
  rta = ruaS
  rtal = ruaL
  rqa = ruq
  le = rsBE
  ruq = rqb
  do ru_next
  rtb = ruaS
  rtbl = ruaL
  rqb = ruq
  if rtal == 0 && rtbl == 0 {
    break
  }
  rpS = rta
  rpL = rtal
  rqS = rtb
  rqL = rtbl
  do ru_cmp
  if ruz == 0 {
    rusig = 0
    break
  }
  ruaS = rta
  ruaL = rtal
  rukS = 24
  rukL = 6
  do ru_eq
  if ruz == 1 {
    ruwr = 1
    break
  }
}
if rusig == 1 && ruwr == 1 {
  do ru_wset
}
done
vibe ru_wset
rwa = 0
le = rsAE
ruq = rqa
loop {
  do ru_next
  if ruaL == 0 {
    break
  }
  rwa++
}
rwb = 0
le = rsBE
ruq = rqb
loop {
  do ru_next
  if ruaL == 0 {
    break
  }
  rwb++
}
if rwa != rwb {
  rusig = 0
}
rub = rqb
while rusig == 1 {
  le = rsBE
  ruq = rub
  do ru_next
  rub = ruq
  if ruaL == 0 {
    break
  }
  rtb = ruaS
  rtbl = ruaL
  rufd = 0
  rua2 = rqa
  loop {
    le = rsAE
    ruq = rua2
    do ru_next
    rua2 = ruq
    if ruaL == 0 {
      break
    }
    rpS = ruaS
    rpL = ruaL
    rqS = rtb
    rqL = rtbl
    do ru_cmp
    if ruz == 1 {
      rufd = 1
      break
    }
  }
  if rufd == 0 {
    rusig = 0
  }
}
done
vibe ru_query
rqn = 0
rqat = 0
rqk = 3
loop {
  arg ruqx rqk rqgot
  if rqgot == 0 {
    break
  }
  if rqn >= 16 {
    break
  }
  if rqat + rqgot >= 65536 {
    break
  }
  rqwS[rqn] = rqat
  rqwL[rqn] = rqgot
  copy ruqt rqat ruqx 0 rqgot
  rqn++
  rqk++
}
if rqn == 0 {
  slide ru_queryusage
}
ruso = 0
rqm = 0
rqi = 0
while rqi < ruitn {
  rqa0 = itS[rqi]
  rqb0 = itE[rqi]
  rqall = 1
  rqw = 0
  while rqw < rqn {
    do ru_qhas
    if rqhit == 0 {
      rqall = 0
      break
    }
    rqw++
  }
  if rqall == 1 {
    lineno = itLn[rqi]
    resultAt = 0
    do print_location
    rqt = resultAt - 1
    copy ruo ruso listing 0 rqt
    push ruo ruso 10
    rqe = rqb0
    while rqe > rqa0 {
      rqc = src[rqe - 1]
      if rqc != 10 && rqc != 32 {
        break
      }
      rqe--
    }
    rqt = rqe - rqa0
    copy ruo ruso src rqa0 rqt
    push ruo ruso 10
    push ruo ruso 10
    rqm++
  }
  rqi++
}
if rqm == 0 {
  ink ruo ruso no table, shared line or rule mentions all of those words\n
}
spill ruo ruso
dip 0
vibe ru_qhas
rqhit = 0
rqs = rqwS[rqw]
rql = rqwL[rqw]
rqsp = 0
rqj = 0
while rqj < rql {
  if ruqt[rqs + rqj] == 32 {
    rqsp = 1
  }
  rqj++
}
rqx = rqa0
while rqx + rql <= rqb0 {
  rqok = 1
  rqj = 0
  while rqj < rql {
    if src[rqx + rqj] != ruqt[rqs + rqj] {
      rqok = 0
      break
    }
    rqj++
  }
  if rqok == 1 && rqsp == 0 {
    if rqx > rqa0 {
      ruc = src[rqx - 1]
      do ru_isname
      if runm == 1 && ruc != 46 {
        rqok = 0
      }
    }
    if rqx + rql < rqb0 {
      ruc = src[rqx + rql]
      do ru_isname
      if runm == 1 && ruc != 46 {
        rqok = 0
      }
    }
  }
  if rqok == 1 {
    rqhit = 1
    break
  }
  rqx++
}
done
vibe ru_insteadshape
do m_line
ink msg ma an instead line is: instead [name] start, tick or end [table[: condition]] [writes names], then the new body
slide m_end
vibe ru_noreplace
do m_line
ink msg ma no rule is named\s
rux = inNS[ruk]
ruy = inNL[ruk]
copy msg ma src rux ruy
slide m_end
vibe ru_insteadevent
do m_line
ink msg ma instead keeps the start, tick or end of the rule it replaces
slide m_end
vibe ru_nomatch
do m_line
ink msg ma instead matches no rule: repeat the head of the rule it replaces (all after its name; writes in any order) or name it. Rules with the same time and table:
le = inE[ruk]
ruq = inHS[ruk]
do ru_next
do ru_strip
rc1S = ruaS
rc1L = ruaL
do ru_next
do ru_strip
rc2S = ruaS
rc2L = ruaL
rcc = 0
rusk = 0
while rusk < rrn {
  if rcc >= 12 {
    break
  }
  le = rrHE[rusk]
  ruq = rrHS[rusk]
  do ru_next
  do ru_strip
  rpS = ruaS
  rpL = ruaL
  rqS = rc1S
  rqL = rc1L
  do ru_cmp
  if ruz == 1 {
    do ru_next
    do ru_strip
    rpS = ruaS
    rpL = ruaL
    rqS = rc2S
    rqL = rc2L
    do ru_cmp
    if ruz == 1 {
      push msg ma 10
      rux = rrH[rusk]
      ruy = rrHE[rusk] - rux
      if ruy > 300 {
        ruy = 300
      }
      copy msg ma src rux ruy
      rcc++
    }
  }
  rusk++
}
if rcc == 0 {
  ink msg ma \nnone
}
slide m_end
vibe ru_queryusage
set ma 0
ink msg ma usage: yap program.yap --rules word [word ...]; a word with spaces matches that exact text
slide m_end
vibe ru_extent
ruxe = le
while ruxe < size {
  if src[ruxe] == 10 {
    break
  }
  ruxe++
}
loop {
  rux3 = ruxe + 1
  if rux3 >= size {
    ruxe = size
    break
  }
  ruc = src[rux3]
  if ruc >= 'a' && ruc <= 'z' {
    break
  }
  if ruc >= 'A' && ruc <= 'Z' {
    break
  }
  ruxe = rux3
  while ruxe < size {
    if src[ruxe] == 10 {
      break
    }
    ruxe++
  }
}
done
vibe ru_colused
ruused = 0
rux4 = ls
rul = rcL[ruk]
rus5 = rcS[ruk]
while rux4 + rul <= ruxe {
  rumt = 1
  ruj5 = 0
  while ruj5 < rul {
    if src[rux4 + ruj5] != src[rus5 + ruj5] {
      rumt = 0
      break
    }
    ruj5++
  }
  if rumt == 1 {
    if rux4 > ls {
      ruc = src[rux4 - 1]
      do ru_isname
      if runm == 1 {
        rumt = 0
      }
    }
    if rux4 + rul < ruxe {
      ruc = src[rux4 + rul]
      do ru_isname
      if runm == 1 {
        rumt = 0
      }
    }
  }
  if rumt == 1 {
    ruused = 1
    break
  }
  rux4++
}
done
vibe ru_inlist
ruz = 0
rubq = 0
while rubq < rusn {
  rul2 = 0
  while rubq + rul2 < rusn {
    if rusw[rubq + rul2] == 32 {
      break
    }
    rul2++
  }
  if rul2 == ruaL {
    ruz = 1
    rux2 = 0
    while rux2 < rul2 {
      if src[ruaS + rux2] != rusw[rubq + rux2] {
        ruz = 0
        break
      }
      rux2++
    }
    if ruz == 1 {
      done
    }
  }
  rubq = rubq + rul2 + 1
}
done
vibe ru_bodyscan
ruq2 = p
rubt = le
while ruq2 < size {
  ruc = src[ruq2]
  if ruc != 32 && ruc != 9 && ruc != 10 {
    break
  }
  ruq3 = ruq2
  while ruq3 < size {
    if src[ruq3] == 10 {
      break
    }
    ruq3++
  }
  le = ruq3
  ruq = ruq2
  do ru_next
  if ruaL > 0 {
    do ru_inlist
    if ruz == 1 {
      rupar = 0
    }
  }
  rux = ruq2
  ruy = rtL[rut]
  while rux + ruy < ruq3 {
    rpS = rux
    rpL = ruy
    rqS = rtS[rut]
    rqL = ruy
    do ru_cmp
    if ruz == 1 && src[rux + ruy] == 46 {
      rupar = 0
    }
    rux++
  }
  ruq2 = ruq3 + 1
}
le = rubt
done
vibe ru_badcores
do m_line
ink msg ma cores takes a number from 1 to 255
slide m_end
vibe ru_noname
do m_line
ink msg ma a rule line is: rule name start, tick or end, then an optional table and condition, then writes and the names it changes
slide m_end
vibe ru_noevent
do m_line
ink msg ma a rule runs at start, tick or end
slide m_end
vibe ru_badtable
do m_line
ink msg ma a table line is: table name rows column column ...
slide m_end
vibe ru_badshared
do m_line
ink msg ma a shared line is: shared group value value ...
slide m_end
vibe ru_toomany
do m_line
ink msg ma too many tables, columns, shared values or rules
slide m_end
vibe ru_longhead
do m_line
ink msg ma a rule line has at most 64 words
slide m_end
vibe ru_nocolon
do m_line
ink msg ma put a : after the table name, then the condition
slide m_end
vibe ru_nocond
do m_line
ink msg ma a : must be followed by a condition
slide m_end
vibe ru_notable
do m_line
ink msg ma no table line declares\s
copy msg ma src ruaS ruaL
slide m_end
vibe ru_badwrite
do m_line
copy msg ma src ruaS ruaL
ink msg ma \sis not a column of this rule's table; shared values are written group.name
slide m_end
vibe ru_noshared
do m_line
copy msg ma src ruaS ruaL
ink msg ma \sis not a shared value or a table column
slide m_end
vibe ru_under
do m_line
ink msg ma names in rules have no _; a shared value is written group.name
slide m_end
vibe ru_readonly
do m_line
ink msg ma id and now are read-only in rules
slide m_end
vibe ru_unlisted
do m_line
ink msg ma the rule changes\s
copy msg ma src ruaS ruaL
ink msg ma , so its writes must list it
slide m_end
vibe ru_toobig
set ma 0
ink msg ma the program is too big once its rules are written out
slide m_end
-- sugar: expressions, blocks and names declared on first use, lowered to plain words before pass 1
tape sug 16777216
tape sgdt 65536
tape sgkw 64
tape sgtail 8192
row sgS 2048
row sgL 2048
row sgK 2048
row sgV 2048
row sgvK 64
row sgvA 64
row sgvB 64
row sgoK 64
row sgoA 64
row sgoB 64
row sgbK 64
row sgbA 64
row sgbB 64
row sgbC 64
row sgbE 64
row sgbN 64
row sgdS 65536
row sgdL 65536
row sgaS 1024
row sgaL 1024
row sgaK 1024
row sgfS 256
stash sgso
stash sgn
stash sgq
stash sgx
stash sgv
stash sgw
stash sgc
stash sga
stash sgb
stash sgpa
stash sgpb
stash sgdn
stash sgan
stash sgchg
stash sgtn
stash sgtmax
stash sgprint
stash sglab
stash sgbn
stash sgpend
stash sgline
stash sgrp
stash sgre
stash sgi
stash sglj
stash sgli
stash sgz
stash sgd
stash sgu
stash sgid
stash sgkwn
stash sgfi
stash sgfj
stash sgfu
stash sgfc
stash sgfd
stash sgnS
stash sgnL
stash sgnK
stash sgnt
stash sgo1
stash sgo2
stash sgo3
stash sgo4
stash sgpK
stash sgpA
stash sgpB
stash sgF
stash sgtk
stash sgop
stash sgaop
stash sgek
stash sgexp
stash sgvn
stash sgon
stash sgec
stash sgew
stash sgpo
stash sgpr
stash sgp0
stash sgrop
stash sgrK
stash sgrA
stash sgrB
stash sgeK
stash sgeA
stash sgeB
stash sgxK
stash sgxA
stash sgxB
stash sgyK
stash sgyA
stash sgyB
stash sgLK
stash sgLA
stash sgLB
stash sgIK
stash sgIA
stash sgIB
stash sgdst
stash sgfv
stash sgld0
stash sgld1
stash sgwd
stash sgmi
stash sgm
stash sgmd
stash sgca
stash sgcb
stash sgcT
stash sgcN
stash sgcg
stash sgcs
stash sgce
stash sgck
stash sgcd
stash sgmode
stash sgtgt
stash sgneg
stash sgrel
stash sgra
stash sgrb
stash sgcx
stash sgcy
stash sgpi
stash sgpj
stash sgpd
stash sgfirst
stash sgss
stash sgse
stash sgtt
stash sgshow
stash sgz2
stash sgargf
stash sgargn
stash sgak
stash sgmk
stash sgtl
stash sgcfa
stash sgcfb
stash sgbi
vibe sugar
set sgkwn 0
ink sgkw sgkwn if else while for loop break continue print in
set sgdn 0
set sgan 0
set sgchg 0
set sgtmax 0
set sgprint 0
set sgargf 0
set sgargn 0
set sglab 0
set sgbn 0
set sgpend 0
set sgli 0
vibe sgu_fs
if sgli >= fileCount sgu_fsdone
grab t fileStart sgli
drop sgfS sgli t
add sgli 1
slide sgu_fs
vibe sgu_fsdone
set p 0
set lineno 0
vibe sga_next
if p >= size sga_end
do readline
if ls = le sga_next
do headword
if hk = 101 sga_decl
if hk > 2 sga_next
vibe sga_decl
do split
if ntok < 2 sga_next
if sgdn >= 65536 sga_next
grab t tokS 1
drop sgdS sgdn t
grab t tokL 1
drop sgdL sgdn t
add sgdn 1
slide sga_next
vibe sga_end
set sgso 0
set p 0
set lineno 0
vibe sgb_next
if p >= size sgb_end
set sgrp p
do readline
set sgline 0
set sgre p
sub sgre 1
if sgre <= size sgb_reok
set sgre size
vibe sgb_reok
if ls = le sgb_rawcopy
do headword
if hk = 0xFFFFFFFF sgb_lex
if hk = 24 sgb_iflex
if hk = 3 sgb_classic
do sg_kwassign
if sgz = 1 sgb_lex
slide sgb_classic
vibe sgb_iflex
set t ls
vibe sgb_ifscan
if t >= le sgb_classic
grab c src t
if c = 123 sgb_lex
add t 1
slide sgb_ifscan
vibe sgb_classic
do split
do sg_ready
if sgz = 1 sgb_ready
do sg_outs
slide sgb_raw
vibe sgb_ready
do sg_lex
set sgchg 1
do sg_line
slide sgb_eol
vibe sgb_lex
do sg_lex
do sg_issugar
if sgz = 0 sgb_raw
set sgchg 1
do sg_line
slide sgb_eol
vibe sgb_raw
if sgpend = 0 sgb_rawgo
do sg_close_pending
vibe sgb_rawgo
if sgline = 0 sgb_rawcopy
push sug sgso 30
vibe sgb_rawcopy
do sg_remap
set t sgre
sub t sgrp
copy sug sgso src sgrp t
vibe sgb_eol
if sgre >= size sgb_next
grab c src sgre
push sug sgso c
slide sgb_next
vibe sgb_end
if sgpend = 0 sgb_e1
set sgline 1
set sgu 0
if sgso = 0 sgb_e0
set t sgso
sub t 1
grab c sug t
if c != 10 sgb_e0
set sgso t
set sgu 1
vibe sgb_e0
do sg_close_pending
if sgu = 0 sgb_e1
push sug sgso 10
vibe sgb_e1
if sgbn = 0 sgb_e2
set t sgbn
sub t 1
grab lineno sgbN t
do m_line
ink msg ma this { is never closed: add a } line after its block
slide m_end
vibe sgb_e2
if sgchg = 1 sgb_apply
if sgargf = 1 sgb_apply
if sgan = 0 sgb_done
vibe sgb_apply
set sgd 0
set sgli 0
vibe sgap_auto
if sgli >= sgan sgap_tmp
do sgap_sep
grab sgnS sgaS sgli
grab sgnL sgaL sgli
grab sgnK sgaK sgli
if sgnK = 2 sgap_tape
ink sgdt sgd stash\s
copy sgdt sgd src sgnS sgnL
slide sgap_anext
vibe sgap_tape
ink sgdt sgd tape\s
copy sgdt sgd src sgnS sgnL
ink sgdt sgd \s16777216
vibe sgap_anext
add sgli 1
slide sgap_auto
vibe sgap_tmp
set sgli 0
vibe sgap_t
if sgli >= sgtmax sgap_pr
do sgap_sep
ink sgdt sgd stash _t
num sgdt sgd sgli
add sgli 1
slide sgap_t
vibe sgap_pr
if sgprint = 0 sgap_arg
do sgap_sep
ink sgdt sgd stash _p
vibe sgap_arg
if sgargf = 0 sgap_put
do sgap_sep
ink sgdt sgd tape _a 4096
do sgap_sep
ink sgdt sgd stash _g
if sgargn = 0 sgap_put
do sgap_sep
ink sgdt sgd stash _i
do sgap_sep
ink sgdt sgd stash _c
vibe sgap_put
if sgd = 0 sgap_nod
push sgdt sgd 30
vibe sgap_nod
set t sgd
add t sgso
add t 32
if t >= 16777216 sg_toobig
set t 0
copy src t sgdt 0 sgd
copy src t sug 0 sgso
if sgprint = 0 sgap_noo
if t = 0 sgap_onl
set u t
sub u 1
grab c src u
if c = 10 sgap_onl
push src t 10
vibe sgap_onl
ink src t tape _o 16777216\n
vibe sgap_noo
set size t
set sglj 1
vibe sgap_fs
if sglj >= fileCount sgb_done
grab u sgfS sglj
add u sgd
drop fileStart sglj u
add sglj 1
slide sgap_fs
vibe sgb_done
if sgshow = 1 sg_show
done
vibe sg_show
set sgso 0
set sgli 0
vibe sgsh_l
if sgli >= size sgsh_end
grab c src sgli
add sgli 1
if c = 30 sgsh_sep
push sug sgso c
slide sgsh_l
vibe sgsh_sep
ink sug sgso \s;\s
slide sgsh_l
vibe sgsh_end
spill sug sgso
dip 0
vibe sgap_sep
if sgd = 0 sgap_sepd
push sgdt sgd 30
vibe sgap_sepd
done
vibe sg_toobig
set ma 0
ink msg ma the program is too big once its blocks and expressions are written out
slide m_end
-- a Yap word used as a name on the left of =, +=, ... or name[
vibe sg_kwassign
set sgz 0
set t hs
add t hl
vibe sgka_sp
if t >= le sgka_done
grab c src t
if c != 32 sgka_c
add t 1
slide sgka_sp
vibe sgka_c
if c = 91 sgka_yes
set u t
add u 1
set sgx 0
if u >= le sgka_c2
grab sgx src u
vibe sgka_c2
if c != 61 sgka_op
if sgx = 61 sgka_done
slide sgka_yes
vibe sgka_op
if sgx != 61 sgka_done
if c = 43 sgka_yes
if c = 45 sgka_yes
if c = 42 sgka_yes
if c = 47 sgka_yes
if c = 37 sgka_yes
if c = 38 sgka_yes
if c = 124 sgka_yes
if c = 94 sgka_yes
slide sgka_done
vibe sgka_yes
set sgz 1
vibe sgka_done
done
vibe sg_remap
set sglj 1
vibe sgrm_l
if sglj >= fileCount sgrm_d
grab t fileStart sglj
if t < sgrp sgrm_n
if t >= sgre sgrm_n
sub t sgrp
add t sgso
drop sgfS sglj t
vibe sgrm_n
add sglj 1
slide sgrm_l
vibe sgrm_d
done
-- the words that write a name: those names are declared on first use
vibe sg_outs
set sgo1 0
set sgo2 0
set sgo3 0
set sgo4 0
if hk < 7 sgo_go
if hk <= 19 sgo_s1
if hk = 20 sgo_grab
if hk = 21 sgo_t1
if hk = 22 sgo_ts
if hk = 23 sgo_ts
if hk = 25 sgo_ts
if hk = 26 sgo_ts
if hk = 27 sgo_t1
if hk = 28 sgo_peep
if hk = 32 sgo_s1
if hk = 35 sgo_peep
if hk = 36 sgo_slurp
if hk = 37 sgo_dump
if hk = 38 sgo_copy
if hk = 40 sgo_t1
if hk = 42 sgo_t1
if hk = 43 sgo_feel
if hk < 50 sgo_go
if hk <= 53 sgo_s1
if hk = 56 sgo_s1
if hk = 57 sgo_s1
if hk = 100 sgo_t1
if hk = 105 sgo_s1
slide sgo_go
vibe sgo_s1
set sgo1 1
slide sgo_go
vibe sgo_grab
set sgo1 1
set sgo2 3
slide sgo_go
vibe sgo_t1
set sgo1 3
slide sgo_go
vibe sgo_ts
set sgo1 3
set sgo2 1
slide sgo_go
vibe sgo_peep
set sgo1 3
set sgo3 1
slide sgo_go
vibe sgo_slurp
set sgo1 3
set sgo2 3
set sgo3 1
slide sgo_go
vibe sgo_dump
set sgo1 3
set sgo3 3
set sgo4 1
slide sgo_go
vibe sgo_copy
set sgo1 3
set sgo2 1
set sgo3 3
slide sgo_go
vibe sgo_feel
set sgo1 1
set sgo2 1
set sgo3 1
vibe sgo_go
if sgo1 = 0 sgo_2
if ntok < 2 sgo_2
grab sgnS tokS 1
grab sgnL tokL 1
set sgnK sgo1
sub sgnK 1
do sg_note_slice
vibe sgo_2
if sgo2 = 0 sgo_3
if ntok < 3 sgo_3
grab sgnS tokS 2
grab sgnL tokL 2
set sgnK sgo2
sub sgnK 1
do sg_note_slice
vibe sgo_3
if sgo3 = 0 sgo_4
if ntok < 4 sgo_4
grab sgnS tokS 3
grab sgnL tokL 3
set sgnK sgo3
sub sgnK 1
do sg_note_slice
vibe sgo_4
if sgo4 = 0 sgo_end
if ntok < 5 sgo_end
grab sgnS tokS 4
grab sgnL tokL 4
set sgnK sgo4
sub sgnK 1
do sg_note_slice
vibe sgo_end
done
-- remember a name that is written but never declared
vibe sg_note
grab sgnS sgS sgnt
grab sgnL sgL sgnt
vibe sg_note_slice
if sgnL = 0 sgnt_done
grab t src sgnS
if t = 95 sgnt_name
if t < 65 sgnt_done
if t <= 90 sgnt_name
if t < 97 sgnt_done
if t > 122 sgnt_done
vibe sgnt_name
set sgli 0
vibe sgnt_dl
if sgli >= sgdn sgnt_al
grab t sgdL sgli
if t != sgnL sgnt_dn
grab sgss sgdS sgli
do sg_same
if sgz = 1 sgnt_done
vibe sgnt_dn
add sgli 1
slide sgnt_dl
vibe sgnt_al
set sgli 0
vibe sgnt_aloop
if sgli >= sgan sgnt_add
grab t sgaL sgli
if t != sgnL sgnt_an
grab sgss sgaS sgli
do sg_same
if sgz = 1 sgnt_done
vibe sgnt_an
add sgli 1
slide sgnt_aloop
vibe sgnt_add
if sgan >= 1024 sgnt_done
drop sgaS sgan sgnS
drop sgaL sgan sgnL
drop sgaK sgan sgnK
add sgan 1
vibe sgnt_done
done
vibe sg_same
set sgz 0
set sgtt 0
vibe sgsm_l
if sgtt >= sgnL sgsm_y
set t sgss
add t sgtt
grab t src t
set u sgnS
add u sgtt
grab u src u
if t != u sgsm_n
add sgtt 1
slide sgsm_l
vibe sgsm_y
set sgz 1
vibe sgsm_n
done
-- is this line written with the new forms?
vibe sg_issugar
set sgz 0
if sgn = 0 sgis_done
grab sgc sgK 0
grab sgw sgV 0
if sgc != 5 sgis_name
if sgw = 71 sgis_yes
slide sgis_done
vibe sgis_name
if sgc != 1 sgis_done
if hk = 24 sgis_yes
set sgnt 0
do sg_find
if sgid = 0xFFFFFFFF sgis_two
if sgid != 8 sgis_yes
vibe sgis_two
if sgn < 2 sgis_done
grab sgc sgK 1
if sgc != 5 sgis_done
grab sgw sgV 1
if sgw = 22 sgis_yes
if sgw < 50 sgis_done
if sgw > 62 sgis_done
vibe sgis_yes
set sgz 1
vibe sgis_done
done
-- which of: if else while for loop break continue print in (0..8)
vibe sg_find
set sgid 0xFFFFFFFF
grab sgnS sgS sgnt
grab sgnL sgL sgnt
set sgfi 0
set sgfj 0
vibe sgf_word
if sgfi >= sgkwn sgf_done
set sgfu sgfi
vibe sgf_scan
if sgfu >= sgkwn sgf_have
grab sgfc sgkw sgfu
if sgfc = 32 sgf_have
add sgfu 1
slide sgf_scan
vibe sgf_have
set sgfd sgfu
sub sgfd sgfi
if sgfd != sgnL sgf_skip
set sgfd 0
vibe sgf_cmp
if sgfd >= sgnL sgf_match
set sgfc sgfi
add sgfc sgfd
grab sgfc sgkw sgfc
set t sgnS
add t sgfd
grab t src t
if sgfc != t sgf_skip
add sgfd 1
slide sgf_cmp
vibe sgf_match
set sgid sgfj
done
vibe sgf_skip
set sgfi sgfu
add sgfi 1
add sgfj 1
slide sgf_word
vibe sgf_done
done
-- tokens: 1 name, 2 number or char (value in sgV), 4 string, 5 operator (code in sgV), 6 other
vibe sg_lex
set sgn 0
set sgq ls
vibe sl_loop
if sgq >= le sl_end
if sgn >= 2040 sl_long
grab c src sgq
if c = 32 sl_skip
if c = 9 sl_skip
if c = 13 sl_skip
drop sgS sgn sgq
if c = 95 sl_name
if c < 48 sl_op
if c <= 57 sl_num
if c < 65 sl_op
if c <= 90 sl_name
if c < 97 sl_op
if c <= 122 sl_name
slide sl_op
vibe sl_skip
add sgq 1
slide sl_loop
vibe sl_name
set sgx sgq
vibe sl_nm
add sgx 1
if sgx >= le sl_nmend
grab c src sgx
if c = 95 sl_nm
if c < 48 sl_nmend
if c <= 57 sl_nm
if c < 65 sl_nmend
if c <= 90 sl_nm
if c < 97 sl_nmend
if c <= 122 sl_nm
vibe sl_nmend
set t sgx
sub t sgq
drop sgL sgn t
drop sgK sgn 1
drop sgV sgn 0
set sgq sgx
add sgn 1
slide sl_loop
vibe sl_num
set sgv 0
set sgx sgq
if c != 48 sl_dec
set t sgq
add t 1
if t >= le sl_dec
grab u src t
if u = 120 sl_hex
if u = 88 sl_hex
vibe sl_dec
if sgx >= le sl_numend
grab c src sgx
if c < 48 sl_numend
if c > 57 sl_numend
mul sgv 10
sub c 48
add sgv c
add sgx 1
slide sl_dec
vibe sl_hex
add sgx 2
vibe sl_hx
if sgx >= le sl_numend
grab c src sgx
if c < 48 sl_hxa
if c > 57 sl_hxa
sub c 48
slide sl_hxadd
vibe sl_hxa
if c < 97 sl_hxu
if c > 102 sl_numend
sub c 87
slide sl_hxadd
vibe sl_hxu
if c < 65 sl_numend
if c > 70 sl_numend
sub c 55
vibe sl_hxadd
shl sgv 4
add sgv c
add sgx 1
slide sl_hx
vibe sl_numend
set t sgx
sub t sgq
drop sgL sgn t
drop sgK sgn 2
drop sgV sgn sgv
set sgq sgx
add sgn 1
slide sl_loop
vibe sl_char
set sgx sgq
add sgx 1
if sgx >= le sl_badchar
grab sgv src sgx
add sgx 1
if sgv != 92 sl_chq
if sgx >= le sl_badchar
grab c src sgx
add sgx 1
set sgv c
if c = 110 sl_c10
if c = 116 sl_c9
if c = 48 sl_c0
if c = 115 sl_c32
if c = 114 sl_c13
if c = 101 sl_c27
slide sl_chq
vibe sl_c10
set sgv 10
slide sl_chq
vibe sl_c9
set sgv 9
slide sl_chq
vibe sl_c0
set sgv 0
slide sl_chq
vibe sl_c32
set sgv 32
slide sl_chq
vibe sl_c13
set sgv 13
slide sl_chq
vibe sl_c27
set sgv 27
vibe sl_chq
if sgx >= le sl_numend
grab c src sgx
if c != 39 sl_numend
add sgx 1
slide sl_numend
vibe sl_str
set sgx sgq
add sgx 1
vibe sl_st
if sgx >= le sl_badstr
grab c src sgx
add sgx 1
if c = 34 sl_stend
if c != 92 sl_st
add sgx 1
slide sl_st
vibe sl_stend
set t sgx
sub t sgq
drop sgL sgn t
drop sgK sgn 4
drop sgV sgn 0
set sgq sgx
add sgn 1
slide sl_loop
vibe sl_op
if c = 39 sl_char
if c = 34 sl_str
set sgx sgq
add sgx 1
set u 0
if sgx >= le sl_op1
grab u src sgx
vibe sl_op1
set sgw 0
set t sgx
add t 1
if t >= le sl_op2
grab sgw src t
vibe sl_op2
set sgv 0
set t 1
if c = 43 sl_plus
if c = 45 sl_minus
if c = 42 sl_star
if c = 47 sl_slash
if c = 37 sl_pct
if c = 38 sl_amp
if c = 124 sl_bar
if c = 94 sl_hat
if c = 126 sl_tilde
if c = 33 sl_bang
if c = 60 sl_lt
if c = 62 sl_gt
if c = 61 sl_eq
if c = 40 sl_c20
if c = 41 sl_c21
if c = 91 sl_c22
if c = 93 sl_c23
if c = 123 sl_c70
if c = 125 sl_c71
if c = 44 sl_c72
if c = 59 sl_c73
if c = 58 sl_c74
if c = 46 sl_dot
drop sgL sgn 1
drop sgK sgn 6
drop sgV sgn c
add sgq 1
add sgn 1
slide sl_loop
vibe sl_plus
set sgv 1
if u = 61 sl_e51
if u = 43 sl_e61
slide sl_opend
vibe sl_e51
set sgv 51
set t 2
slide sl_opend
vibe sl_e61
set sgv 61
set t 2
slide sl_opend
vibe sl_minus
set sgv 2
if u = 61 sl_e52
if u != 45 sl_opend
if sgw = 0 sl_mc
if sgw != 32 sl_e62
vibe sl_mc
if sgq = ls sl_end
set t sgq
sub t 1
grab t src t
if t = 32 sl_end
if t = 9 sl_end
set t 1
vibe sl_e62
set sgv 62
set t 2
slide sl_opend
vibe sl_e52
set sgv 52
set t 2
slide sl_opend
vibe sl_star
set sgv 3
if u != 61 sl_opend
set sgv 53
set t 2
slide sl_opend
vibe sl_slash
set sgv 4
if u = 47 sl_end
if u != 61 sl_opend
set sgv 54
set t 2
slide sl_opend
vibe sl_pct
set sgv 5
if u != 61 sl_opend
set sgv 55
set t 2
slide sl_opend
vibe sl_amp
set sgv 6
if u = 38 sl_e40
if u != 61 sl_opend
set sgv 56
set t 2
slide sl_opend
vibe sl_e40
set sgv 40
set t 2
slide sl_opend
vibe sl_bar
set sgv 7
if u = 124 sl_e41
if u != 61 sl_opend
set sgv 57
set t 2
slide sl_opend
vibe sl_e41
set sgv 41
set t 2
slide sl_opend
vibe sl_hat
set sgv 8
if u != 61 sl_opend
set sgv 58
set t 2
slide sl_opend
vibe sl_tilde
set sgv 12
slide sl_opend
vibe sl_bang
set sgv 42
if u != 61 sl_opend
set sgv 31
set t 2
slide sl_opend
vibe sl_lt
set sgv 32
if u = 61 sl_e33
if u != 60 sl_opend
set sgv 9
set t 2
if sgw != 61 sl_opend
set sgv 59
set t 3
slide sl_opend
vibe sl_e33
set sgv 33
set t 2
slide sl_opend
vibe sl_gt
set sgv 34
if u = 61 sl_e35
if u != 62 sl_opend
set sgv 10
set t 2
if sgw != 61 sl_opend
set sgv 60
set t 3
slide sl_opend
vibe sl_e35
set sgv 35
set t 2
slide sl_opend
vibe sl_eq
set sgv 50
if u != 61 sl_opend
set sgv 30
set t 2
slide sl_opend
vibe sl_c20
set sgv 20
slide sl_opend
vibe sl_c21
set sgv 21
slide sl_opend
vibe sl_c22
set sgv 22
slide sl_opend
vibe sl_c23
set sgv 23
slide sl_opend
vibe sl_c70
set sgv 70
slide sl_opend
vibe sl_c71
set sgv 71
slide sl_opend
vibe sl_c72
set sgv 72
slide sl_opend
vibe sl_c73
set sgv 73
slide sl_opend
vibe sl_c74
set sgv 74
slide sl_opend
vibe sl_dot
set sgv 0
if u != 46 sl_opend
set sgv 75
set t 2
vibe sl_opend
if sgv = 0 sl_other
drop sgL sgn t
drop sgK sgn 5
drop sgV sgn sgv
add sgq t
add sgn 1
slide sl_loop
vibe sl_other
drop sgL sgn 1
drop sgK sgn 6
drop sgV sgn c
add sgq 1
add sgn 1
slide sl_loop
vibe sl_end
done
vibe sl_long
do m_line
ink msg ma this line is too long; split it
slide m_end
vibe sl_badchar
do m_line
ink msg ma a ' needs a character after it, like 'a or '\n'
slide m_end
vibe sl_badstr
do m_line
ink msg ma this "text" has no closing "
slide m_end
-- split a line into statements at ; { and }
vibe sg_line
set sgpa 0
set sgi 0
vibe sgl_loop
if sgi >= sgn sgl_last
grab sgc sgK sgi
if sgc != 5 sgl_adv
grab sgw sgV sgi
if sgw = 73 sgl_semi
if sgw = 70 sgl_brace
if sgw = 71 sgl_close
vibe sgl_adv
add sgi 1
slide sgl_loop
vibe sgl_semi
if sgpa >= sgi sgl_semigo
grab t sgK sgpa
if t != 1 sgl_semigo
set sgnt sgpa
do sg_find
if sgid = 3 sgl_adv
vibe sgl_semigo
set sgpb sgi
do sg_piece
add sgi 1
set sgpa sgi
slide sgl_loop
vibe sgl_brace
set sgpb sgi
add sgpb 1
do sg_piece
add sgi 1
set sgpa sgi
slide sgl_loop
vibe sgl_close
set sgpb sgi
do sg_piece
set sgpa sgi
set sgpb sgi
add sgpb 1
do sg_piece
add sgi 1
set sgpa sgi
slide sgl_loop
vibe sgl_last
set sgpb sgn
do sg_piece
done
-- one statement: tokens sgpa..sgpb
vibe sg_piece
if sgpa >= sgpb sgp_done
set sgtn 0
grab sgc sgK sgpa
grab sgw sgV sgpa
if sgpend = 0 sgp_go
if sgc != 1 sgp_fin
set sgnt sgpa
do sg_find
if sgid = 1 sg_else
vibe sgp_fin
do sg_close_pending
grab sgc sgK sgpa
grab sgw sgV sgpa
vibe sgp_go
if sgc != 5 sgp_notclose
if sgw = 71 sg_close
vibe sgp_notclose
if sgc != 1 sgp_bad
set sgnt sgpa
do sg_find
if sgid = 0 sg_if
if sgid = 1 sgp_noelse
if sgid = 2 sg_while
if sgid = 3 sg_for
if sgid = 4 sg_loop
if sgid = 5 sg_break
if sgid = 6 sg_continue
if sgid = 7 sg_print
set t sgpa
add t 1
if t >= sgpb sgp_kw
grab u sgK t
if u != 5 sgp_kw
grab u sgV t
if u = 22 sg_assign
if u < 50 sgp_kw
if u <= 62 sg_assign
vibe sgp_kw
grab fs sgS sgpa
grab fl sgL sgpa
do find
if fi = 0xFFFFFFFF sgp_bad
slide sg_classic
vibe sgp_done
done
vibe sgp_noelse
do m_line
ink msg ma else needs the } that ends an if block right before it
slide m_end
vibe sgp_bad
do m_line
ink msg ma cannot read this. a statement is a word (./yap words), name = value, name[i] = value, if/while/for/loop ... {, } or print
slide m_end
-- a plain word statement inside a line with blocks
vibe sg_classic
grab sgss sgS sgpa
set t sgpb
sub t 1
grab sgse sgS t
grab u sgL t
add sgse u
set ls sgss
set le sgse
do headword
if hk = 0xFFFFFFFF sgcl_raw
do split
do sg_ready
if sgz = 1 sgcl_ready
vibe sgcl_raw
do sg_begin
set t sgse
sub t sgss
copy sug sgso src sgss t
if hk = 0xFFFFFFFF sgcl_done
do sg_outs
vibe sgcl_done
done
vibe sgcl_ready
if sgz2 = 1 sgr_load
if sgz2 = 2 sgr_save
set sgargf 1
set sgargn 1
do sg_begin
ink sug sgso arg _a\s
set t 2
do sg_tokn
ink sug sgso \s_g
do sg_begin
ink sug sgso set\s
set t 1
do sg_tokn
ink sug sgso \s0
do sg_begin
ink sug sgso set _i 0
do sg_newlab
set sgcx sgx
do sg_newlab
set sgcy sgx
set sgx sgcx
do sg_vibe
do sg_begin
ink sug sgso if _i >= _g\s
set sgx sgcy
do sg_lab
do sg_begin
ink sug sgso grab _c _a _i
do sg_begin
ink sug sgso sub _c 48
do sg_begin
ink sug sgso if _c >= 10\s
do sg_lab
do sg_begin
ink sug sgso mul\s
set t 1
do sg_tokn
do sg_sp
set t 1
do sg_tokn
ink sug sgso \s10
do sg_begin
ink sug sgso add\s
set t 1
do sg_tokn
ink sug sgso \s_c
do sg_begin
ink sug sgso add _i 1
set sgx sgcx
do sg_slide
set sgx sgcy
do sg_vibe
grab sgnS tokS 1
grab sgnL tokL 1
set sgnK 0
do sg_note_slice
done
vibe sgr_load
set sgargf 1
do sg_begin
ink sug sgso arg _a\s
set t 2
do sg_tokn
ink sug sgso \s_g
do sg_begin
ink sug sgso slurp\s
set t 1
do sg_tokn
ink sug sgso \s_a\s
set t 3
do sg_tokn
do sg_newlab
set sgcx sgx
do sg_begin
ink sug sgso if\s
set t 3
do sg_tokn
ink sug sgso \s!= 4294967295\s
do sg_lab
do sg_begin
ink sug sgso dip 1
do sg_vibe
grab sgnS tokS 1
grab sgnL tokL 1
set sgnK 2
do sg_note_slice
grab sgnS tokS 3
grab sgnL tokL 3
set sgnK 0
do sg_note_slice
done
vibe sgr_save
set sgargf 1
do sg_begin
ink sug sgso arg _a\s
set t 3
do sg_tokn
ink sug sgso \s_g
do sg_begin
ink sug sgso dump\s
set t 1
do sg_tokn
do sg_sp
set t 2
do sg_tokn
ink sug sgso \s_a _g
do sg_newlab
do sg_begin
ink sug sgso if _g != 0\s
do sg_lab
do sg_begin
ink sug sgso dip 1
do sg_vibe
grab sgnS tokS 1
grab sgnL tokL 1
set sgnK 2
do sg_note_slice
done
-- token t of the last split, copied out
vibe sg_tokn
grab u tokS t
grab sgtl tokL t
copy sug sgso src u sgtl
done
-- ready parts: arg n 1 reads a number, slurp t 1 n reads the file named by argument 1, dump t n 2 writes to the file named by argument 2
vibe sg_ready
set sgz 0
set sgz2 0
if hk = 35 sgry_arg
if hk = 36 sgry_slurp
if hk = 37 sgry_dump
done
vibe sgry_arg
if ntok != 3 sgry_no
grab t tokS 2
grab c src t
if c < 48 sgry_no
if c > 57 sgry_no
set sgz 1
set sgz2 3
done
vibe sgry_slurp
if ntok != 4 sgry_no
grab t tokS 2
grab c src t
if c < 48 sgry_no
if c > 57 sgry_no
set sgz 1
set sgz2 1
done
vibe sgry_dump
if ntok != 4 sgry_no
grab t tokS 3
grab c src t
if c < 48 sgry_no
if c > 57 sgry_no
set sgz 1
set sgz2 2
done
vibe sgry_no
done
-- emitting
vibe sg_begin
if sgline = 0 sgbe_1
push sug sgso 30
vibe sgbe_1
add sgline 1
done
vibe sg_lab
push sug sgso 95
push sug sgso 76
num sug sgso sgx
done
vibe sg_vibe
do sg_begin
ink sug sgso vibe\s
do sg_lab
done
vibe sg_slide
do sg_begin
ink sug sgso slide\s
do sg_lab
done
vibe sg_newlab
set sgx sglab
add sglab 1
done
vibe sg_tokt
grab t sgS sgtk
grab u sgL sgtk
copy sug sgso src t u
done
vibe sg_val
if sgeK = 1 sgv_tmp
if sgeK = 2 sgv_num
copy sug sgso src sgeA sgeB
done
vibe sgv_tmp
push sug sgso 95
push sug sgso 116
num sug sgso sgeA
done
vibe sgv_num
num sug sgso sgeA
done
vibe sg_word
if sgwd = 1 sgwd_add
if sgwd = 2 sgwd_sub
if sgwd = 3 sgwd_mul
if sgwd = 4 sgwd_div
if sgwd = 5 sgwd_mod
if sgwd = 6 sgwd_and
if sgwd = 7 sgwd_or
if sgwd = 8 sgwd_xor
if sgwd = 9 sgwd_shl
ink sug sgso shr
done
vibe sgwd_add
ink sug sgso add
done
vibe sgwd_sub
ink sug sgso sub
done
vibe sgwd_mul
ink sug sgso mul
done
vibe sgwd_div
ink sug sgso div
done
vibe sgwd_mod
ink sug sgso mod
done
vibe sgwd_and
ink sug sgso and
done
vibe sgwd_or
ink sug sgso or
done
vibe sgwd_xor
ink sug sgso xor
done
vibe sgwd_shl
ink sug sgso shl
done
vibe sg_sp
push sug sgso 32
done
vibe sg_newtmp
set sgdst sgtn
add sgtn 1
if sgtn > 32 sg_deep
if sgtn <= sgtmax sgnt_ok
set sgtmax sgtn
vibe sgnt_ok
done
vibe sg_deep
do m_line
ink msg ma this expression is too deep; split it over two lines
slide m_end
-- blocks
vibe sg_push
if sgbn >= 64 sg_deepblock
drop sgbK sgbn sgpK
drop sgbA sgbn sgpA
drop sgbB sgbn sgpB
drop sgbC sgbn 0
drop sgbE sgbn 0
drop sgbN sgbn lineno
add sgbn 1
done
vibe sg_deepblock
do m_line
ink msg ma blocks nest more than 64 deep
slide m_end
vibe sg_needbrace
set t sgpb
sub t 1
grab u sgK t
if u != 5 sg_nobrace
grab u sgV t
if u != 70 sg_nobrace
done
vibe sg_nobrace
do m_line
ink msg ma this line must end with { and its block must end with a } line
slide m_end
vibe sg_if
set t sgpb
sub t 1
grab u sgK t
if u != 5 sg_classic
grab u sgV t
if u != 70 sg_classic
do sg_newlab
set sgpA sgx
do sg_newlab
set sgpB sgx
set sgpK 1
do sg_push
set sga sgpa
add sga 1
set sgb sgpb
sub sgb 1
set sgF sgpA
do sg_cond
done
vibe sg_else
set sgpend 0
set t sgbn
sub t 1
drop sgbE t 1
grab sgx sgbB t
do sg_slide
set t sgbn
sub t 1
grab sgx sgbA t
do sg_vibe
set sgnt sgpa
add sgnt 1
if sgnt >= sgpb sg_elsebad
grab u sgK sgnt
if u != 1 sge_plain
do sg_find
if sgid != 0 sg_elsebad
do sg_needbrace
do sg_newlab
set t sgbn
sub t 1
drop sgbA t sgx
set sgF sgx
set sga sgpa
add sga 2
set sgb sgpb
sub sgb 1
do sg_cond
done
vibe sge_plain
if u != 5 sg_elsebad
grab u sgV sgnt
if u != 70 sg_elsebad
add sgnt 1
if sgnt != sgpb sg_elsebad
set t sgbn
sub t 1
drop sgbC t 1
done
vibe sg_elsebad
do m_line
ink msg ma write } else { or } else if condition {
slide m_end
vibe sg_close
if sgbn = 0 sg_closebad
set t sgbn
sub t 1
grab u sgbK t
if u = 2 sgcl_loop
grab u sgbC t
if u = 1 sgcl_ifelse
set sgpend 1
done
vibe sgcl_ifelse
grab sgx sgbB t
do sg_vibe
sub sgbn 1
done
vibe sgcl_loop
grab sgx sgbA t
do sg_slide
set t sgbn
sub t 1
grab sgx sgbB t
do sg_vibe
sub sgbn 1
done
vibe sg_closebad
do m_line
ink msg ma this } has no open { before it
slide m_end
vibe sg_close_pending
set sgpend 0
set t sgbn
sub t 1
grab sgx sgbA t
do sg_vibe
set t sgbn
sub t 1
grab u sgbE t
if u = 0 sgcp_1
grab sgx sgbB t
do sg_vibe
vibe sgcp_1
sub sgbn 1
done
vibe sg_while
do sg_needbrace
do sg_newlab
set sgpA sgx
do sg_newlab
set sgpB sgx
set sgpK 2
do sg_push
set sgx sgpA
do sg_vibe
set sga sgpa
add sga 1
set sgb sgpb
sub sgb 1
set sgF sgpB
do sg_cond
done
vibe sg_loop
do sg_needbrace
do sg_newlab
set sgpA sgx
do sg_newlab
set sgpB sgx
set sgpK 2
do sg_push
set sgx sgpA
do sg_vibe
done
vibe sg_break
set t sgbn
vibe sgbr_l
if t = 0 sg_noloop
sub t 1
grab u sgbK t
if u != 2 sgbr_l
grab sgx sgbB t
do sg_slide
done
vibe sg_continue
set t sgbn
vibe sgco_l
if t = 0 sg_noloop
sub t 1
grab u sgbK t
if u != 2 sgco_l
grab sgx sgbA t
do sg_slide
done
vibe sg_noloop
do m_line
ink msg ma break and continue work inside a while, for or loop block
slide m_end
-- for i in a..b {   and   for init; condition; step {
vibe sg_for
do sg_needbrace
set sgpi sgpa
vibe sgfo_semi
if sgpi >= sgpb sgfo_in
grab u sgK sgpi
if u != 5 sgfo_sn
grab u sgV sgpi
if u = 73 sg_cfor
vibe sgfo_sn
add sgpi 1
slide sgfo_semi
vibe sgfo_in
set sgtgt sgpa
add sgtgt 1
set t sgtgt
add t 1
if t >= sgpb sg_forbad
grab u sgK sgtgt
if u != 1 sg_forbad
grab u sgK t
if u != 1 sg_forbad
set sgnt t
do sg_find
if sgid != 8 sg_forbad
set sgpi sgtgt
add sgpi 2
vibe sgfo_dots
if sgpi >= sgpb sg_forbad
grab u sgK sgpi
if u != 5 sgfo_dn
grab u sgV sgpi
if u = 75 sgfo_have
vibe sgfo_dn
add sgpi 1
slide sgfo_dots
vibe sgfo_have
set sgnt sgtgt
set sgnK 0
do sg_note
set sgtk sgtgt
set sga sgtgt
add sga 2
set sgb sgpi
do sg_setexpr
do sg_newlab
set sgpA sgx
do sg_newlab
set sgpB sgx
do sg_newlab
set sgcT sgx
do sg_slide
set sgx sgpA
do sg_vibe
do sg_begin
ink sug sgso add\s
do sg_tokt
ink sug sgso \s1
set sgx sgcT
do sg_vibe
set sgtn 0
set sga sgpi
add sga 1
set sgb sgpb
sub sgb 1
if sga >= sgb sg_forbad
do sg_expr
set sgyK sgrK
set sgyA sgrA
set sgyB sgrB
set sgxK 0
grab sgxA sgS sgtgt
grab sgxB sgL sgtgt
set sgrel 35
set sgx sgpB
do sg_emitif
set sgpK 2
do sg_push
done
vibe sg_forbad
do m_line
ink msg ma write for i in start..end { (end not included) or for i = 0; i < n; i++ {
slide m_end
vibe sg_cfor
set sgca sgpa
add sgca 1
set sgcb sgpb
sub sgcb 1
grab u sgK sgca
if u != 5 sgcf_go
grab u sgV sgca
if u != 20 sgcf_go
set sgmi sgca
do sg_match
set t sgcb
sub t 1
if sgm != t sgcf_go
add sgca 1
sub sgcb 1
vibe sgcf_go
set sgcs 0xFFFFFFFF
set sgce 0xFFFFFFFF
set sgpi sgca
vibe sgcf_scan
if sgpi >= sgcb sgcf_got
grab u sgK sgpi
if u != 5 sgcf_n
grab u sgV sgpi
if u != 73 sgcf_n
if sgcs != 0xFFFFFFFF sgcf_second
set sgcs sgpi
slide sgcf_n
vibe sgcf_second
set sgce sgpi
vibe sgcf_n
add sgpi 1
slide sgcf_scan
vibe sgcf_got
if sgce = 0xFFFFFFFF sg_forbad
set sgcfa sgpa
set sgcfb sgpb
set sgpa sgca
set sgpb sgcs
if sgpa >= sgpb sgcf_noinit
do sg_assign
vibe sgcf_noinit
do sg_newlab
set sgpA sgx
do sg_newlab
set sgpB sgx
do sg_newlab
set sgcT sgx
do sg_slide
set sgx sgpA
do sg_vibe
set sgpa sgce
add sgpa 1
set sgpb sgcb
if sgpa >= sgpb sgcf_nostep
set sgtn 0
do sg_assign
vibe sgcf_nostep
set sgx sgcT
do sg_vibe
set sgpa sgcfa
set sgpb sgcfb
set sga sgcs
add sga 1
set sgb sgce
if sga >= sgb sgcf_push
set sgtn 0
set sgF sgpB
do sg_cond
vibe sgcf_push
set sgpK 2
do sg_push
done
-- print a, "text", name[from:to]
vibe sg_print
set sgprint 1
do sg_begin
ink sug sgso set _p 0
set sgca sgpa
add sgca 1
set sgcb sgpb
if sgca >= sgcb sgpr_end
grab u sgK sgca
if u != 5 sgpr_go
grab u sgV sgca
if u != 20 sgpr_go
set sgmi sgca
do sg_match
set t sgcb
sub t 1
if sgm != t sgpr_go
add sgca 1
sub sgcb 1
vibe sgpr_go
set sgfirst 1
set sgpi sgca
vibe sgpr_item
set sgpj sgpi
set sgpd 0
vibe sgpr_scan
if sgpj >= sgcb sgpr_have
grab u sgK sgpj
if u != 5 sgpr_sn
grab u sgV sgpj
if u = 20 sgpr_in
if u = 22 sgpr_in
if u = 21 sgpr_out
if u = 23 sgpr_out
if u != 72 sgpr_sn
if sgpd = 0 sgpr_have
slide sgpr_sn
vibe sgpr_in
add sgpd 1
slide sgpr_sn
vibe sgpr_out
sub sgpd 1
vibe sgpr_sn
add sgpj 1
slide sgpr_scan
vibe sgpr_have
do sg_pitem
if sgpj >= sgcb sgpr_end
set sgpi sgpj
add sgpi 1
set sgfirst 0
slide sgpr_item
vibe sgpr_end
do sg_begin
ink sug sgso ink _o _p \\n
do sg_begin
ink sug sgso spill _o _p
done
vibe sg_pitem
set sgtn 0
if sgfirst = 1 sgpi_go
do sg_begin
ink sug sgso ink _o _p \\s
vibe sgpi_go
if sgpi >= sgpj sgpi_done
set t sgpi
add t 1
if t != sgpj sgpi_slice
grab u sgK sgpi
if u != 4 sgpi_expr
grab sgss sgS sgpi
grab sgse sgL sgpi
add sgse sgss
add sgss 1
sub sgse 1
if sgss >= sgse sgpi_done
do sg_begin
ink sug sgso ink _o _p\s
vibe sgpi_ch
if sgss >= sgse sgpi_done
grab c src sgss
add sgss 1
if c = 32 sgpi_sp
if c != 92 sgpi_put
if sgss >= sgse sgpi_put
grab c src sgss
add sgss 1
if c = 110 sgpi_nl
if c = 116 sgpi_tab
if c = 92 sgpi_bs
if c = 48 sgpi_z
if c = 101 sgpi_esc
slide sgpi_put
vibe sgpi_sp
push sug sgso 92
push sug sgso 115
slide sgpi_ch
vibe sgpi_nl
push sug sgso 92
push sug sgso 110
slide sgpi_ch
vibe sgpi_tab
push sug sgso 9
slide sgpi_ch
vibe sgpi_bs
push sug sgso 92
push sug sgso 92
slide sgpi_ch
vibe sgpi_z
push sug sgso 92
push sug sgso 48
slide sgpi_ch
vibe sgpi_esc
push sug sgso 92
push sug sgso 101
slide sgpi_ch
vibe sgpi_put
push sug sgso c
slide sgpi_ch
vibe sgpi_slice
grab u sgK sgpi
if u != 1 sgpi_expr
grab u sgK t
if u != 5 sgpi_expr
grab u sgV t
if u != 22 sgpi_expr
set sgmi t
do sg_match
set u sgpj
sub u 1
if sgm != u sgpi_expr
set sgpd t
add sgpd 1
vibe sgpi_colon
if sgpd >= sgm sgpi_expr
grab u sgK sgpd
if u != 5 sgpi_cn
grab u sgV sgpd
if u = 74 sgpi_col
vibe sgpi_cn
add sgpd 1
slide sgpi_colon
vibe sgpi_col
set sgbi t
set sgnt sgpi
set sgnK 2
do sg_note
set sga sgbi
add sga 1
set sgb sgpd
do sg_expr
set sgIK sgrK
set sgIA sgrA
set sgIB sgrB
set sga sgpd
add sga 1
set sgb sgm
do sg_expr
do sg_newtmp
do sg_begin
ink sug sgso sub _t
num sug sgso sgdst
do sg_sp
set sgeK sgrK
set sgeA sgrA
set sgeB sgrB
do sg_val
do sg_sp
set sgeK sgIK
set sgeA sgIA
set sgeB sgIB
do sg_val
do sg_begin
ink sug sgso copy _o _p\s
set sgtk sgpi
do sg_tokt
do sg_sp
do sg_val
ink sug sgso \s_t
num sug sgso sgdst
done
vibe sgpi_expr
set sga sgpi
set sgb sgpj
do sg_expr
do sg_begin
ink sug sgso num _o _p\s
set sgeK sgrK
set sgeA sgrA
set sgeB sgrB
do sg_val
vibe sgpi_done
done
-- matching ) or ] for the ( or [ at token sgmi
vibe sg_match
set sgm sgmi
set sgmd 0
vibe sgma_l
if sgm >= sgpb sgma_no
grab u sgK sgm
if u != 5 sgma_n
grab u sgV sgm
if u = 20 sgma_in
if u = 22 sgma_in
if u = 21 sgma_out
if u = 23 sgma_out
slide sgma_n
vibe sgma_in
add sgmd 1
slide sgma_n
vibe sgma_out
sub sgmd 1
if sgmd = 0 sgma_yes
vibe sgma_n
add sgm 1
slide sgma_l
vibe sgma_no
set sgm 0xFFFFFFFF
vibe sgma_yes
done
-- name = value, name op= value, name++, name[i] = value ...
vibe sg_assign
set sgtn 0
set sgtk sgpa
set t sgpa
add t 1
grab u sgV t
if u = 22 sgas_idx
set sgop u
set sgnt sgpa
set sgnK 0
do sg_note
set sga sgpa
add sga 2
set sgb sgpb
if sgop = 61 sgas_inc
if sgop = 62 sgas_dec
if sga >= sgb sg_noval
if sgop = 50 sgas_set
set sgaop sgop
do sg_expr
do sg_begin
set sgwd sgaop
sub sgwd 50
do sg_word
do sg_sp
do sg_tokt
do sg_sp
set sgeK sgrK
set sgeA sgrA
set sgeB sgrB
do sg_val
done
vibe sgas_set
do sg_setexpr
done
vibe sgas_inc
if sga < sgb sg_extra
do sg_begin
ink sug sgso add\s
do sg_tokt
ink sug sgso \s1
done
vibe sgas_dec
if sga < sgb sg_extra
do sg_begin
ink sug sgso sub\s
do sg_tokt
ink sug sgso \s1
done
vibe sgas_idx
set sgbi t
set sgmi t
do sg_match
if sgm = 0xFFFFFFFF sg_assignbad
set sgnt sgpa
set sgnK 2
do sg_note
set sga sgbi
add sga 1
set sgb sgm
if sga >= sgb sg_assignbad
do sg_expr
set sgIK sgrK
set sgIA sgrA
set sgIB sgrB
set t sgm
add t 1
if t >= sgpb sg_assignbad
grab u sgK t
if u != 5 sg_assignbad
grab sgop sgV t
if sgop < 50 sg_assignbad
if sgop > 62 sg_assignbad
set sga t
add sga 1
set sgb sgpb
if sgop = 50 sgai_set
do sg_newtmp
set sgcx sgdst
do sg_begin
ink sug sgso grab _t
num sug sgso sgcx
do sg_sp
do sg_tokt
do sg_sp
set sgeK sgIK
set sgeA sgIA
set sgeB sgIB
do sg_val
if sgop = 61 sgai_inc
if sgop = 62 sgai_dec
if sga >= sgb sg_noval
set sgaop sgop
do sg_expr
do sg_begin
set sgwd sgaop
sub sgwd 50
do sg_word
ink sug sgso \s_t
num sug sgso sgcx
do sg_sp
set sgeK sgrK
set sgeA sgrA
set sgeB sgrB
do sg_val
slide sgai_store
vibe sgai_inc
do sg_begin
ink sug sgso add _t
num sug sgso sgcx
ink sug sgso \s1
slide sgai_store
vibe sgai_dec
do sg_begin
ink sug sgso sub _t
num sug sgso sgcx
ink sug sgso \s1
vibe sgai_store
do sg_begin
ink sug sgso drop\s
do sg_tokt
do sg_sp
set sgeK sgIK
set sgeA sgIA
set sgeB sgIB
do sg_val
ink sug sgso \s_t
num sug sgso sgcx
done
vibe sgai_set
if sga >= sgb sg_noval
do sg_expr
do sg_begin
ink sug sgso drop\s
do sg_tokt
do sg_sp
set sgeK sgIK
set sgeA sgIA
set sgeB sgIB
do sg_val
do sg_sp
set sgeK sgrK
set sgeA sgrA
set sgeB sgrB
do sg_val
done
vibe sg_noval
do m_line
ink msg ma the = needs a value after it
slide m_end
vibe sg_extra
do m_line
ink msg ma ++ and -- end the statement
slide m_end
vibe sg_assignbad
do m_line
ink msg ma write name[index] = value
slide m_end
-- name sgtk = expression sga..sgb, written straight into the name when it can be
vibe sg_setexpr
do sg_expr
if sgrK != 1 sgse_plain
set sgtl sgso
sub sgtl sgld1
set u 0
copy sgtail u sug sgld1 sgtl
set sgso sgld0
do sg_tokt
copy sug sgso sgtail 0 sgtl
done
vibe sgse_plain
do sg_begin
ink sug sgso set\s
do sg_tokt
do sg_sp
set sgeK sgrK
set sgeA sgrA
set sgeB sgrB
do sg_val
done
-- conditions: a < b, a == b && c != d, x || y, !x, x (not zero)
vibe sg_cond
vibe sgcd_strip
if sga >= sgb sg_nocond
grab u sgK sga
if u != 5 sgcd_go
grab u sgV sga
if u != 20 sgcd_go
set sgmi sga
set sgpd sgpb
set sgpb sgb
do sg_match
set sgpb sgpd
set t sgb
sub t 1
if sgm != t sgcd_go
add sga 1
sub sgb 1
slide sgcd_strip
vibe sgcd_go
set sgca sga
set sgcb sgb
set sgcT 0xFFFFFFFF
set sgcg sgca
vibe sgcd_group
set sgck sgcg
set sgcd 0
vibe sgcd_gs
if sgck >= sgcb sgcd_glast
grab u sgK sgck
if u != 5 sgcd_gn
grab u sgV sgck
if u = 20 sgcd_gin
if u = 22 sgcd_gin
if u = 21 sgcd_gout
if u = 23 sgcd_gout
if u != 41 sgcd_gn
if sgcd = 0 sgcd_gor
slide sgcd_gn
vibe sgcd_gin
add sgcd 1
slide sgcd_gn
vibe sgcd_gout
sub sgcd 1
vibe sgcd_gn
add sgck 1
slide sgcd_gs
vibe sgcd_gor
if sgcT != 0xFFFFFFFF sgcd_haveT
do sg_newlab
set sgcT sgx
vibe sgcd_haveT
do sg_newlab
set sgcN sgx
set sgcs sgcg
set sgce sgck
set sgmode 2
do sg_andgroup
set sgx sgcN
do sg_vibe
set sgcg sgck
add sgcg 1
slide sgcd_group
vibe sgcd_glast
set sgcs sgcg
set sgce sgcb
set sgmode 1
do sg_andgroup
if sgcT = 0xFFFFFFFF sgcd_done
set sgx sgcT
do sg_vibe
vibe sgcd_done
done
vibe sg_nocond
do m_line
ink msg ma this needs a condition, like if a < b {
slide m_end
-- one && group sgcs..sgce. mode 1: every test jumps to sgF when false. mode 2: inner tests jump to sgcN when false, the last one jumps to sgcT when true
vibe sg_andgroup
set sgcx sgcs
vibe sgag_l
set sgak sgcx
set sgcd 0
vibe sgag_s
if sgak >= sgce sgag_last
grab u sgK sgak
if u != 5 sgag_n
grab u sgV sgak
if u = 20 sgag_in
if u = 22 sgag_in
if u = 21 sgag_out
if u = 23 sgag_out
if u != 40 sgag_n
if sgcd = 0 sgag_and
slide sgag_n
vibe sgag_in
add sgcd 1
slide sgag_n
vibe sgag_out
sub sgcd 1
vibe sgag_n
add sgak 1
slide sgag_s
vibe sgag_and
set sgra sgcx
set sgrb sgak
set sgneg 1
set sgcy sgF
if sgmode = 1 sgag_t1
set sgcy sgcN
vibe sgag_t1
do sg_cmp
set sgcx sgak
add sgcx 1
slide sgag_l
vibe sgag_last
set sgra sgcx
set sgrb sgce
set sgneg 1
set sgcy sgF
if sgmode = 1 sgag_t2
set sgneg 0
set sgcy sgcT
vibe sgag_t2
do sg_cmp
done
-- one test sgra..sgrb: jump to sgcy when it holds (sgneg 0) or fails (sgneg 1)
vibe sg_cmp
set sgtn 0
vibe sgcm_strip
if sgra >= sgrb sg_nocond
grab u sgK sgra
if u != 5 sgcm_bang
grab u sgV sgra
if u = 42 sgcm_not
if u != 20 sgcm_go
set sgmi sgra
set sgpd sgpb
set sgpb sgrb
do sg_match
set sgpb sgpd
set t sgrb
sub t 1
if sgm != t sgcm_go
add sgra 1
sub sgrb 1
slide sgcm_strip
vibe sgcm_not
add sgra 1
xor sgneg 1
slide sgcm_strip
vibe sgcm_bang
vibe sgcm_go
set sgmk sgra
set sgcd 0
set sgpi 0xFFFFFFFF
vibe sgcm_s
if sgmk >= sgrb sgcm_have
grab u sgK sgmk
if u != 5 sgcm_n
grab u sgV sgmk
if u = 20 sgcm_in
if u = 22 sgcm_in
if u = 21 sgcm_out
if u = 23 sgcm_out
if sgcd != 0 sgcm_n
if u = 50 sgcm_rel
if u < 30 sgcm_n
if u > 35 sgcm_n
vibe sgcm_rel
set sgpi sgmk
slide sgcm_have
vibe sgcm_in
add sgcd 1
slide sgcm_n
vibe sgcm_out
sub sgcd 1
vibe sgcm_n
add sgmk 1
slide sgcm_s
vibe sgcm_have
if sgpi != 0xFFFFFFFF sgcm_two
set sga sgra
set sgb sgrb
do sg_expr
set sgxK sgrK
set sgxA sgrA
set sgxB sgrB
set sgyK 2
set sgyA 0
set sgyB 0
set sgrel 31
slide sgcm_emit
vibe sgcm_two
grab sgrel sgV sgpi
if sgrel != 50 sgcm_lr
set sgrel 30
vibe sgcm_lr
set sga sgra
set sgb sgpi
if sga >= sgb sg_nocond
do sg_expr
set sgLK sgrK
set sgLA sgrA
set sgLB sgrB
set sga sgpi
add sga 1
set sgb sgrb
if sga >= sgb sg_nocond
do sg_expr
set sgyK sgrK
set sgyA sgrA
set sgyB sgrB
set sgxK sgLK
set sgxA sgLA
set sgxB sgLB
vibe sgcm_emit
if sgneg = 0 sgcm_e2
do sg_invert
vibe sgcm_e2
set sgx sgcy
do sg_emitif
done
vibe sg_invert
if sgrel = 30 sgiv_30
if sgrel = 31 sgiv_31
if sgrel = 32 sgiv_32
if sgrel = 33 sgiv_33
if sgrel = 34 sgiv_34
set sgrel 32
done
vibe sgiv_30
set sgrel 31
done
vibe sgiv_31
set sgrel 30
done
vibe sgiv_32
set sgrel 35
done
vibe sgiv_33
set sgrel 34
done
vibe sgiv_34
set sgrel 33
done
-- if X rel Y label, folded when both sides are numbers
vibe sg_emitif
if sgxK != 2 sgei_go
if sgyK != 2 sgei_go
set sgz 0
if sgrel = 30 sgei_eq
if sgrel = 31 sgei_ne
if sgrel = 32 sgei_lt
if sgrel = 33 sgei_le
if sgrel = 34 sgei_gt
if sgxA < sgyA sgei_fold
set sgz 1
slide sgei_fold
vibe sgei_eq
if sgxA != sgyA sgei_fold
set sgz 1
slide sgei_fold
vibe sgei_ne
if sgxA = sgyA sgei_fold
set sgz 1
slide sgei_fold
vibe sgei_lt
if sgxA >= sgyA sgei_fold
set sgz 1
slide sgei_fold
vibe sgei_le
if sgxA > sgyA sgei_fold
set sgz 1
slide sgei_fold
vibe sgei_gt
if sgxA <= sgyA sgei_fold
set sgz 1
vibe sgei_fold
if sgz = 0 sgei_done
do sg_slide
done
vibe sgei_go
do sg_begin
ink sug sgso if\s
set sgeK sgxK
set sgeA sgxA
set sgeB sgxB
do sg_val
do sg_sp
if sgrel = 30 sgei_t30
if sgrel = 31 sgei_t31
if sgrel = 32 sgei_t32
if sgrel = 33 sgei_t33
if sgrel = 34 sgei_t34
ink sug sgso >=
slide sgei_rest
vibe sgei_t30
ink sug sgso =
slide sgei_rest
vibe sgei_t31
ink sug sgso !=
slide sgei_rest
vibe sgei_t32
ink sug sgso <
slide sgei_rest
vibe sgei_t33
ink sug sgso <=
slide sgei_rest
vibe sgei_t34
ink sug sgso >
vibe sgei_rest
do sg_sp
set sgeK sgyK
set sgeA sgyA
set sgeB sgyB
do sg_val
do sg_sp
do sg_lab
vibe sgei_done
done
-- expressions: + - * / % & | ^ << >> ~ unary -, ( ), name[index]; result in sgrK sgrA sgrB
vibe sg_expr
set sgvn 0
set sgon 0
set sgexp 1
set sgek sga
vibe se_loop
if sgek >= sgb se_finish
grab sgec sgK sgek
grab sgew sgV sgek
if sgexp = 0 se_oper
if sgec = 1 se_name
if sgec = 2 se_number
if sgec = 5 se_prefix
slide sg_badexpr
vibe se_name
set t sgek
add t 1
if t >= sgb se_plain
grab u sgK t
if u != 5 se_plain
grab u sgV t
if u = 20 sg_nocall
if u != 22 se_plain
if sgon >= 60 sg_deep
drop sgoK sgon 22
grab u sgS sgek
drop sgoA sgon u
grab u sgL sgek
drop sgoB sgon u
add sgon 1
set sgnt sgek
set sgnK 2
do sg_note
add sgek 2
slide se_loop
vibe se_plain
if sgvn >= 60 sg_deep
drop sgvK sgvn 0
grab u sgS sgek
drop sgvA sgvn u
grab u sgL sgek
drop sgvB sgvn u
add sgvn 1
set sgexp 0
add sgek 1
slide se_loop
vibe se_number
if sgvn >= 60 sg_deep
drop sgvK sgvn 2
drop sgvA sgvn sgew
drop sgvB sgvn 0
add sgvn 1
set sgexp 0
add sgek 1
slide se_loop
vibe se_prefix
if sgew = 1 se_skip
if sgew = 2 se_neg
if sgew = 12 se_push
if sgew = 20 se_push
slide sg_badexpr
vibe se_neg
set sgew 11
vibe se_push
if sgon >= 60 sg_deep
drop sgoK sgon sgew
add sgon 1
vibe se_skip
add sgek 1
slide se_loop
vibe se_oper
if sgec != 5 sg_badexpr
if sgew = 21 se_close
if sgew = 23 se_bracket
if sgew = 0 sg_badexpr
if sgew > 10 sg_badexpr
set sgop sgew
set sgpo sgop
do sg_prec
set sgp0 sgpr
vibe se_red
if sgon = 0 se_pushbin
set t sgon
sub t 1
grab u sgoK t
if u >= 20 se_pushbin
set sgpo u
do sg_prec
if sgpr < sgp0 se_pushbin
do sg_reduce
slide se_red
vibe se_pushbin
if sgon >= 60 sg_deep
drop sgoK sgon sgop
add sgon 1
set sgexp 1
add sgek 1
slide se_loop
vibe se_close
if sgon = 0 sg_badparen
set t sgon
sub t 1
grab u sgoK t
if u = 20 se_clpop
if u = 22 sg_badparen
do sg_reduce
slide se_close
vibe se_clpop
sub sgon 1
add sgek 1
slide se_loop
vibe se_bracket
if sgon = 0 sg_badparen
set t sgon
sub t 1
grab u sgoK t
if u = 22 se_index
if u = 20 sg_badparen
do sg_reduce
slide se_bracket
vibe se_index
do sg_index
add sgek 1
slide se_loop
vibe se_finish
if sgexp = 1 sg_badexpr
vibe se_fin
if sgon = 0 se_done
set t sgon
sub t 1
grab u sgoK t
if u >= 20 sg_badparen
do sg_reduce
slide se_fin
vibe se_done
if sgvn != 1 sg_badexpr
grab sgrK sgvK 0
grab sgrA sgvA 0
grab sgrB sgvB 0
done
vibe sg_badexpr
do m_line
ink msg ma cannot read this expression; values are names, numbers, 'c', name[i], ( ) and + - * / % & | ^ << >> ~
slide m_end
vibe sg_badparen
do m_line
ink msg ma the ( ) or [ ] in this line do not match
slide m_end
vibe sg_nocall
do m_line
ink msg ma there are no function calls in expressions; use do name for a part, or a word on its own line
slide m_end
vibe sg_prec
set sgpr 12
if sgpo = 11 sgpc_d
if sgpo = 12 sgpc_d
set sgpr 10
if sgpo = 3 sgpc_d
if sgpo = 4 sgpc_d
if sgpo = 5 sgpc_d
set sgpr 9
if sgpo = 1 sgpc_d
if sgpo = 2 sgpc_d
set sgpr 8
if sgpo = 9 sgpc_d
if sgpo = 10 sgpc_d
set sgpr 7
if sgpo = 6 sgpc_d
set sgpr 6
if sgpo = 8 sgpc_d
set sgpr 5
vibe sgpc_d
done
-- apply the operator on top of the stack
vibe sg_reduce
sub sgon 1
grab sgrop sgoK sgon
if sgrop >= 11 sgrd_unary
sub sgvn 1
grab sgyK sgvK sgvn
grab sgyA sgvA sgvn
grab sgyB sgvB sgvn
sub sgvn 1
grab sgxK sgvK sgvn
grab sgxA sgvA sgvn
grab sgxB sgvB sgvn
if sgxK != 2 sgrd_emit
if sgyK != 2 sgrd_emit
if sgrop = 1 sgrf_add
if sgrop = 2 sgrf_sub
if sgrop = 3 sgrf_mul
if sgrop = 6 sgrf_and
if sgrop = 7 sgrf_or
if sgrop = 8 sgrf_xor
if sgrop = 9 sgrf_shl
if sgrop = 10 sgrf_shr
if sgyA = 0 sgrd_emit
if sgrop = 4 sgrf_div
mod sgfv sgxA sgyA
slide sgrf_push
vibe sgrf_add
add sgfv sgxA sgyA
slide sgrf_push
vibe sgrf_sub
sub sgfv sgxA sgyA
slide sgrf_push
vibe sgrf_mul
mul sgfv sgxA sgyA
slide sgrf_push
vibe sgrf_and
and sgfv sgxA sgyA
slide sgrf_push
vibe sgrf_or
or sgfv sgxA sgyA
slide sgrf_push
vibe sgrf_xor
xor sgfv sgxA sgyA
slide sgrf_push
vibe sgrf_shl
shl sgfv sgxA sgyA
slide sgrf_push
vibe sgrf_shr
shr sgfv sgxA sgyA
slide sgrf_push
vibe sgrf_div
div sgfv sgxA sgyA
vibe sgrf_push
drop sgvK sgvn 2
drop sgvA sgvn sgfv
drop sgvB sgvn 0
add sgvn 1
done
vibe sgrd_emit
if sgyK != 1 sgrd_e1
sub sgtn 1
vibe sgrd_e1
if sgxK != 1 sgrd_e2
sub sgtn 1
vibe sgrd_e2
do sg_newtmp
do sg_begin
set sgwd sgrop
do sg_word
do sg_sp
set sgld0 sgso
push sug sgso 95
push sug sgso 116
num sug sgso sgdst
set sgld1 sgso
do sg_sp
set sgeK sgxK
set sgeA sgxA
set sgeB sgxB
do sg_val
do sg_sp
set sgeK sgyK
set sgeA sgyA
set sgeB sgyB
do sg_val
drop sgvK sgvn 1
drop sgvA sgvn sgdst
drop sgvB sgvn 0
add sgvn 1
done
vibe sgrd_unary
sub sgvn 1
grab sgxK sgvK sgvn
grab sgxA sgvA sgvn
grab sgxB sgvB sgvn
if sgxK != 2 sgru_emit
set sgfv sgxA
if sgrop = 12 sgru_not
set sgfv 0
sub sgfv sgxA
slide sgrf_push
vibe sgru_not
xor sgfv 0xFFFFFFFF
slide sgrf_push
vibe sgru_emit
if sgxK != 1 sgru_e1
sub sgtn 1
vibe sgru_e1
do sg_newtmp
do sg_begin
set sgld0 sgso
if sgrop = 12 sgru_xor
ink sug sgso sub\s
set sgld0 sgso
push sug sgso 95
push sug sgso 116
num sug sgso sgdst
set sgld1 sgso
ink sug sgso \s0\s
set sgeK sgxK
set sgeA sgxA
set sgeB sgxB
do sg_val
slide sgru_push
vibe sgru_xor
ink sug sgso xor\s
set sgld0 sgso
push sug sgso 95
push sug sgso 116
num sug sgso sgdst
set sgld1 sgso
do sg_sp
set sgeK sgxK
set sgeA sgxA
set sgeB sgxB
do sg_val
ink sug sgso \s4294967295
vibe sgru_push
drop sgvK sgvn 1
drop sgvA sgvn sgdst
drop sgvB sgvn 0
add sgvn 1
done
-- name[index]: pop the index, read one cell
vibe sg_index
sub sgon 1
grab sgxA sgoA sgon
grab sgxB sgoB sgon
sub sgvn 1
grab sgyK sgvK sgvn
grab sgyA sgvA sgvn
grab sgyB sgvB sgvn
if sgyK != 1 sgix_e
sub sgtn 1
vibe sgix_e
do sg_newtmp
do sg_begin
ink sug sgso grab\s
set sgld0 sgso
push sug sgso 95
push sug sgso 116
num sug sgso sgdst
set sgld1 sgso
do sg_sp
copy sug sgso src sgxA sgxB
do sg_sp
set sgeK sgyK
set sgeA sgyA
set sgeB sgyB
do sg_val
drop sgvK sgvn 1
drop sgvA sgvn sgdst
drop sgvB sgvn 0
add sgvn 1
done
