window 320 200 Yap IPC
stash ok
stash at
stash frames
tape path 128
tape cmd 4
tape reply 2048
build games/hood/court.yap .play/ipc ok
if ok = 0 fail
ink path at .play/ipc\0
attach 0 path ok
if ok = 0 fail
drop cmd 0 1
vibe test
exchange 0 cmd 2 reply 2048 ok
if ok = 0 fail
add frames 1
if frames < 5 test
detach 0
unpack at reply 8
if at != 2500 fail
yap IPC OK
dip 0
vibe fail
yap IPC FAILED
dip 1
