@echo off
setlocal
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0MolDynLab-Desktop.ps1" -Install -Open
if errorlevel 1 (
    echo.
    echo Could not install or open MolDynLab.
    pause
)
endlocal
