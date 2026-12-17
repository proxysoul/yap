#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
name=$1
exe=$2
seconds=$3
keys=${4:-}
arguments=${5:-}
fps=${FPS:-12}
host=${YAP_WIN:?set YAP_WIN to the Windows machine, like you@pc}
home=${YAP_WIN_HOME:?set YAP_WIN_HOME to the Windows home folder, like C:/Users/you}
dir=$home/yap/win
dest=${DEST:-$dir}
wdir=$(printf '%s' "$dir" | sed 's#/#\\#g')
wdest=$(printf '%s' "$dest" | sed 's#/#\\#g')
w() { ssh ${YAP_SSH_OPTS:-} -o ConnectTimeout=10 -o LogLevel=ERROR "$host" "$@"; }
c() { scp -q ${YAP_SSH_OPTS:-} -o LogLevel=ERROR "$@"; }
w "New-Item -ItemType Directory -Force $dir | Out-Null; Remove-Item -Recurse -Force $dir/$name -ErrorAction SilentlyContinue; exit 0"
run="$(mktemp -d)"
printf '& "%s\\winrun.ps1" -exe "%s\\%s" -out "%s\\%s" -seconds %s -fps %s -keys "%s" -arguments "%s"\r\n' "$wdir" "$wdest" "$(basename "$exe")" "$wdir" "$name" "$seconds" "$fps" "$keys" "$arguments" > "$run/run-$name.ps1"
c tests/winrun.ps1 tests/hidden.vbs "$run/run-$name.ps1" "$host:$dir/"
c "$exe" "$host:$dest/"
w "schtasks /create /tn yaprun /tr \"wscript.exe $wdir\\hidden.vbs $wdir\\run-$name.ps1\" /sc once /st 23:59 /it /f | Out-Null; schtasks /run /tn yaprun | Out-Null; \$t=0; while (-not (Test-Path $dir/$name/meta.txt) -and \$t -lt ($seconds + 60)) { Start-Sleep 1; \$t++ }; schtasks /delete /tn yaprun /f | Out-Null; Get-Content $dir/$name/meta.txt"
mkdir -p ".play/win/$name"
rm -f ".play/win/$name"/*
c -r "$host:$dir/$name/*" ".play/win/$name/"
rm -rf "$run"
