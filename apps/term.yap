-- yap terminal: a window, a shell on a pseudo-terminal, ANSI colors and cursor moves, letters drawn by Core Text
window 880 556 yap terminal
use glyph.yap
tape px 1957120
tape cells 2880
tape fgc 2880
tape bgc 2880
row pal 18
row parm 16
tape buf 4096
tape keyb 8
tape lc 8
tape fn 8
tape rdf 8
tape wrf 8
tape wtf 8
tape amaster 8
tape ws 8
tape st 8
tape envsym 8
tape envv 8
tape argvv 24
tape shp 16
tape shf 8
tape kname 32
tape kval 64
stash mfd
stash pid
stash r
stash n
stash i
stash c
stash crow
stash ccol
stash fg
stash bg
stash pst
stash np
stash cur
stash priv
stash dirty
stash at
stash idx
stash t
stash u
stash v
stash k
stash gx
stash gy
stash ch
stash fcol
stash bcol
stash aoff
stash cov
stash rr
stash gg
stash bb
stash qq
stash p0
stash p1
stash rowp
stash colp
stash ksz
stash e
stash ex
stash ey
stash ev
stash inv
do glyph_init
drop pal 0 0x2E1E1E
drop pal 1 0xA88BF3
drop pal 2 0xA1E3A6
drop pal 3 0xAFE2F9
drop pal 4 0xFAB489
drop pal 5 0xE7C2F5
drop pal 6 0xD5E294
drop pal 7 0xDEC2BA
drop pal 8 0x705B58
drop pal 9 0xA88BF3
drop pal 10 0xA1E3A6
drop pal 11 0xAFE2F9
drop pal 12 0xFAB489
drop pal 13 0xE7C2F5
drop pal 14 0xD5E294
drop pal 15 0xC8ADA6
drop pal 16 0xF4D6CD
drop pal 17 0x1B1111
set fg 16
set bg 17
do clear_all
plug lc /usr/lib/libSystem.B.dylib
set at 0
pack ws at 0x0060001E
pack ws at 0x021C0360
hook fn lc forkpty
ring fn pid amaster 0 0 ws
if pid = 0 child
if pid = 0xFFFFFFFF nopty
set at 0
unpack mfd amaster at
hook fn lc fcntl
ring fn r mfd 4 ... 4
hook rdf lc read
hook wrf lc write
hook wtf lc waitpid
set dirty 1
vibe loop
feel ev ex ey
if ev = 9 quit
if ev = 1 onkey
vibe pump
ring rdf n mfd buf 4096
if n = 0xFFFFFFFF quiet
if n = 0 gone
set i 0
vibe feed_all
if i >= n fed
grab c buf i
do feed
add i 1
slide feed_all
vibe fed
set dirty 1
slide pump
vibe quiet
ring wtf r pid st 1
if r = pid gone
if dirty = 0 rest
do redraw
paint px
set dirty 0
vibe rest
nap 8
slide loop
vibe onkey
set ksz 1
set at 0
if ex = 13 k_cr
if ex = 0xF700 k_up
if ex = 0xF701 k_down
if ex = 0xF702 k_left
if ex = 0xF703 k_right
if ex >= 256 loop
push keyb at ex
slide k_send
vibe k_cr
push keyb at 13
slide k_send
vibe k_up
set t 'A
slide k_arrow
vibe k_down
set t 'B
slide k_arrow
vibe k_left
set t 'D
slide k_arrow
vibe k_right
set t 'C
vibe k_arrow
push keyb at 27
push keyb at '[
push keyb at t
set ksz 3
vibe k_send
ring wrf r mfd keyb ksz
slide pump
vibe gone
vibe quit
dip 0
vibe nopty
yap yap terminal: no pseudo-terminal
dip 1
-- the shell side: environment, then zsh replaces this copy of the program
vibe child
hook fn lc setenv
set at 0
ink kname at TERM\0
set at 0
ink kval at xterm\0
ring fn r kname kval 1
set at 0
ink kname at CLICOLOR\0
set at 0
ink kval at 1\0
ring fn r kname kval 1
set at 0
ink kname at PS1\0
set at 0
ink kval at %F{green}yap%f %F{blue}%~%f %# \0
ring fn r kname kval 1
set at 0
ink shp at /bin/zsh\0
set at 0
ink shf at -f\0
aim argvv.0 shp
aim argvv.8 shf
aim argvv.16 0
hook envsym lc environ
hook fn lc memcpy
ring fn r envv.0 *envsym.0 8
hook fn lc execve
ring fn r shp argvv *envv.0
dip 127
-- the screen model: 96 columns, 30 rows, a byte for the letter and one each for its colors
vibe clear_all
set i 0
vibe ca_loop
if i >= 2880 ca_end
drop cells i 32
drop fgc i fg
drop bgc i bg
add i 1
slide ca_loop
vibe ca_end
set crow 0
set ccol 0
done
vibe blank_span
-- clears cells from index u up to (not including) v
vibe bs_loop
if u >= v bs_end
drop cells u 32
drop fgc u fg
drop bgc u bg
add u 1
slide bs_loop
vibe bs_end
done
vibe feed
if pst = 1 st_esc
if pst = 2 st_csi
if pst = 3 st_osc
if pst = 4 st_skip
if c = 27 go_esc
if c = 13 do_cr
if c = 10 do_lf
if c = 8 do_bs
if c = 9 do_tab
if c < 32 feed_end
if c >= 0xC0 put_q
if c >= 127 feed_end
slide put
vibe put_q
set c '?
vibe put
if ccol < 96 put_here
set ccol 0
do newline
vibe put_here
set idx crow
mul idx 96
add idx ccol
drop cells idx c
if inv = 1 put_inv
drop fgc idx fg
drop bgc idx bg
add ccol 1
done
vibe put_inv
drop fgc idx bg
drop bgc idx fg
add ccol 1
done
vibe do_cr
set ccol 0
done
vibe do_lf
do newline
done
vibe do_bs
if ccol = 0 feed_end
sub ccol 1
done
vibe do_tab
add ccol 8
and ccol 0xFFFFFFF8
if ccol <= 95 feed_end
set ccol 95
done
vibe go_esc
set pst 1
done
vibe st_skip
set pst 0
done
vibe st_osc
if c = 7 osc_end
if c = 27 osc_end
done
vibe osc_end
set pst 0
done
vibe st_esc
set pst 0
if c = '[ esc_csi
if c = '] esc_osc
if c = '( esc_skip
if c = ') esc_skip
if c = 'c esc_reset
done
vibe esc_csi
set pst 2
set np 0
set cur 0
set priv 0
drop parm 0 0
drop parm 1 0
done
vibe esc_osc
set pst 3
done
vibe esc_skip
set pst 4
done
vibe esc_reset
set fg 16
set bg 17
do clear_all
done
vibe st_csi
if c = '? csi_priv
if c = '; csi_next
if c < '0 csi_final
if c > '9 csi_final
mul cur 10
add cur c
sub cur '0
done
vibe csi_priv
set priv 1
done
vibe csi_next
if np >= 15 feed_end
drop parm np cur
add np 1
set cur 0
done
vibe csi_final
if np >= 16 csi_go
drop parm np cur
add np 1
vibe csi_go
set pst 0
grab p0 parm 0
grab p1 parm 1
if priv = 1 feed_end
if c = 'm sgr
if c = 'H cup
if c = 'f cup
if c = 'A cuu
if c = 'B cud
if c = 'C cuf
if c = 'D cub
if c = 'G cha
if c = 'd vpa
if c = 'K el
if c = 'J ed
if c = 'P dch
if c = '@ ich
vibe feed_end
done
vibe cup
set crow p0
set ccol p1
if crow = 0 cup_r
sub crow 1
vibe cup_r
if ccol = 0 cup_c
sub ccol 1
vibe cup_c
if crow <= 29 cup_cc
set crow 29
vibe cup_cc
if ccol <= 95 feed_end
set ccol 95
done
vibe cuu
if p0 = 0 cuu1
slide cuu2
vibe cuu1
set p0 1
vibe cuu2
if crow < p0 cuu0
sub crow p0
done
vibe cuu0
set crow 0
done
vibe cud
if p0 != 0 cud2
set p0 1
vibe cud2
add crow p0
if crow <= 29 feed_end
set crow 29
done
vibe cuf
if p0 != 0 cuf2
set p0 1
vibe cuf2
add ccol p0
if ccol <= 95 feed_end
set ccol 95
done
vibe cub
if p0 != 0 cub2
set p0 1
vibe cub2
if ccol < p0 cub0
sub ccol p0
done
vibe cub0
set ccol 0
done
vibe cha
set ccol p0
if ccol = 0 feed_end
sub ccol 1
if ccol <= 95 feed_end
set ccol 95
done
vibe vpa
set crow p0
if crow = 0 feed_end
sub crow 1
if crow <= 29 feed_end
set crow 29
done
vibe el
set u crow
mul u 96
set v u
add v 96
if p0 = 1 el_left
if p0 = 2 el_all
add u ccol
vibe el_all
do blank_span
done
vibe el_left
set v u
add v ccol
add v 1
do blank_span
done
vibe ed
if p0 = 2 ed_all
if p0 = 3 ed_all
if p0 = 1 ed_top
set u crow
mul u 96
add u ccol
set v 2880
do blank_span
done
vibe ed_top
set u 0
set v crow
mul v 96
add v ccol
add v 1
do blank_span
done
vibe ed_all
set u 0
set v 2880
do blank_span
done
vibe dch
if p0 != 0 dch2
set p0 1
vibe dch2
set u crow
mul u 96
add u ccol
set v crow
mul v 96
add v 96
set t u
add t p0
vibe dch_loop
if t >= v dch_fill
grab k cells t
drop cells u k
grab k fgc t
drop fgc u k
grab k bgc t
drop bgc u k
add u 1
add t 1
slide dch_loop
vibe dch_fill
do blank_span
done
vibe ich
if p0 != 0 ich2
set p0 1
vibe ich2
set u crow
mul u 96
add u 95
set v crow
mul v 96
add v ccol
add v p0
vibe ich_loop
if u < v ich_fill
set t u
sub t p0
grab k cells t
drop cells u k
grab k fgc t
drop fgc u k
grab k bgc t
drop bgc u k
sub u 1
slide ich_loop
vibe ich_fill
set u crow
mul u 96
add u ccol
do blank_span
done
vibe sgr
set k 0
if np != 0 sgr_loop
set np 1
drop parm 0 0
vibe sgr_loop
if k >= np feed_end
grab t parm k
add k 1
if t = 0 sgr_reset
if t = 1 sgr_bold
if t = 7 sgr_inv
if t = 22 sgr_loop
if t = 27 sgr_uninv
if t = 39 sgr_dfg
if t = 49 sgr_dbg
if t = 38 sgr_ext_fg
if t = 48 sgr_ext_bg
if t < 30 sgr_loop
if t <= 37 sgr_fg
if t < 40 sgr_loop
if t <= 47 sgr_bg
if t < 90 sgr_loop
if t <= 97 sgr_bfg
if t < 100 sgr_loop
if t <= 107 sgr_bbg
slide sgr_loop
vibe sgr_reset
set fg 16
set bg 17
set inv 0
slide sgr_loop
vibe sgr_uninv
set inv 0
slide sgr_loop
vibe sgr_bold
if fg >= 8 sgr_loop
add fg 8
slide sgr_loop
vibe sgr_inv
set inv 1
slide sgr_loop
vibe sgr_dfg
set fg 16
slide sgr_loop
vibe sgr_dbg
set bg 17
slide sgr_loop
vibe sgr_fg
sub t 30
set fg t
slide sgr_loop
vibe sgr_bg
sub t 40
set bg t
slide sgr_loop
vibe sgr_bfg
sub t 82
set fg t
slide sgr_loop
vibe sgr_bbg
sub t 92
set bg t
slide sgr_loop
vibe sgr_ext_fg
add k 2
if k > np feed_end
sub k 1
grab t parm k
add k 1
if t >= 16 sgr_loop
set fg t
slide sgr_loop
vibe sgr_ext_bg
add k 2
if k > np feed_end
sub k 1
grab t parm k
add k 1
if t >= 16 sgr_loop
set bg t
slide sgr_loop
vibe newline
add crow 1
if crow < 30 nl_end
set crow 29
set u 0
copy cells u cells 96 2784
set u 0
copy fgc u fgc 96 2784
set u 0
copy bgc u bgc 96 2784
set u 2784
set v 2880
do blank_span
vibe nl_end
done
-- drawing: every cell copies its letter from the atlas, blending the two colors by the letter's coverage
vibe redraw
set gy 0
vibe rd_row
if gy >= 30 rd_done
set gx 0
vibe rd_col
if gx >= 96 rd_next
do draw_cell
add gx 1
slide rd_col
vibe rd_next
add gy 1
slide rd_row
vibe rd_done
done
vibe draw_cell
set idx gy
mul idx 96
add idx gx
grab ch cells idx
grab t fgc idx
grab fcol pal t
grab t bgc idx
grab bcol pal t
if gy != crow dc_go
if gx != ccol dc_go
set t fcol
set fcol bcol
set bcol t
vibe dc_go
if ch < 32 dc_space
if ch > 126 dc_space
sub ch 32
set aoff ch
mul aoff 9
set rowp 0
vibe dc_row
if rowp >= 18 dc_end
set at gy
mul at 18
add at rowp
add at 8
mul at 880
set t gx
mul t 9
add at t
add at 8
mul at 4
set colp 0
vibe dc_px
if colp >= 9 dc_rownext
set t rowp
mul t 855
add t aoff
add t colp
grab cov gl_atlas t
if cov = 0 dc_bg
if cov = 255 dc_fg
set qq 255
sub qq cov
set rr fcol
shr rr 16
mul rr cov
set t bcol
shr t 16
mul t qq
add rr t
shr rr 8
set gg fcol
shr gg 8
and gg 255
mul gg cov
set t bcol
shr t 8
and t 255
mul t qq
add gg t
shr gg 8
set bb fcol
and bb 255
mul bb cov
set t bcol
and t 255
mul t qq
add bb t
shr bb 8
shl rr 16
shl gg 8
or rr gg
or rr bb
pack px at rr
add colp 1
slide dc_px
vibe dc_bg
pack px at bcol
add colp 1
slide dc_px
vibe dc_fg
pack px at fcol
add colp 1
slide dc_px
vibe dc_rownext
add rowp 1
slide dc_row
vibe dc_space
set rowp 0
vibe ds_row
if rowp >= 18 dc_end
set at gy
mul at 18
add at rowp
add at 8
mul at 880
set t gx
mul t 9
add at t
add at 8
mul at 4
pack px at bcol
pack px at bcol
pack px at bcol
pack px at bcol
pack px at bcol
pack px at bcol
pack px at bcol
pack px at bcol
pack px at bcol
add rowp 1
slide ds_row
vibe dc_end
done
