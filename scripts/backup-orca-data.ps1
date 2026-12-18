# Backs up Orca's data folder. CLOSE ORCA FIRST. Run in PowerShell:
#   powershell -ExecutionPolicy Bypass -File scripts\backup-orca-data.ps1
$ErrorActionPreference = 'Stop'
if (Get-Process -Name 'Orca' -ErrorAction SilentlyContinue) { throw 'Orca is running. Close it completely, then run again.' }
$src = Join-Path $env:APPDATA 'Orca'
if (-not (Test-Path $src)) { throw "Not found: $src" }
$dst = Join-Path $env:USERPROFILE ("Orca-data-backup-" + (Get-Date -Format 'yyyyMMdd-HHmm'))
Copy-Item $src $dst -Recurse
Write-Host "Backed up to $dst" -ForegroundColor Green
Write-Host "To restore: close Orca, delete %APPDATA%\Orca, copy this folder back to %APPDATA%\Orca."
