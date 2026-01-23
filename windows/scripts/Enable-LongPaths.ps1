# Enable long path and file names in Windows 11 registry and git global config
# This script requires administrator privileges to modify the Windows registry.
# Assumes both pwsh and git commands are available

Write-Host "`n$("="*80)" -ForegroundColor Cyan
Write-Host "    Enable long path support configuration for Windows and Git." -ForegroundColor Cyan
Write-Host "$("="*80)`n" -ForegroundColor Cyan

# Check if running as administrator, if not, re-launch with elevation
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host "Requesting administrator privileges..." -ForegroundColor Yellow
    Start-Process pwsh -ArgumentList "-ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

# Enable long paths in Windows Registry
$regPath = "HKLM:\SYSTEM\CurrentControlSet\Control\FileSystem"
Set-ItemProperty -Path $regPath -Name "LongPathsEnabled" -Value 1 -Type DWord

# Enable long paths in Git global config
git config --global core.longpaths true

Write-Host "Long path support enabled for Windows Registry and Git." -ForegroundColor Green
Write-Host "`n$("="*80)`n" -ForegroundColor Cyan

# Show current long path and file names config in Windows 11 registry and git global config
& "$PSScriptRoot\Show-LongPathsConfig.ps1"
