-- glyph: Menlo letters drawn once by Core Text into a gray atlas, 95 cells of 9 x 18 pixels, then copied into any window tape
tape gl_atlas 15390
tape gl_cf 8
tape gl_cg 8
tape gl_ct 8
tape gl_lc 8
tape gl_fn 8
tape gl_space 8
tape gl_ctx 8
tape gl_font 8
tape gl_name 8
tape gl_dict 8
tape gl_keys 16
tape gl_vals 16
tape gl_sym 8
tape gl_kcb 8
tape gl_vcb 8
tape gl_str 8
tape gl_astr 8
tape gl_line 8
tape gl_text 64
tape gl_one 4
stash gl_r
stash gl_i
stash gl_x
stash gl_at
vibe glyph_init
plug gl_cf /System/Library/Frameworks/CoreFoundation.framework/CoreFoundation
plug gl_cg /System/Library/Frameworks/CoreGraphics.framework/CoreGraphics
plug gl_ct /System/Library/Frameworks/CoreText.framework/CoreText
plug gl_lc /usr/lib/libSystem.B.dylib
hook gl_fn gl_cg CGColorSpaceCreateDeviceGray
ring gl_fn gl_space.0
hook gl_fn gl_cg CGBitmapContextCreate
ring gl_fn gl_ctx.0 gl_atlas 855 18 8 855 *gl_space.0 0
hook gl_fn gl_cg CGContextSetGrayFillColor
ring gl_fn gl_r *gl_ctx.0 ~1 ~1
set gl_at 0
ink gl_text gl_at Menlo-Regular\0
hook gl_fn gl_cf CFStringCreateWithCString
ring gl_fn gl_name.0 0 gl_text 0x08000100
hook gl_fn gl_ct CTFontCreateWithName
ring gl_fn gl_font.0 *gl_name.0 ~15 0
hook gl_sym gl_ct kCTFontAttributeName
hook gl_fn gl_lc memcpy
ring gl_fn gl_r gl_keys.0 *gl_sym.0 8
hook gl_sym gl_ct kCTForegroundColorFromContextAttributeName
ring gl_fn gl_r gl_keys.8 *gl_sym.0 8
aim gl_vals.0 *gl_font.0
hook gl_sym gl_cf kCFBooleanTrue
ring gl_fn gl_r gl_vals.8 *gl_sym.0 8
hook gl_kcb gl_cf kCFTypeDictionaryKeyCallBacks
hook gl_vcb gl_cf kCFTypeDictionaryValueCallBacks
hook gl_fn gl_cf CFDictionaryCreate
ring gl_fn gl_dict.0 0 gl_keys gl_vals 2 *gl_kcb.0 *gl_vcb.0
set gl_i 0
vibe gl_each
if gl_i >= 95 gl_done
set gl_at 0
set gl_r gl_i
add gl_r 32
push gl_one gl_at gl_r
push gl_one gl_at 0
hook gl_fn gl_cf CFStringCreateWithCString
ring gl_fn gl_str.0 0 gl_one 0x08000100
hook gl_fn gl_cf CFAttributedStringCreate
ring gl_fn gl_astr.0 0 *gl_str.0 *gl_dict.0
hook gl_fn gl_ct CTLineCreateWithAttributedString
ring gl_fn gl_line.0 *gl_astr.0
set gl_x gl_i
mul gl_x 9
hook gl_fn gl_cg CGContextSetTextPosition
ring gl_fn gl_r *gl_ctx.0 ~gl_x ~5
hook gl_fn gl_ct CTLineDraw
ring gl_fn gl_r *gl_line.0 *gl_ctx.0
hook gl_fn gl_cf CFRelease
ring gl_fn gl_r *gl_line.0
ring gl_fn gl_r *gl_astr.0
ring gl_fn gl_r *gl_str.0
add gl_i 1
slide gl_each
vibe gl_done
done
