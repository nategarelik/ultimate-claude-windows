# Windows 11 toolchain bootstrap. Idempotent. Uses winget.
# Most installs do not require admin; some do — winget will prompt as needed.

$ErrorActionPreference = 'Continue'

Write-Host "==> Windows toolchain setup"

# Verify winget exists
if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Host "winget is missing. Install 'App Installer' from the Microsoft Store, then re-run." -ForegroundColor Red
    exit 1
}

function Install-IfMissing($id, $cmdCheck) {
    if ($cmdCheck -and (Get-Command $cmdCheck -ErrorAction SilentlyContinue)) {
        Write-Host "  [skip] $id already installed"
        return
    }
    Write-Host "  [install] $id"
    winget install --id $id -e --silent --accept-package-agreements --accept-source-agreements 2>&1 | Out-Null
}

# Core dev tools
Install-IfMissing 'Git.Git'                       'git'
Install-IfMissing 'GitHub.cli'                    'gh'
Install-IfMissing 'OpenJS.NodeJS.LTS'             'node'
Install-IfMissing 'Python.Python.3.13'            'python'
Install-IfMissing 'astral-sh.uv'                  'uv'
Install-IfMissing 'Microsoft.PowerShell'          'pwsh'
Install-IfMissing 'Microsoft.VisualStudioCode'    'code'
Install-IfMissing 'Microsoft.WindowsTerminal'     $null
Install-IfMissing 'BurntSushi.ripgrep.MSVC'       'rg'
Install-IfMissing 'sharkdp.fd'                    'fd'
Install-IfMissing 'jqlang.jq'                     'jq'
Install-IfMissing 'junegunn.fzf'                  'fzf'

# Refresh PATH for this session
$env:Path = [System.Environment]::GetEnvironmentVariable('Path','Machine') + ';' +
            [System.Environment]::GetEnvironmentVariable('Path','User')

# Node-based global CLIs
if (Get-Command npm -ErrorAction SilentlyContinue) {
    Write-Host "==> Installing global JS tools (pnpm, vercel, expo, claude code)"
    npm install -g pnpm vercel @expo/cli @anthropic-ai/claude-code 2>&1 | Out-Null
}

# Bun (separate installer)
if (-not (Get-Command bun -ErrorAction SilentlyContinue)) {
    Write-Host "==> Installing Bun"
    powershell -NoProfile -Command "irm bun.sh/install.ps1 | iex" 2>&1 | Out-Null
}

# Python tools via uv
if (Get-Command uv -ErrorAction SilentlyContinue) {
    Write-Host "==> Installing Python formatters (ruff, black)"
    uv tool install ruff  2>&1 | Out-Null
    uv tool install black 2>&1 | Out-Null
}

# Git defaults (only if not already configured)
if (-not (git config --global user.name 2>$null)) {
    Write-Host ""
    Write-Host "==> Set your git identity"
    $name  = Read-Host "   Full name"
    $email = Read-Host "   Email"
    git config --global user.name  $name
    git config --global user.email $email
}
git config --global init.defaultBranch main
git config --global pull.rebase false
git config --global core.editor 'code --wait'
git config --global core.autocrlf input

Write-Host "==> Toolchain ready."
