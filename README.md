# dotfiles

## Claude Code

### Setup

<https://code.claude.com/docs/en/quickstart#step-1-install-claude-code>

The following environment variables are required in your shell profile to route traffic through OpenRouter.

> Note: Set your OPENROUTER_API_KEY before running Claude CLI commands.

#### Powershell Setup

``` powershell
$env:OPENROUTER_API_KEY = "THE API KEY"
$env:ANTHROPIC_AUTH_TOKEN = $env:OPENROUTER_API_KEY
```

#### Bash / Zsh Setup

``` shell
export OPENROUTER_API_KEY="your_openrouter_api_key_here"
export ANTHROPIC_AUTH_TOKEN="$OPENROUTER_API_KEY"
```

### Plugins

- Caveman

``` powershell
claude plugin marketplace add JuliusBrussee/caveman
claude plugin install caveman@caveman
```

## OpenCode
