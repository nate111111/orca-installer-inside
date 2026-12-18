# Joins the installer parts and checks the official SHA-512. Run in PowerShell from the repo folder:
#   powershell -ExecutionPolicy Bypass -File scripts\join.ps1
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$parts = Get-ChildItem (Join-Path $root 'installer') -Filter 'orca-windows-setup.exe.part*' | Sort-Object Name
if (-not $parts) { throw 'No parts found in installer\' }
$out = Join-Path $root 'orca-windows-setup.exe'
if (Test-Path $out) { Remove-Item $out }
$dst = [System.IO.File]::Create($out)
try {
  foreach ($p in $parts) {
    $src = [System.IO.File]::OpenRead($p.FullName)
    try { $src.CopyTo($dst) } finally { $src.Dispose() }
    Write-Host "joined $($p.Name)"
  }
} finally { $dst.Dispose() }
$expected = 'YdspiqqjyFOm118dpYxHS/Tqvr41KuqBr0nENzrsPd0oQ5bLhrZe51iG567MzMNoZe7jYesY6cGZvgpjj2CpKA=='
$sha = [System.Security.Cryptography.SHA512]::Create()
$fs = [System.IO.File]::OpenRead($out)
try { $actual = [Convert]::ToBase64String($sha.ComputeHash($fs)) } finally { $fs.Dispose() }
if ($actual -eq $expected) { Write-Host "OK: matches Orca's official SHA-512. Installer: $out" -ForegroundColor Green }
else { Remove-Item $out; throw 'CHECKSUM MISMATCH - installer deleted. Do not use it.' }
