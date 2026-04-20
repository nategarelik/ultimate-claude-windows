# Manual one-shot updater. Auto-update also runs weekly via Task Scheduler.
$ErrorActionPreference = 'Continue'

Write-Host "==> Updating Claude Code itself"
if (Get-Command claude -ErrorAction SilentlyContinue) {
    claude --version
    npm install -g @anthropic-ai/claude-code 2>&1 | Out-Null
}

Write-Host "==> Updating plugins"
claude plugin update --all 2>&1 | Out-Null

Write-Host "==> Updating winget packages"
winget upgrade --all --silent --accept-package-agreements --accept-source-agreements 2>&1 | Out-Null

Write-Host "==> Updating global npm tools"
npm update -g 2>&1 | Out-Null

Write-Host "==> Done. Run /optimize in Claude to verify."
