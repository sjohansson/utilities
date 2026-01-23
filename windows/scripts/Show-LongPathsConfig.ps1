# Show current long path and file names config in
# Windows 11 registry and git global config

Write-Host "`n$("="*80)" -ForegroundColor Cyan
Write-Host "    Long path support configuration shown for Windows Registry and Git." -ForegroundColor Cyan
Write-Host "$("="*80)`n" -ForegroundColor Cyan

# Show long paths config in Windows Registry
$regPath = "HKLM:\SYSTEM\CurrentControlSet\Control\FileSystem"
try {
    $longPathsEnabled = Get-ItemPropertyValue -Path $regPath -Name "LongPathsEnabled" -ErrorAction Stop
    if ($longPathsEnabled -eq 1) {
        Write-Host "Windows LongPathsEnabled: Enabled" -ForegroundColor Green
    } else {
        Write-Host "Windows LongPathsEnabled: Disabled" -ForegroundColor Yellow
    }
} catch {
    Write-Host "Windows LongPathsEnabled: not set" -ForegroundColor Cyan
}


# Show long paths config in Git global config
# if config not set, this will return nothing
$gitLongPaths = git config --global core.longpaths
if ($gitLongPaths) {
    Write-Host "Git core.longpaths: $gitLongPaths" -ForegroundColor Green
} else {
    Write-Host "Git core.longpaths: not set" -ForegroundColor Cyan
}

Write-Host "`n$("="*80)`n" -ForegroundColor Cyan
