param([string]$exe,[string]$out,[double]$seconds=10,[int]$fps=12,[string]$keys="",[string]$arguments="")
Add-Type -AssemblyName System.Drawing,System.Windows.Forms
Add-Type @"
using System;using System.Text;using System.Runtime.InteropServices;
public class U{public delegate bool P(IntPtr h,IntPtr l);
[DllImport("user32.dll")] public static extern bool EnumWindows(P p,IntPtr l);
[DllImport("user32.dll")] public static extern int GetWindowTextA(IntPtr h,StringBuilder s,int n);
[DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr h,out uint pid);
[DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr h);
[StructLayout(LayoutKind.Sequential)] public struct R{public int l,t,r,b;}
[DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h,out R r);
[DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h,int c);
[DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
[DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr h,IntPtr a,int x,int y,int w,int hh,uint f);
[DllImport("user32.dll")] public static extern void keybd_event(byte vk,byte sc,uint f,UIntPtr e);
[DllImport("user32.dll")] public static extern uint MapVirtualKey(uint c,uint t);
[DllImport("user32.dll")] public static extern IntPtr GetForegroundWindow();
[DllImport("user32.dll")] public static extern bool PostMessageA(IntPtr h,uint m,IntPtr w,IntPtr l);}
"@
New-Item -ItemType Directory -Force $out | Out-Null
Remove-Item "$out\*" -ErrorAction SilentlyContinue
$start = @{ FilePath = $exe; WorkingDirectory = (Split-Path $exe); WindowStyle = "Minimized"; PassThru = $true }
if ($arguments) { $start.ArgumentList = $arguments }
Get-Process | Where-Object { $_.ProcessName -like "win-*" } | Stop-Process -Force -ErrorAction SilentlyContinue
$p = Start-Process @start
$h = [IntPtr]::Zero
$title = ""
$watch = [Diagnostics.Stopwatch]::StartNew()
while ($h -eq [IntPtr]::Zero -and $watch.Elapsed.TotalSeconds -lt 20) {
  Start-Sleep -Milliseconds 100
  [U]::EnumWindows({ param($w, $l)
    $id = 0; [void][U]::GetWindowThreadProcessId($w, [ref]$id)
    if ($id -eq $p.Id) {
      $sb = New-Object Text.StringBuilder 256; [void][U]::GetWindowTextA($w, $sb, 256)
      $t = $sb.ToString()
      if ($t -and $t -ne "Default IME" -and $t -ne "MSCTFIME UI" -and -not $t.EndsWith(".exe")) { $script:h = $w; $script:title = $t }
    }
    $true }, [IntPtr]::Zero) | Out-Null
}
$found = $watch.Elapsed.TotalSeconds
[void][U]::ShowWindow($h, 9)
[void][U]::SetWindowPos($h, [IntPtr]::Zero, 1900, 160, 0, 0, 0x0001)
[U]::keybd_event(0x10, 0, 0, [UIntPtr]::Zero)
[U]::keybd_event(0x10, 0, 2, [UIntPtr]::Zero)
[void][U]::SetForegroundWindow($h)
$events = @()
foreach ($e in ($keys -split ";")) { if ($e.Trim()) { $f = $e.Trim() -split " "; $events += ,@([double]$f[0], $f[1], [byte][int]$f[2]) } }
$events = $events | Sort-Object { $_[0] }
$next = 0
$frame = 0
$watch.Restart()
$period = 1.0 / $fps
while ($watch.Elapsed.TotalSeconds -lt $seconds -and -not $p.HasExited) {
  $now = $watch.Elapsed.TotalSeconds
  while ($next -lt $events.Count -and $events[$next][0] -le $now) {
    $vk = $events[$next][2]; $flag = 0; if ($events[$next][1] -eq "u") { $flag = 2 }
    [U]::keybd_event($vk, [byte][U]::MapVirtualKey($vk, 0), $flag, [UIntPtr]::Zero)
    $next++
  }
  $r = New-Object U+R; [void][U]::GetWindowRect($h, [ref]$r)
  $bmp = New-Object Drawing.Bitmap ($r.r - $r.l), ($r.b - $r.t)
  $g = [Drawing.Graphics]::FromImage($bmp)
  $g.CopyFromScreen($r.l, $r.t, 0, 0, $bmp.Size)
  $bmp.Save(("{0}\f{1:D5}.png" -f $out, $frame), [Drawing.Imaging.ImageFormat]::Png)
  $g.Dispose(); $bmp.Dispose()
  $frame++
  $wait = $frame * $period - $watch.Elapsed.TotalSeconds
  if ($wait -gt 0) { Start-Sleep -Milliseconds ([int]($wait * 1000)) }
}
$elapsed = $watch.Elapsed.TotalSeconds
$screen = [Windows.Forms.Screen]::PrimaryScreen.Bounds
$full = New-Object Drawing.Bitmap $screen.Width, $screen.Height
$g = [Drawing.Graphics]::FromImage($full)
$g.CopyFromScreen(0, 0, 0, 0, $full.Size)
$full.Save("$out\desktop.png", [Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $full.Dispose()
$alive = -not $p.HasExited
$fg = [U]::GetForegroundWindow() -eq $h
$r = New-Object U+R; [void][U]::GetWindowRect($h, [ref]$r)
$closed = $false
if ($alive) {
  [void][U]::PostMessageA($h, 0x0010, [IntPtr]::Zero, [IntPtr]::Zero)
  $closed = $p.WaitForExit(5000)
  if (-not $closed) { Stop-Process -Id $p.Id -Force }
}
"exe=$exe pid=$($p.Id) title='$title' window_found_s=$([math]::Round($found,2)) rect=$($r.l),$($r.t),$($r.r),$($r.b) frames=$frame seconds=$([math]::Round($elapsed,2)) foreground=$fg alive_at_end=$alive closed_by_window=$closed keys=$($events.Count)" | Set-Content "$out\meta.txt"
