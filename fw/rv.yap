-- rv: a second yap writer, for bare-metal RISC-V (RV32IM). It reads a firmware .yap file and writes an ELF that QEMU's virt board boots
-- ./rv fw/console.yap console.elf
-- words: stash row vibe slide do done set add sub mul div mod and or xor shl shr if grab drop yap say put num get dip
tape inname 512
tape outname 512
tape src 131072
tape code 65536
tape strs 16384
tape out 90112
tape wt 256
tape msg 512
row tS 16
row tL 16
row nS 1024
row nL 1024
row nK 1024
row nV 1024
row nN 1024
row fP 4096
row fK 4096
row fS 4096
row fL 4096
row fV 4096
row fR 4096
stash got
stash size
stash p
stash ls
stash le
stash lineno
stash ntok
stash ti
stash c
stash k
stash n
stash i
stash j
stash t
stash u
stash v
stash w
stash at
stash pc
stash rd
stash rs1
stash rs2
stash f3
stash f7
stash op
stash imm
stash val
stash isnum
stash fi
stash nn
stash nf
stash snext
stash rnext
stash spos
stash soff
stash wid
stash dst
stash ta
stash tb
stash base
stash len
stash ok
stash img
stash tgt
stash xa
stash fpos
stash xb
arg inname 1 got
if got = 0 usage
arg outname 2 got
if got = 0 usage
slurp src inname size
if size = 0xFFFFFFFF noread
set at 0
ink wt at stash row vibe slide do done set add sub mul div mod and or xor shl shr if grab drop yap put num get dip say\s
set at 0
ink strs at yap: out of bounds\n\0yap: too deep\n\0
set spos at
set rnext 2048
-- the runtime: start, serial out, serial in, text, numbers, power off, the two traps
pack code pc 0x80020137
pack code pc 0x80010437
pack code pc 0x0000006F
pack code pc 0x10000F37
pack code pc 0x005F4E83
pack code pc 0x020EFE93
pack code pc 0xFE0E8CE3
pack code pc 0x00AF0023
pack code pc 0x000F8067
pack code pc 0x10000F37
pack code pc 0x005F4E83
pack code pc 0x001EFE93
pack code pc 0xFE0E8CE3
pack code pc 0x000F4503
pack code pc 0x000F8067
pack code pc 0x10000F37
pack code pc 0x00050593
pack code pc 0x0005C603
pack code pc 0x00060E63
pack code pc 0x005F4E83
pack code pc 0x020EFE93
pack code pc 0xFE0E8CE3
pack code pc 0x00CF0023
pack code pc 0x00158593
pack code pc 0xFE5FF06F
pack code pc 0x000F8067
pack code pc 0xFF010113
pack code pc 0x00C10593
pack code pc 0x00A00693
pack code pc 0x02D57633
pack code pc 0x03060613
pack code pc 0xFFF58593
pack code pc 0x00C58023
pack code pc 0x02D55533
pack code pc 0xFE0516E3
pack code pc 0x10000F37
pack code pc 0x00C10713
pack code pc 0x0005C603
pack code pc 0x005F4E83
pack code pc 0x020EFE93
pack code pc 0xFE0E8CE3
pack code pc 0x00CF0023
pack code pc 0x00158593
pack code pc 0xFEE5E4E3
pack code pc 0x01010113
pack code pc 0x000F8067
pack code pc 0x00100F37
pack code pc 0x00051863
pack code pc 0x00005EB7
pack code pc 0x555E8E93
pack code pc 0x0140006F
pack code pc 0x01051E93
pack code pc 0x00003E37
pack code pc 0x333E0E13
pack code pc 0x01CEEEB3
pack code pc 0x01DF2023
pack code pc 0x0000006F
set soff 0
set rd 10
do lui_str
pack code pc 0xF51FFFEF
pack code pc 0x00300513
pack code pc 0xFC5FF06F
set soff 20
set rd 10
do lui_str
pack code pc 0xF3DFFFEF
pack code pc 0x00400513
pack code pc 0xFB1FF06F
set at 8
set imm 268
sub imm 8
set rd 0
do enc_j
pack code at w
-- one line at a time
set p 0
vibe next_line
if p >= size finish
add lineno 1
set ls p
vibe find_end
if p >= size line_end
grab c src p
if c = 10 line_end
add p 1
slide find_end
vibe line_end
set le p
add p 1
do split
if ntok = 0 next_line
set ti 0
grab c src ls
if c != '- not_comment
set t ls
add t 1
if t >= le not_comment
grab c src t
if c = '- next_line
vibe not_comment
do word_id
if wid = 0xFFFFFFFF unknown
if wid = 0 w_stash
if wid = 1 w_row
if wid = 2 w_vibe
if wid = 3 w_slide
if wid = 4 w_do
if wid = 5 w_done
if wid = 6 w_set
if wid <= 16 w_math
if wid = 17 w_if
if wid = 18 w_grab
if wid = 19 w_drop
if wid = 20 w_yap
if wid = 21 w_put
if wid = 22 w_num
if wid = 23 w_get
if wid = 24 w_dip
if wid = 25 w_say
slide unknown
vibe w_stash
if ntok != 2 parts
set ti 1
do find
if fi != 0xFFFFFFFF twice
if snext >= 2048 toomany
set k 1
set v snext
set n 1
do declare
add snext 4
slide next_line
vibe w_row
if ntok != 3 parts
set ti 2
do number
if isnum = 0 parts
if val = 0 parts
if val > 8192 toobig
set ti 1
do find
if fi != 0xFFFFFFFF twice
set k 2
set v rnext
set n val
do declare
set t val
mul t 4
add rnext t
if rnext > 0x8000 toobig
slide next_line
vibe w_vibe
if ntok != 2 parts
set ti 1
do find
if fi != 0xFFFFFFFF twice
set k 3
set v pc
set n 0
do declare
slide next_line
vibe w_slide
if ntok != 2 parts
set rd 0
set ti 1
do jal_label
slide next_line
vibe w_do
if ntok != 2 parts
set imm 0xFF0
set rs1 2
set f3 0
set rd 2
set op 0x13
do enc_i
set imm 0
set rs2 1
set rs1 2
set f3 2
set op 0x23
do enc_s
set imm 0x80018
set rd 28
set op 0x37
do enc_u
set rs1 2
set rs2 28
set f3 7
do skip8
set rd 0
set tgt 248
do jal_rt
set rd 1
set ti 1
do jal_label
set imm 0
set rs1 2
set f3 2
set rd 1
set op 3
do enc_i
set imm 16
set rs1 2
set f3 0
set rd 2
set op 0x13
do enc_i
slide next_line
vibe w_done
if ntok != 1 parts
pack code pc 0x00008067
slide next_line
vibe w_set
if ntok != 3 parts
set ti 2
set rd 5
do load
set ti 1
set rs2 5
do store
slide next_line
vibe w_math
set dst 1
if ntok = 3 m_short
if ntok != 4 parts
set ta 2
set tb 3
slide m_go
vibe m_short
set ta 1
set tb 2
vibe m_go
set ti ta
set rd 5
do load
set ti tb
set rd 6
do load
set f7 0
set f3 0
if wid = 7 m_r
set f7 0x20
if wid = 8 m_r
set f7 1
if wid = 9 m_r
set f3 7
if wid = 11 m_r
set f7 0
if wid = 12 m_r
set f3 6
if wid = 13 m_r
set f3 4
if wid = 14 m_r
set f3 1
if wid = 15 m_r
set f3 5
if wid = 16 m_r
pack code pc 0x00031663
pack code pc 0x00000293
set imm 8
set rd 0
do enc_j
pack code pc w
set f7 1
set f3 5
vibe m_r
set rs2 6
set rs1 5
set rd 5
do enc_r
set ti dst
set rs2 5
do store
slide next_line
vibe w_if
if ntok != 5 parts
set ti 1
set rd 5
do load
set ti 3
set rd 6
do load
grab c src ls
set t 2
grab u tS t
grab v tL t
grab c src u
set w 0
if v = 1 if_one
add u 1
grab w src u
vibe if_one
set rs1 5
set rs2 6
if c != '= if_ne
if v != 1 badop
set f3 1
slide if_go
vibe if_ne
if c != '! if_lt
if w != '= badop
set f3 0
slide if_go
vibe if_lt
if c != '< if_gt
if v = 1 if_lt1
if w != '= badop
set f3 6
set rs1 6
set rs2 5
slide if_go
vibe if_lt1
set f3 7
slide if_go
vibe if_gt
if c != '> badop
if v = 1 if_gt1
if w != '= badop
set f3 6
slide if_go
vibe if_gt1
set f3 7
set rs1 6
set rs2 5
vibe if_go
do skip8
set rd 0
set ti 4
do jal_label
slide next_line
vibe w_grab
if ntok != 4 parts
set ti 2
do row_of
set ti 3
set rd 6
do load
do bounds
set imm 0
set rs1 6
set f3 2
set rd 5
set op 3
do enc_i
set ti 1
set rs2 5
do store
slide next_line
vibe w_drop
if ntok != 4 parts
set ti 1
do row_of
set ti 2
set rd 6
do load
do bounds
set ti 3
set rd 5
do load
set imm 0
set rs2 5
set rs1 6
set f3 2
set op 0x23
do enc_s
slide next_line
vibe w_yap
set u 10
slide text_go
vibe w_say
set u 0
vibe text_go
set soff spos
if ntok = 1 text_end
set t 1
grab i tS t
vibe text_copy
if i >= le text_end
grab c src i
if c = 13 text_end
if spos >= 16380 toobig
if c != 92 text_put
set t i
add t 1
if t >= le text_put
grab w src t
if w = 's text_space
if w != 'n text_put
set c 10
set i t
slide text_put
vibe text_space
set c 32
set i t
vibe text_put
drop strs spos c
add spos 1
add i 1
slide text_copy
vibe text_end
if u = 0 text_zero
drop strs spos 10
add spos 1
vibe text_zero
drop strs spos 0
add spos 1
set rd 10
do lui_str
set rd 31
set tgt 60
do jal_rt
slide next_line
vibe w_put
if ntok != 2 parts
set ti 1
set rd 10
do load
set rd 31
set tgt 12
do jal_rt
slide next_line
vibe w_num
if ntok != 2 parts
set ti 1
set rd 10
do load
set rd 31
set tgt 104
do jal_rt
slide next_line
vibe w_get
if ntok != 2 parts
set rd 31
set tgt 36
do jal_rt
set ti 1
set rs2 10
do store
slide next_line
vibe w_dip
set rd 10
set val 0
if ntok = 1 dip_zero
if ntok != 2 parts
set ti 1
do load
slide dip_go
vibe dip_zero
do li
vibe dip_go
set rd 0
set tgt 184
do jal_rt
slide next_line
-- end of the source: power off cleanly, then patch every jump and every text address
vibe finish
set rd 10
set val 0
do li
set rd 0
set tgt 184
do jal_rt
set img pc
add img spos
if img > 0xFFF0 toobig
set i 0
vibe fix_next
if i >= nf fix_done
grab k fK i
grab fpos fP i
grab rd fR i
if k = 2 fix_text
grab u fS i
grab v fL i
set fi 0xFFFFFFFF
set j 0
vibe fix_find
if j >= nn fix_found
grab w nK j
if w != 3 fix_skip
grab w nL j
if w != v fix_skip
grab w nS j
set xa w
set xb u
set n 0
vibe fix_cmp
if n >= v fix_hit
grab c src xa
grab w src xb
if c != w fix_skip
add xa 1
add xb 1
add n 1
slide fix_cmp
vibe fix_hit
set fi j
slide fix_found
vibe fix_skip
add j 1
slide fix_find
vibe fix_found
if fi = 0xFFFFFFFF novibe
grab imm nV fi
sub imm fpos
do enc_j
set at fpos
pack code at w
add i 1
slide fix_next
vibe fix_text
grab v fV i
set u 0x80000000
add u pc
add u v
set w u
add w 0x800
shr w 12
shl w 12
set n rd
shl n 7
or w n
or w 0x37
set at fpos
pack code at w
set imm u
and imm 0xFFF
set rs1 rd
set f3 0
set op 0x13
set w imm
shl w 20
set n rs1
shl n 15
or w n
set n rd
shl n 7
or w n
or w 0x13
pack code at w
add i 1
slide fix_next
vibe fix_done
set at pc
copy code at strs 0 spos
-- the ELF: one read-execute segment for code and text, one zeroed read-write segment for memory and the stack
set at 0
push out at 0x7F
push out at 'E
push out at 'L
push out at 'F
push out at 1
push out at 1
push out at 1
set at 16
pack out at 0x00F30002
pack out at 1
pack out at 0x80000000
pack out at 52
pack out at 0
pack out at 0
pack out at 0x00200034
pack out at 0x00280002
pack out at 0
pack out at 1
pack out at 0x1000
pack out at 0x80000000
pack out at 0x80000000
pack out at img
pack out at img
pack out at 5
pack out at 0x1000
pack out at 1
pack out at 0
pack out at 0x80010000
pack out at 0x80010000
pack out at 0
pack out at 0x10000
pack out at 6
pack out at 0x1000
set at 4096
copy out at code 0 img
dump out at outname ok
if ok = 0 nowrite
set at 0
ink msg at rv: wrote\s
num msg at img
ink msg at \sbytes of RV32IM for the virt board, entry 0x80000000\n
spill msg at
dip 0
-- parts
vibe split
set ntok 0
set i ls
vibe sp_skip
if i >= le sp_end
grab c src i
if c = 32 sp_adv
if c = 9 sp_adv
if c = 13 sp_adv
if ntok >= 16 sp_end
drop tS ntok i
set j i
vibe sp_tok
if j >= le sp_tokend
grab c src j
if c = 32 sp_tokend
if c = 9 sp_tokend
if c = 13 sp_tokend
add j 1
slide sp_tok
vibe sp_tokend
set t j
sub t i
drop tL ntok t
add ntok 1
set i j
slide sp_skip
vibe sp_adv
add i 1
slide sp_skip
vibe sp_end
done
vibe word_id
set wid 0xFFFFFFFF
grab u tS 0
grab v tL 0
set i 0
set k 0
vibe wi_next
if i >= 160 wi_end
set j i
vibe wi_len
grab c wt j
if c = 32 wi_have
if c = 0 wi_end
add j 1
slide wi_len
vibe wi_have
set t j
sub t i
if t != v wi_skip
set n 0
vibe wi_cmp
if n >= v wi_hit
set xa i
add xa n
grab c wt xa
set xb u
add xb n
grab w src xb
if c != w wi_skip
add n 1
slide wi_cmp
vibe wi_hit
set wid k
done
vibe wi_skip
set i j
add i 1
add k 1
slide wi_next
vibe wi_end
done
vibe find
set fi 0xFFFFFFFF
grab u tS ti
grab v tL ti
set j 0
vibe fd_next
if j >= nn fd_end
grab w nL j
if w != v fd_skip
grab w nS j
set xa w
set xb u
set n 0
vibe fd_cmp
if n >= v fd_hit
grab c src xa
grab w src xb
if c != w fd_skip
add xa 1
add xb 1
add n 1
slide fd_cmp
vibe fd_hit
set fi j
done
vibe fd_skip
add j 1
slide fd_next
vibe fd_end
done
vibe declare
if nn >= 1024 toomany
grab t tS ti
drop nS nn t
grab t tL ti
drop nL nn t
drop nK nn k
drop nV nn v
drop nN nn n
add nn 1
done
vibe number
set isnum 0
set val 0
grab u tS ti
grab v tL ti
grab c src u
if c = 39 nb_char
if c < '0 nb_end
if c > '9 nb_end
set isnum 1
if v < 3 nb_dec
set t u
add t 1
grab c src t
if c != 'x nb_dec
set n 2
vibe nb_hex
if n >= v nb_end
set t u
add t n
grab c src t
shl val 4
if c > '9 nb_hexa
sub c '0
add val c
add n 1
slide nb_hex
vibe nb_hexa
or c 32
sub c 87
add val c
add n 1
slide nb_hex
vibe nb_dec
set n 0
vibe nb_dloop
if n >= v nb_end
set t u
add t n
grab c src t
if c < '0 badnum
if c > '9 badnum
sub c '0
mul val 10
add val c
add n 1
slide nb_dloop
vibe nb_char
set isnum 1
if v < 2 badnum
set t u
add t 1
grab val src t
vibe nb_end
done
vibe load
do number
if isnum = 0 ld_name
do li
done
vibe ld_name
do find
if fi = 0xFFFFFFFF noname
grab t nK fi
if t != 1 notstash
grab imm nV fi
set rs1 8
set f3 2
set op 3
do enc_i
done
vibe store
do find
if fi = 0xFFFFFFFF noname
grab t nK fi
if t != 1 notstash
grab imm nV fi
set rs1 8
set f3 2
set op 0x23
do enc_s
done
vibe row_of
do find
if fi = 0xFFFFFFFF noname
grab t nK fi
if t != 2 notrow
grab base nV fi
grab len nN fi
done
-- every row access checks its index against the row length; a miss jumps to the trap
vibe bounds
set rd 7
set val len
do li
set rs1 6
set rs2 7
set f3 6
do skip8
set rd 0
set tgt 228
do jal_rt
set imm 2
set rs1 6
set f3 1
set rd 6
set op 0x13
do enc_i
set rs2 8
set rs1 6
set f3 0
set f7 0
set rd 6
do enc_r
set rd 7
set val base
do li
set rs2 7
set rs1 6
set f3 0
set f7 0
set rd 6
do enc_r
done
vibe li
if val < 2048 li_small
if val >= 0xFFFFF800 li_small
set imm val
add imm 0x800
shr imm 12
set op 0x37
do enc_u
set imm val
and imm 0xFFF
if imm = 0 li_end
set rs1 rd
set f3 0
set op 0x13
do enc_i
vibe li_end
done
vibe li_small
set imm val
set rs1 0
set f3 0
set op 0x13
do enc_i
done
vibe enc_i
set w imm
and w 0xFFF
shl w 20
set t rs1
shl t 15
or w t
set t f3
shl t 12
or w t
set t rd
shl t 7
or w t
or w op
pack code pc w
done
vibe enc_s
set w imm
shr w 5
and w 0x7F
shl w 25
set t rs2
shl t 20
or w t
set t rs1
shl t 15
or w t
set t f3
shl t 12
or w t
set t imm
and t 0x1F
shl t 7
or w t
or w op
pack code pc w
done
vibe enc_r
set w f7
shl w 25
set t rs2
shl t 20
or w t
set t rs1
shl t 15
or w t
set t f3
shl t 12
or w t
set t rd
shl t 7
or w t
or w 0x33
pack code pc w
done
vibe enc_u
set w imm
and w 0xFFFFF
shl w 12
set t rd
shl t 7
or w t
or w op
pack code pc w
done
vibe skip8
set w rs2
shl w 20
set t rs1
shl t 15
or w t
set t f3
shl t 12
or w t
or w 0x463
pack code pc w
done
vibe enc_j
set w imm
shr w 20
and w 1
shl w 31
set t imm
shr t 1
and t 0x3FF
shl t 21
or w t
set t imm
shr t 11
and t 1
shl t 20
or w t
set t imm
shr t 12
and t 0xFF
shl t 12
or w t
set t rd
shl t 7
or w t
or w 0x6F
done
vibe jal_rt
set imm tgt
sub imm pc
do enc_j
pack code pc w
done
vibe jal_label
if nf >= 4096 toomany
drop fP nf pc
drop fK nf 1
grab t tS ti
drop fS nf t
grab t tL ti
drop fL nf t
drop fR nf rd
add nf 1
set imm 0
do enc_j
pack code pc w
done
vibe lui_str
if nf >= 4096 toomany
drop fP nf pc
drop fK nf 2
drop fV nf soff
drop fR nf rd
add nf 1
set w rd
shl w 7
or w 0x37
pack code pc w
set w rd
shl w 15
set t rd
shl t 7
or w t
or w 0x13
pack code pc w
done
vibe say_line
set at 0
ink msg at rv: line\s
num msg at lineno
ink msg at :\s
done
vibe usage
yap usage: ./rv firmware.yap out.elf
dip 1
vibe noread
yap rv: could not read the firmware source
dip 1
vibe nowrite
yap rv: could not write the ELF
dip 1
vibe unknown
do say_line
ink msg at unknown word\n
yell msg at
dip 1
vibe parts
do say_line
ink msg at wrong number of parts\n
yell msg at
dip 1
vibe twice
do say_line
ink msg at name declared twice\n
yell msg at
dip 1
vibe toomany
do say_line
ink msg at too many names, labels or jumps\n
yell msg at
dip 1
vibe toobig
do say_line
ink msg at too big for the board\n
yell msg at
dip 1
vibe badop
do say_line
ink msg at compare with = != < >= > <=\n
yell msg at
dip 1
vibe badnum
do say_line
ink msg at not a number\n
yell msg at
dip 1
vibe noname
do say_line
ink msg at unknown name, declare it with stash or row\n
yell msg at
dip 1
vibe notstash
do say_line
ink msg at this name is not a stash\n
yell msg at
dip 1
vibe notrow
do say_line
ink msg at this name is not a row\n
yell msg at
dip 1
vibe novibe
yap rv: a jump names a vibe that does not exist
dip 1
