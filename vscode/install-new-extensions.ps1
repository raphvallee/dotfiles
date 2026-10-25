$targetExtensions = Get-Content -Path "$PSScriptRoot\extensions.txt" | 
ForEach-Object { $_.Trim() } | 
Where-Object { $_ -and -not $_.StartsWith("#") }

$installedExtensions = code --list-extensions

# Determine what needs to be uninstalled and installed
$extensionsToUninstall = $installedExtensions | Where-Object { $targetExtensions -notcontains $_ }
$extensionsToInstall = $targetExtensions | Where-Object { $installedExtensions -notcontains $_ }

# Uninstall extensions not present in the file
if ($extensionsToUninstall) {
    Write-Host "The following extensions are going to be uninstalled:" -ForegroundColor Yellow
    foreach ($ext in $extensionsToUninstall) {
        Write-Host "  - $ext"
        code --uninstall-extension $ext
    }
} else {
    Write-Host "No extensions need to be uninstalled." -ForegroundColor DarkGray
}

# Install missing extensions from the file
if ($extensionsToInstall) {
    Write-Host "The following extensions are going to be installed:" -ForegroundColor Green
    foreach ($ext in $extensionsToInstall) {
        Write-Host "  - $ext"
        code --install-extension $ext
    }
} else {
    Write-Host "All target extensions are already installed." -ForegroundColor DarkGray
}

Read-Host "Press any key to exit"