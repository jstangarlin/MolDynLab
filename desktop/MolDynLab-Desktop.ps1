param(
    [switch]$Install,
    [switch]$Open
)

$ErrorActionPreference = 'Stop'
$desktopFolder = $PSScriptRoot

# Supports both a standalone desktop package and the full GitHub source ZIP.
$html = Join-Path $desktopFolder 'MolDynLab.html'
if (-not (Test-Path -LiteralPath $html)) {
    $repoRoot = Split-Path -Parent $desktopFolder
    $html = Join-Path $repoRoot 'app\MolDynLab_v2.0.html'
}
$icon = Join-Path $desktopFolder 'MolDynLab.ico'

if (-not (Test-Path -LiteralPath $html)) {
    Write-Host 'MolDynLab HTML was not found.' -ForegroundColor Red
    Write-Host 'Extract the complete GitHub ZIP, keeping the app and desktop folders together.'
    exit 1
}

$html = (Resolve-Path -LiteralPath $html).Path
$appDirectory = Split-Path -Parent $html

# Search standard installation locations for Edge first, then Chrome.
$programFilesX86 = [Environment]::GetEnvironmentVariable('ProgramFiles(x86)')
$browserPaths = @()
foreach ($base in @($env:ProgramFiles, $programFilesX86, $env:LOCALAPPDATA)) {
    if (-not [string]::IsNullOrWhiteSpace($base)) {
        $browserPaths += Join-Path $base 'Microsoft\Edge\Application\msedge.exe'
        $browserPaths += Join-Path $base 'Google\Chrome\Application\chrome.exe'
    }
}

$browser = $browserPaths |
    Where-Object { Test-Path -LiteralPath $_ } |
    Select-Object -First 1

if (-not $browser) {
    foreach ($commandName in @('msedge.exe', 'chrome.exe')) {
        $command = Get-Command $commandName -ErrorAction SilentlyContinue |
            Select-Object -First 1
        if ($command) {
            $browser = $command.Source
            break
        }
    }
}

if (-not $browser) {
    Write-Host 'Microsoft Edge or Google Chrome was not found.' -ForegroundColor Red
    Write-Host 'Install Microsoft Edge or Google Chrome and run this script again.'
    exit 1
}

$fileUrl = (New-Object System.Uri -ArgumentList $html).AbsoluteUri
$arguments = '--app="' + $fileUrl + '"'

if ($Install) {
    $windowsDesktop = [Environment]::GetFolderPath('Desktop')
    if ([string]::IsNullOrWhiteSpace($windowsDesktop)) {
        throw 'Could not locate the Windows Desktop folder.'
    }

    $shortcutPath = Join-Path $windowsDesktop 'MolDynLab.lnk'
    $shell = New-Object -ComObject WScript.Shell
    $shortcut = $shell.CreateShortcut($shortcutPath)
    $shortcut.TargetPath = $browser
    $shortcut.Arguments = $arguments
    $shortcut.WorkingDirectory = $appDirectory

    if (Test-Path -LiteralPath $icon) {
        $shortcut.IconLocation = "$icon,0"
    }

    $shortcut.Description = 'MolDynLab - Molecular Dynamics Analysis & Visualization'
    $shortcut.Save()
    Write-Host "Desktop shortcut created: $shortcutPath" -ForegroundColor Green
}

if ($Open) {
    Start-Process -FilePath $browser -ArgumentList $arguments -WorkingDirectory $appDirectory
}
