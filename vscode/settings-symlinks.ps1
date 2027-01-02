# Creating a symbolic link needs admin rights on Windows, but not on macOS
if (-not $IsMacOS) {
    $currentUser = [Security.Principal.WindowsIdentity]::GetCurrent()
    $isAdmin = (New-Object Security.Principal.WindowsPrincipal $currentUser).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

    if (-not $isAdmin) {
        Start-Process powershell.exe -ArgumentList "-File `"$PSCommandPath`"" -Verb RunAs
        exit
    }
}

# Determine paths based on operating system
if ($IsMacOS) {
    $sourceFile = "$HOME/dotfiles/vscode/settings.json"
    $targetFile = "$HOME/Library/Application Support/Code/User/settings.json"
} else {
    $sourceFile = "$HOME\dotfiles\vscode\settings.json"
    $targetFile = "$env:APPDATA\Code\User\settings.json"
}

# Ensure the parent target directory exists
$targetDir = Split-Path -Path $targetFile -Parent
if (-not (Test-Path -Path $targetDir)) {
    New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
}

# Remove existing target file or link to avoid conflicts
if (Test-Path -Path $targetFile) {
    Remove-Item -Path $targetFile -Force               
}

# Create the symbolic link
New-Item -ItemType SymbolicLink -Path $targetFile  -Value $sourceFile -Force