$ErrorActionPreference = "Continue"
Set-Location $PSScriptRoot
$work = Join-Path ([IO.Path]::GetTempPath()) ("yap-" + [Guid]::NewGuid())
New-Item -ItemType Directory $work | Out-Null
function Pass($t) { "pass  $t" }
function Fail($t) { "FAIL  $t"; Remove-Item -Recurse -Force $work; exit 1 }
function Hash($f) { (Get-FileHash $f -Algorithm SHA256).Hash }
function Sealed($exe, $argv) { $saved = $env:PATH; $env:PATH = ""; & $exe @argv 2>$null | Out-Null; $code = $LASTEXITCODE; $env:PATH = $saved; $code }
if ((Sealed ./yap.exe @("yap.yap", "$work/yap.exe", "windows")) -ne 0) { Fail "yap builds itself with an empty PATH" }
Pass "yap builds itself with an empty PATH"
if ((Hash ./yap.exe) -ne (Hash "$work/yap.exe")) { Fail "the rebuilt yap is byte-identical to the shipped one" }
Pass ("the rebuilt yap is byte-identical to the shipped one: " + (Hash ./yap.exe).Substring(0,16).ToLower())
& "$work/yap.exe" yap.yap "$work/yap2.exe" windows 2>$null | Out-Null
if ((Hash "$work/yap.exe") -ne (Hash "$work/yap2.exe")) { Fail "the rebuilt yap rebuilds itself identically" }
Pass "the rebuilt yap rebuilds itself identically"
foreach ($pair in @(@("mac","yap"), @("linux","yap-linux"), @("linux-arm64","yap-linux-arm64"), @("windows","yap.exe"))) {
  if ((Sealed ./yap.exe @("yap.yap", "$work/cross.$($pair[0])", $pair[0])) -ne 0) { Fail "yap writes the $($pair[0]) yap" }
  if ((Hash "$work/cross.$($pair[0])") -ne (Hash $pair[1])) { Fail "the $($pair[0]) yap written here matches the shipped $($pair[1])" }
}
Pass "this yap writes the macOS, Linux x86-64, Linux arm64 and Windows writers byte for byte as shipped"
foreach ($p in @("hello", "tests/words", "tests/files", "tests/squad")) {
  $n = Split-Path $p -Leaf
  if ((Sealed ./yap.exe @("$p.yap", "$work/$n.exe", "windows")) -ne 0) { Fail "$p.yap builds sealed" }
  Sealed ./yap.exe @("$p.yap", "$work/$n.again.exe", "windows") | Out-Null
  if ((Hash "$work/$n.exe") -ne (Hash "$work/$n.again.exe")) { Fail "$p builds to the same bytes every time" }
  Pass "$($p): sealed build, same bytes twice, $((Get-Item "$work/$n.exe").Length) bytes"
}
$said = (& "$work/hello.exe") -join "`n"
$code = $LASTEXITCODE
if ($said -ne "wassup world`nno cap, these words became raw ARM64 bytes" -or $code -ne 7) { Fail "hello prints its two lines and exits with 7" }
Pass "hello prints its two lines and exits with 7"
& "$work/words.exe" 2>"$work/err" | Out-Null
if ($LASTEXITCODE -ne 70 -or -not ((Get-Content "$work/err" -Raw) -match "yap: out of bounds")) { Fail "an out-of-bounds write is caught" }
Pass "an out-of-bounds write is caught: exit 70, yap: out of bounds"
C:/Windows/System32/cmd.exe /c "`"$work\files.exe`" tests\files.yap > `"$work\files.out`" 2>nul"
if ($LASTEXITCODE -ne 70 -or (Get-Content "$work/files.out" -TotalCount 1) -ne "read 852 bytes, starts tape") { Fail "files reads a file and its last write past a row is caught" }
Pass "files reads its 852-byte source, then its write past a row is caught: exit 70"
$sq = (& "$work/squad.exe") -join "`n"
if ($LASTEXITCODE -ne 0 -or -not ($sq -match "squad 8 tests 0 bad")) { Fail "squads match the same work done one number at a time" }
Pass "squads, four numbers per vector instruction, match the same work done one number at a time: 8 tests, 0 bad"
& ./yap.exe tests/sugar.yap "$work/sugar.exe" windows | Out-Null
if ($LASTEXITCODE -ne 0) { Fail "tests/sugar.yap builds" }
$sg = (& "$work/sugar.exe") -join "`n"
$want = ((Get-Content tests/sugar.out) -join "`n")
if ($sg -ne $want) { Fail "expressions, blocks and print give the output in tests/sugar.out" }
Pass "x = a + b * 2, if/while/for/loop blocks, break, continue, print and names made on first use give tests/sugar.out"
& ./yap.exe tests/rules.yap "$work/rules.exe" windows | Out-Null
if ($LASTEXITCODE -ne 0) { Fail "tests/rules.yap builds" }
$ru = (& "$work/rules.exe") -join "`n"
$want = ((Get-Content tests/rules.out) -join "`n")
if ($ru -ne $want) { Fail "tables, shared values and rules give the output in tests/rules.out" }
Pass "tables, shared values and rules that run at start, every tick and at the end give tests/rules.out"
& ./yap.exe tests/instead.yap "$work/instead.exe" windows | Out-Null
if ($LASTEXITCODE -ne 0) { Fail "tests/instead.yap builds" }
$ins = (& "$work/instead.exe") -join "`n"
$want = ((Get-Content tests/instead.out) -join "`n")
if ($ins -ne $want) { Fail "instead replaces a rule by its head or its name and gives tests/instead.out" }
Pass "instead replaces a rule by what it does or by its name, in the rule's place, and gives tests/instead.out"
& ./yap.exe tests/formula.yap "$work/formula.exe" windows | Out-Null
if ($LASTEXITCODE -ne 0) { Fail "tests/formula.yap builds" }
$fo = (& "$work/formula.exe") -join "`n"
$want = ((Get-Content tests/formula.out) -join "`n")
if ($fo -ne $want) { Fail "formulas shared by rules give tests/formula.out" }
Pass "a formula written once is used by several rules, inside conditions and inside other formulas, and gives tests/formula.out"
& ./yap.exe tests/tables.yap "$work/tables.exe" windows | Out-Null
if ($LASTEXITCODE -ne 0) { Fail "tests/tables.yap builds" }
$tb = (& "$work/tables.exe") -join "`n"
$want = ((Get-Content tests/tables.out) -join "`n")
if ($tb -ne $want) { Fail "rules reading and writing other tables by row give tests/tables.out" }
Pass "rules read and write any row of another table, as cell.heat[i], and give tests/tables.out"
[IO.File]::WriteAllText("$work/past.yap", "row r 4`nstash a`ndrop r 4 1`n")
$msg = (& ./yap.exe "$work/past.yap" "$work/past.exe" windows 2>&1) -join " "
if ($LASTEXITCODE -eq 0 -or -not ($msg -match "past the end")) { Fail "a constant index past the end is refused when building" }
Pass "a constant index past the end is refused when building, before the program ever runs"
& ./yap.exe tests/endmark.yap "$work/endmark.exe" windows 2>$null | Out-Null
Push-Location $work
& ./endmark.exe 2>$null | Out-Null
$nul = $LASTEXITCODE
Pop-Location
if ($nul -ne 70) { Fail "a file name without its end marker is refused" }
Pass "a file name without its end marker is refused: exit 70"
Remove-Item -Recurse -Force $work
"all checks passed on Windows " + $env:PROCESSOR_ARCHITECTURE
