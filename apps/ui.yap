-- ui: filled boxes and Menlo text for windows; programs keep their pixels in tape px and set ui_w to the window width
stash ui_w
stash ui_x
stash ui_y
stash ui_wd
stash ui_ht
stash ui_c
stash ui_len
tape ui_str 128
stash ui_i
stash ui_j
stash ui_k
stash ui_at
stash ui_t
stash ui_g
stash ui_cx
stash ui_cov
stash ui_old
stash ui_q
stash ui_r
stash ui_m
stash ui_n
vibe ui_rect
set ui_j 0
vibe ur_row
if ui_j >= ui_ht ur_end
set ui_at ui_y
add ui_at ui_j
mul ui_at ui_w
add ui_at ui_x
mul ui_at 4
set ui_i 0
vibe ur_px
if ui_i >= ui_wd ur_next
pack px ui_at ui_c
add ui_i 1
slide ur_px
vibe ur_next
add ui_j 1
slide ur_row
vibe ur_end
done
-- ui_text draws the ui_len letters of ui_str with their top left at ui_x ui_y in color ui_c
vibe ui_text
set ui_k 0
vibe ut_char
if ui_k >= ui_len ut_end
grab ui_g ui_str ui_k
if ui_g < 33 ut_next
if ui_g > 126 ut_next
sub ui_g 32
mul ui_g 9
set ui_cx ui_k
mul ui_cx 9
add ui_cx ui_x
set ui_j 0
vibe ut_row
if ui_j >= 18 ut_next
set ui_at ui_y
add ui_at ui_j
mul ui_at ui_w
add ui_at ui_cx
mul ui_at 4
set ui_i 0
vibe ut_px
if ui_i >= 9 ut_rownext
set ui_t ui_j
mul ui_t 855
add ui_t ui_g
add ui_t ui_i
grab ui_cov gl_atlas ui_t
if ui_cov = 0 ut_skip
unpack ui_old px ui_at
do ui_mix
pack px ui_at ui_r
add ui_i 1
slide ut_px
vibe ut_skip
add ui_at 4
add ui_i 1
slide ut_px
vibe ut_rownext
add ui_j 1
slide ut_row
vibe ut_next
add ui_k 1
slide ut_char
vibe ut_end
done
-- ui_mix: ui_r = ui_c over ui_old by coverage ui_cov out of 255
vibe ui_mix
set ui_q 255
sub ui_q ui_cov
set ui_r ui_c
shr ui_r 16
and ui_r 255
mul ui_r ui_cov
set ui_m ui_old
shr ui_m 16
and ui_m 255
mul ui_m ui_q
add ui_r ui_m
div ui_r 255
shl ui_r 16
set ui_n ui_c
shr ui_n 8
and ui_n 255
mul ui_n ui_cov
set ui_m ui_old
shr ui_m 8
and ui_m 255
mul ui_m ui_q
add ui_n ui_m
div ui_n 255
shl ui_n 8
or ui_r ui_n
set ui_n ui_c
and ui_n 255
mul ui_n ui_cov
set ui_m ui_old
and ui_m 255
mul ui_m ui_q
add ui_n ui_m
div ui_n 255
or ui_r ui_n
done
