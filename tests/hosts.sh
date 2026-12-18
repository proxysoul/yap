#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
work=.play/hosts
rm -rf "$work"
mkdir -p "$work/src/tests" "$work/src/games" proof/hosts
cp yap yap-linux yap-linux-arm64 yap.exe yap.yap apple.yap debug.yap hello.yap prove.sh prove.ps1 "$work/src/"
cp tests/words.yap tests/files.yap tests/endmark.yap tests/beep.yap tests/squad.yap tests/sugar.yap tests/sugar.out tests/rules.yap tests/rules.out tests/instead.yap tests/instead.out tests/formula.yap tests/formula.out tests/tables.yap tests/tables.out "$work/src/tests/"
cp games/snake.yap games/piano.yap "$work/src/games/"
host() {
  name=$1
  shift
  rm -rf "$work/$name"
  cp -R "$work/src" "$work/$name"
  "$@" > "proof/hosts/$name.log" 2>&1 || true
  echo "== $name: $(grep -c '^pass' "proof/hosts/$name.log") passed, $(grep -c '^FAIL' "proof/hosts/$name.log") failed"
  grep '^FAIL' "proof/hosts/$name.log" || true
}
host macos-arm64 sh "$work/macos-arm64/prove.sh"
if command -v container >/dev/null; then
  host linux-arm64 container run --rm --read-only -v "$(pwd)/$work/linux-arm64:/w" -w /w docker.io/library/alpine:latest sh -c 'mkdir -p .tmp && uname -srm && TMPDIR=/w/.tmp sh prove.sh'
  host linux-x64-rosetta container run --rm --arch amd64 --read-only -v "$(pwd)/$work/linux-x64-rosetta:/w" -w /w docker.io/library/alpine:latest sh -c 'mkdir -p .tmp && uname -srm && TMPDIR=/w/.tmp sh prove.sh'
fi
if [ -n "${YAP_WIN:-}" ]; then
  home=${YAP_WIN_HOME:?set YAP_WIN_HOME to the Windows home folder, like C:/Users/you}
  wsl=/mnt/$(printf %s "$home" | cut -c1 | tr A-Z a-z)$(printf %s "$home" | cut -c3-)
  w() { ssh ${YAP_SSH_OPTS:-} -o ConnectTimeout=10 -o LogLevel=ERROR "$YAP_WIN" "$@"; }
  w "Remove-Item -Recurse -Force $home/yap/hosts -ErrorAction SilentlyContinue; New-Item -ItemType Directory -Force $home/yap/hosts | Out-Null"
  scp -r -q ${YAP_SSH_OPTS:-} -o LogLevel=ERROR "$work"/src/* "$YAP_WIN:$home/yap/hosts/"
  host linux-x64-wsl w "wsl.exe -d Ubuntu -- bash -c \"rm -rf ~/yap-hosts && cp -r $wsl/yap/hosts ~/yap-hosts && cd ~/yap-hosts && chmod +x yap-linux yap-linux-arm64 && uname -srm && sh prove.sh\""
  host windows-x64 w "cd $home/yap/hosts; [Environment]::OSVersion.VersionString; powershell -NoProfile -ExecutionPolicy Bypass -File prove.ps1"
fi
python3 tests/hosts_table.py
