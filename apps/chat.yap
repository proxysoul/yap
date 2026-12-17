-- yap chat: two windows talking over TLS through Apple's CFStream and Security frameworks
-- ./chat host alice 7788    listens on 127.0.0.1; makes a P-256 key with the Security framework and writes its own X.509 certificate
-- ./chat join bob 7788                      connects to 127.0.0.1 and speaks TLS
window 620 480 yap chat
use glyph.yap
use ui.yap
tape px 1190400
tape mode 16
tape me 32
tape portarg 16
tape tbs 200
tape der 300
tape pubk 8
tape priv 8
tape kparams 8
tape numv 8
tape kbits 4
tape sigd 8
tape tbsd 8
tape certd 8
tape cert 8
tape bp 8
tape cf 8
tape cfn 8
tape sec 8
tape lc 8
tape ak 8
tape fn 8
tape sym 8
tape vtmp 8
tape lsock 8
tape csock 8
tape sa 16
tape one 4
tape rs 8
tape ws 8
tape data 8
tape opts 8
tape items 8
tape item0 8
tape ident 8
tape certs 8
tape ssl 8
tape keys 16
tape vals 16
tape kcb 8
tape vcb 8
tape acb 8
tape pwstr 8
tape host 8
tape text 64
tape inbuf 2048
tape rbuf 1024
tape outl 256
tape typed 200
tape lines 4096
row llen 32
row lwho 32
tape app 8
tape wins 8
tape win0 8
tape objc 8
stash got
stash n
stash i
stash j
stash k
stash t
stash u
stash v
stash at
stash r
stash port
stash plen
stash melen
stash ishost
stash live
stash nin
stash ntyped
stash nlines
stash ev
stash ex
stash ey
stash dirty
stash st
stash wx
set ui_w 620
do glyph_init
plug cf /System/Library/Frameworks/CoreFoundation.framework/CoreFoundation
plug sec /System/Library/Frameworks/Security.framework/Security
plug cfn /System/Library/Frameworks/CFNetwork.framework/CFNetwork
plug lc /usr/lib/libSystem.B.dylib
plug ak /System/Library/Frameworks/AppKit.framework/AppKit
hook fn lc memcpy
arg mode 1 got
arg me 2 melen
arg portarg 3 plen
set port 0
set i 0
vibe port_digits
if i >= plen port_done
grab t portarg i
sub t '0
mul port 10
add port t
add i 1
slide port_digits
vibe port_done
grab t mode 0
set ishost 0
if t != 'h as_guest
set ishost 1
vibe as_guest
do place_window
do note_start
if ishost = 1 start_host
do start_join
slide main
vibe start_host
do host_listen
vibe main
do draw
paint px
vibe loop
feel ev ex ey
if ev = 9 quit
if ev = 1 key
if live = 1 poll
if ishost = 0 idle
do try_accept
slide idle
vibe poll
do pump
vibe idle
if dirty = 0 rest
do draw
paint px
set dirty 0
vibe rest
nap 10
slide loop
vibe quit
dip 0
-- the window sits left for the host and right for the guest so both show side by side
vibe place_window
plug objc /usr/lib/libobjc.A.dylib
hook sym ak NSApp
hook fn lc memcpy
ring fn r vtmp.0 *sym.0 8
hook fn objc sel_registerName
hook sym objc objc_msgSend
set at 0
ink text at windows\0
ring fn wins.0 text
ring sym win0.0 *vtmp.0 *wins.0
set at 0
ink text at firstObject\0
ring fn wins.0 text
ring sym win0.0 *win0.0 *wins.0
set at 0
ink text at setFrameTopLeftPoint:\0
ring fn wins.0 text
set wx 80
if ishost = 1 pw_go
set wx 740
vibe pw_go
ring sym r *win0.0 *wins.0 ~wx ~860
done
-- TLS settings shared by both sides are built from Core Foundation strings and dictionaries
vibe cfstr
hook fn cf CFStringCreateWithCString
ring fn vtmp.0 0 text 0x08000100
hook fn lc memcpy
done
vibe host_listen
hook fn lc socket
ring fn r 2 1 0
set at 0
pack lsock at r
set at 0
pack one at 1
hook fn lc setsockopt
ring fn t r 0xFFFF 4 one 4
set at 0
push sa at 16
push sa at 2
set t port
shr t 8
push sa at t
set t port
and t 255
push sa at t
pack sa at 0x0100007F
pack sa at 0
pack sa at 0
hook fn lc bind
unpack r lsock 0
ring fn t r sa 16
if t != 0 cant_listen
hook fn lc listen
ring fn t r 4
hook fn lc fcntl
ring fn t r 4 ... 4
do make_identity
hook fn cf CFArrayCreate
ring fn certs.0 0 ident 1 *acb.0
hook sym cfn kCFStreamSSLIsServer
hook fn lc memcpy
ring fn r keys.0 *sym.0 8
hook sym cfn kCFStreamSSLCertificates
ring fn r keys.8 *sym.0 8
hook sym cf kCFBooleanTrue
ring fn r vals.0 *sym.0 8
aim vals.8 *certs.0
hook fn cf CFDictionaryCreate
ring fn ssl.0 0 keys vals 2 *kcb.0 *vcb.0
set at 0
ink outl at * listening with TLS on 127.0.0.1:
num outl at port
do note
done
-- the identity: a fresh P-256 key, then a self-signed certificate laid out byte by byte in DER and signed by that key
vibe make_identity
hook kcb cf kCFTypeDictionaryKeyCallBacks
hook vcb cf kCFTypeDictionaryValueCallBacks
hook acb cf kCFTypeArrayCallBacks
set at 0
pack kbits at 256
hook fn cf CFNumberCreate
ring fn numv.0 0 3 kbits
hook fn lc memcpy
hook sym sec kSecAttrKeyType
ring fn r keys.0 *sym.0 8
hook sym sec kSecAttrKeySizeInBits
ring fn r keys.8 *sym.0 8
hook sym sec kSecAttrKeyTypeECSECPrimeRandom
ring fn r vals.0 *sym.0 8
aim vals.8 *numv.0
hook fn cf CFDictionaryCreate
ring fn kparams.0 0 keys vals 2 *kcb.0 *vcb.0
hook fn sec SecKeyCreateRandomKey
ring fn priv.0 *kparams.0 0
unpack t priv 0
if t = 0 bad_key
hook fn sec SecKeyCopyPublicKey
ring fn pubk.0 *priv.0
hook fn sec SecKeyCopyExternalRepresentation
ring fn data.0 *pubk.0 0
hook fn cf CFDataGetBytePtr
ring fn bp.0 *data.0
set at 0
push tbs at 0x30
push tbs at 0x81
push tbs at 185
push tbs at 0xA0
push tbs at 3
push tbs at 2
push tbs at 1
push tbs at 2
push tbs at 2
push tbs at 1
push tbs at 1
do der_alg
do der_name
push tbs at 0x30
push tbs at 30
push tbs at 0x17
push tbs at 13
ink tbs at 260101000000Z
push tbs at 0x17
push tbs at 13
ink tbs at 361231235959Z
do der_name
push tbs at 0x30
push tbs at 0x59
push tbs at 0x30
push tbs at 0x13
push tbs at 6
push tbs at 7
push tbs at 0x2A
push tbs at 0x86
push tbs at 0x48
push tbs at 0xCE
push tbs at 0x3D
push tbs at 2
push tbs at 1
push tbs at 6
push tbs at 8
push tbs at 0x2A
push tbs at 0x86
push tbs at 0x48
push tbs at 0xCE
push tbs at 0x3D
push tbs at 3
push tbs at 1
push tbs at 7
push tbs at 3
push tbs at 0x42
push tbs at 0
hook fn lc memcpy
ring fn r tbs.123 *bp.0 65
set at 188
hook fn cf CFDataCreate
ring fn tbsd.0 0 tbs 188
hook sym sec kSecKeyAlgorithmECDSASignatureMessageX962SHA256
hook fn lc memcpy
ring fn r vtmp.0 *sym.0 8
hook fn sec SecKeyCreateSignature
ring fn sigd.0 *priv.0 *vtmp.0 *tbsd.0 0
hook fn cf CFDataGetLength
ring fn n *sigd.0
hook fn cf CFDataGetBytePtr
ring fn bp.0 *sigd.0
set u n
add u 203
set at 0
push der at 0x30
push der at 0x82
set t u
shr t 8
push der at t
set t u
and t 255
push der at t
copy der at tbs 0 188
push der at 0x30
push der at 0x0A
push der at 6
push der at 8
push der at 0x2A
push der at 0x86
push der at 0x48
push der at 0xCE
push der at 0x3D
push der at 4
push der at 3
push der at 2
push der at 3
set t n
add t 1
push der at t
push der at 0
set k at
hook fn lc memcpy
ring fn r der.207 *bp.0 n
add k n
hook fn cf CFDataCreate
ring fn certd.0 0 der k
hook fn sec SecCertificateCreateWithData
ring fn cert.0 0 *certd.0
unpack t cert 0
if t = 0 bad_cert
hook fn sec SecIdentityCreate
ring fn ident.0 0 *cert.0 *priv.0
unpack t ident 0
if t = 0 bad_cert
done
vibe der_alg
push tbs at 0x30
push tbs at 0x0A
push tbs at 6
push tbs at 8
push tbs at 0x2A
push tbs at 0x86
push tbs at 0x48
push tbs at 0xCE
push tbs at 0x3D
push tbs at 4
push tbs at 3
push tbs at 2
done
vibe der_name
push tbs at 0x30
push tbs at 0x13
push tbs at 0x31
push tbs at 0x11
push tbs at 0x30
push tbs at 0x0F
push tbs at 6
push tbs at 3
push tbs at 0x55
push tbs at 4
push tbs at 3
push tbs at 0x0C
push tbs at 8
ink tbs at yap-chat
done
vibe try_accept
hook fn lc accept
unpack r lsock 0
ring fn t r 0 0
if t = 0xFFFFFFFF ta_end
set at 0
pack csock at t
hook fn lc fcntl
ring fn r t 4 ... 0
hook fn cf CFStreamCreatePairWithSocket
unpack t csock 0
ring fn r 0 t rs ws
do secure_streams
set at 0
ink outl at * a guest joined, TLS on
do note
vibe ta_end
done
vibe start_join
hook kcb cf kCFTypeDictionaryKeyCallBacks
hook vcb cf kCFTypeDictionaryValueCallBacks
set at 0
ink text at 127.0.0.1\0
do cfstr
ring fn r host.0 vtmp.0 8
hook fn cf CFStreamCreatePairWithSocketToHost
ring fn r 0 *host.0 port rs ws
hook sym cfn kCFStreamSSLValidatesCertificateChain
hook fn lc memcpy
ring fn r keys.0 *sym.0 8
hook sym cf kCFBooleanFalse
ring fn r vals.0 *sym.0 8
hook fn cf CFDictionaryCreate
ring fn ssl.0 0 keys vals 1 *kcb.0 *vcb.0
do secure_streams
set at 0
ink outl at * connected to 127.0.0.1:
num outl at port
ink outl at \s with TLS
do note
done
vibe secure_streams
hook sym cfn kCFStreamPropertySSLSettings
hook fn lc memcpy
ring fn r vtmp.0 *sym.0 8
hook fn cf CFReadStreamSetProperty
ring fn r *rs.0 *vtmp.0 *ssl.0
hook fn cf CFWriteStreamSetProperty
ring fn r *ws.0 *vtmp.0 *ssl.0
hook fn cf CFReadStreamOpen
ring fn r *rs.0
hook fn cf CFWriteStreamOpen
ring fn r *ws.0
set live 1
done
-- reading: take whatever bytes have arrived and cut them into lines
vibe pump
hook fn cf CFReadStreamHasBytesAvailable
ring fn t *rs.0
if t = 0 pu_end
hook fn cf CFReadStreamRead
ring fn n *rs.0 rbuf 1024
if n = 0xFFFFFFFF pu_gone
if n = 0 pu_gone
set i 0
vibe pu_byte
if i >= n pump
grab t rbuf i
add i 1
if t = 10 pu_line
if nin >= 250 pu_byte
drop inbuf nin t
add nin 1
slide pu_byte
vibe pu_line
set at 0
copy outl at inbuf 0 nin
set nin 0
do add_line
slide pu_byte
vibe pu_gone
set live 0
set at 0
ink outl at * the other side left
do note
vibe pu_end
done
-- typing: letters go into the input line, Return sends "name: text" over TLS and shows it here too
vibe key
if ex = 13 send
if ex = 127 backspace
if ex < 32 loop
if ex > 126 loop
if ntyped >= 60 loop
drop typed ntyped ex
add ntyped 1
set dirty 1
slide loop
vibe backspace
if ntyped = 0 loop
sub ntyped 1
set dirty 1
slide loop
vibe send
if ntyped = 0 loop
set at 0
copy outl at me 0 melen
ink outl at :\s
copy outl at typed 0 ntyped
set ntyped 0
do add_line
if live = 0 loop
push outl at 10
hook fn cf CFWriteStreamWrite
ring fn r *ws.0 outl at
slide loop
vibe note
do add_line
done
vibe note_start
set at 0
ink outl at * yap chat as\s
copy outl at me 0 melen
do add_line
done
-- the log keeps the last 32 lines, 128 bytes each
vibe add_line
if at <= 120 al_fit
set at 120
vibe al_fit
if nlines < 32 al_room
set i 0
set t 0
copy lines t lines 128 3968
set i 1
vibe al_shift
if i >= 32 al_shifted
grab t llen i
set u i
sub u 1
drop llen u t
add i 1
slide al_shift
vibe al_shifted
set nlines 31
vibe al_room
set t nlines
mul t 128
copy lines t outl 0 at
drop llen nlines at
add nlines 1
set dirty 1
done
vibe draw
set ui_x 0
set ui_y 0
set ui_wd 620
set ui_ht 480
set ui_c 0x2E1E1E
do ui_rect
set ui_ht 44
set ui_c 0x251818
do ui_rect
set ui_x 16
set ui_y 13
set ui_c 0xF4D6CD
set ui_len 0
ink ui_str ui_len yap chat -\s
copy ui_str ui_len me 0 melen
if ishost = 0 dr_g
ink ui_str ui_len \s(host)
slide dr_h
vibe dr_g
ink ui_str ui_len \s(guest)
vibe dr_h
do ui_text
set ui_x 470
set ui_c 0x8B8BF3
set ui_len 0
if live = 0 dr_wait
set ui_c 0xA1E3A6
ink ui_str ui_len TLS live
slide dr_st
vibe dr_wait
ink ui_str ui_len waiting
vibe dr_st
do ui_text
set k 0
set j 0
if nlines <= 20 dr_lines
set k nlines
sub k 20
vibe dr_lines
if k >= nlines dr_input
set ui_x 16
set ui_y j
mul ui_y 19
add ui_y 56
set t k
mul t 128
grab ui_len llen k
set at 0
copy ui_str at lines t ui_len
set ui_c 0xF4D6CD
grab t ui_str 0
if t != '* dr_other
set ui_c 0xC8ADA6
vibe dr_other
do ui_text
add k 1
add j 1
slide dr_lines
vibe dr_input
set ui_x 12
set ui_y 432
set ui_wd 596
set ui_ht 36
set ui_c 0x443231
do ui_rect
set ui_x 24
set ui_y 441
set ui_c 0xF4D6CD
set ui_len 0
ink ui_str ui_len >\s
copy ui_str ui_len typed 0 ntyped
push ui_str ui_len '_
do ui_text
done
vibe cant_listen
yap yap chat: cannot listen on that port
dip 2
vibe bad_key
yap yap chat: the Security framework made no key
dip 3
vibe bad_cert
yap yap chat: the certificate was refused
dip 4
