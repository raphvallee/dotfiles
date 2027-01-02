# dotfiles

My config for Claude Code, OpenCode, Codex, VS Code and nano, on Windows and macOS.

The repo must live in `~/dotfiles`. Each app's config path is a symlink into it, so a change made in an app shows up in `git status`.

| In this repo             | Windows                               | macOS                                                   |
| ------------------------ | ------------------------------------- | ------------------------------------------------------- |
| `claude/`                | `~\.claude`                           | `~/.claude`                                             |
| `codex/`                 | `~\.codex`                            | `~/.codex`                                              |
| `opencode/`              | `~\.config\opencode`                  | `~/.config/opencode`                                    |
| `ccstatusline/`          | `~\.config\ccstatusline`              | `~/.config/ccstatusline`                                |
| `nano/.nanorc`           | `~\.nanorc`                           | `~/.nanorc`                                             |
| `vscode/settings.json`   | `%APPDATA%\Code\User\settings.json`   | `~/Library/Application Support/Code/User/settings.json` |

Follow the steps for your system, then [finish the setup](#finish-the-setup).

## Windows

### 1. Turn on Developer Mode

In Windows Settings, search for "Developer Mode" and turn it on. It lets you create symlinks without admin rights.

### 2. Install the apps

```powershell
winget install -e --id Git.Git
winget install -e --id Microsoft.PowerShell
winget install -e --id OpenJS.NodeJS.LTS
winget install -e --id Microsoft.VisualStudioCode
winget install -e --id DEVCOM.JetBrainsMonoNerdFont
```

Open a new **PowerShell 7** window (`pwsh`) and use it for every step below. Windows PowerShell 5.1 needs admin rights to create symlinks.

```powershell
irm https://claude.ai/install.ps1 | iex
npm install -g bun @opencode/cli @openai/codex
```

### 3. Clone the repo

```powershell
git clone -c core.symlinks=true https://github.com/raphvallee/dotfiles.git "$HOME\dotfiles"
```

### 4. Link the configs

Close Claude Code, OpenCode, Codex and VS Code first. Any existing config is renamed to `<name>.bak`.

```powershell
function Add-DotfileLink($Source, $Target) {
    $item = Get-Item $Target -Force -ErrorAction Ignore
    if ($item.LinkType) { $item.Delete() }
    elseif ($item) { Rename-Item $Target "$($item.Name).bak" -ErrorAction Stop }
    New-Item -ItemType Directory -Force (Split-Path $Target) | Out-Null
    New-Item -ItemType SymbolicLink -Path $Target -Target "$HOME\dotfiles\$Source"
}

Add-DotfileLink "claude"               "$HOME\.claude"
Add-DotfileLink "codex"                "$HOME\.codex"
Add-DotfileLink "opencode"             "$HOME\.config\opencode"
Add-DotfileLink "ccstatusline"         "$HOME\.config\ccstatusline"
Add-DotfileLink "nano\.nanorc"         "$HOME\.nanorc"
Add-DotfileLink "vscode\settings.json" "$env:APPDATA\Code\User\settings.json"
```

### 5. Set the environment variables

OpenCode and Codex use OpenRouter. Codex also reads the key through `sh`, which comes with Git but is not on `PATH` by default.

```powershell
[Environment]::SetEnvironmentVariable("OPENROUTER_API_KEY", "your_key_here", "User")

$userPath = [Environment]::GetEnvironmentVariable("Path", "User")
[Environment]::SetEnvironmentVariable("Path", "$userPath;$env:ProgramFiles\Git\bin", "User")
```

Open a new terminal to load them.

### 6. Install the VS Code extensions

> **Warning:** this also uninstalls every extension that is not in `vscode/extensions.txt`.

```powershell
& "$HOME\dotfiles\vscode\install-new-extensions.ps1"
```

## macOS

### 1. Install the apps

Install [Homebrew](https://brew.sh) and follow the "Next steps" it prints, then run:

```shell
brew install git node nano
brew install --cask visual-studio-code font-jetbrains-mono-nerd-font
curl -fsSL https://claude.ai/install.sh | bash
npm install -g bun @opencode/cli @openai/codex
```

### 2. Clone the repo

```shell
git clone https://github.com/raphvallee/dotfiles.git ~/dotfiles
```

### 3. Link the configs

Close Claude Code, OpenCode, Codex and VS Code first. Any existing config is renamed to `<name>.bak`.

```shell
link_dotfile() {
  if [ -L "$2" ]; then
    rm "$2"
  elif [ -e "$2.bak" ]; then
    echo "$2.bak already exists, skipped"
    return 1
  elif [ -e "$2" ]; then
    mv "$2" "$2.bak"
  fi
  mkdir -p "$(dirname "$2")"
  ln -s "$HOME/dotfiles/$1" "$2"
}

link_dotfile claude               "$HOME/.claude"
link_dotfile codex                "$HOME/.codex"
link_dotfile opencode             "$HOME/.config/opencode"
link_dotfile ccstatusline         "$HOME/.config/ccstatusline"
link_dotfile nano/.nanorc         "$HOME/.nanorc"
link_dotfile vscode/settings.json "$HOME/Library/Application Support/Code/User/settings.json"
```

### 4. Set the OpenRouter key

OpenCode and Codex use OpenRouter. Add this line to `~/.zshrc`, then open a new terminal:

```shell
export OPENROUTER_API_KEY="your_key_here"
```

### 5. Install the VS Code extensions

```shell
iconv -f UTF-16 -t UTF-8 ~/dotfiles/vscode/extensions.txt | tr -d '\r' | xargs -n 1 code --install-extension
```

## Finish the setup

Run `claude` and log in, then install the plugins that `claude/settings.json` enables:

```shell
claude plugin marketplace add JuliusBrussee/caveman
claude plugin install caveman@caveman
claude plugin install context7@claude-plugins-official
claude plugin install frontend-design@claude-plugins-official
claude plugin install playwright@claude-plugins-official
```

Check that everything works:

- `claude` shows the custom status line.
- `opencode` and `codex` answer a prompt.
- VS Code uses the JetBrainsMono Nerd Font.

## Update the extension list

After you add or remove a VS Code extension on Windows, save the list and commit it:

```powershell
& "$HOME\dotfiles\vscode\update-extensions-list.ps1"
```
