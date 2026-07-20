@echo off
rem One-time cleanup after the ASCII-rename fix:
rem  - removes the old "Gamma Lines" folder (replaced by GammaLines)
rem  - removes the corrupted Br??.dat files with non-ASCII names
rem    in the BrSigmavzL* folders (replaced by Brnunu.dat)
cd /d "%~dp0"
if not exist "GammaLines" (
  echo This script must be run from the python-dark-matter folder. Nothing done.
  pause
  exit /b 1
)
powershell -NoProfile -Command "Get-ChildItem -Recurse -File | Where-Object { $_.Name -match '[^\x00-\x7F]' } | Remove-Item -Force; if (Test-Path -LiteralPath 'Gamma Lines') { Remove-Item -LiteralPath 'Gamma Lines' -Recurse -Force }"
echo Old files removed. You can delete this script now.
pause
