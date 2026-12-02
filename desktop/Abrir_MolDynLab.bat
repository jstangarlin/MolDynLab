@echo off
setlocal
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0MolDynLab-Desktop.ps1" -Open
if errorlevel 1 pause
endlocal
