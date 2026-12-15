# Runs the tigr_single_instance tests on Windows x64, with tigr_win32 checked out next to this repository:
#   powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_tests.ps1 [-Daomai <daomai.exe>]
param([string]$Daomai = 'daomai')
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root
$win32 = Join-Path (Split-Path -Parent $root) 'tigr_win32'
if (-not (Test-Path $win32)) { Write-Host "FAILED: dependency not found: $win32"; exit 1 }
& $Daomai run --path . --path single_instance/windows --path $win32 tests/test_single_instance.tg
if ($LASTEXITCODE -ne 0) { Write-Host "FAILED (exit $LASTEXITCODE)"; exit 1 }
Write-Host 'tigr_single_instance: all tests passed'
exit 0