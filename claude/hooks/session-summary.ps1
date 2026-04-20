# End-of-session summary log — appends to ~/.claude/session-log.md
$ErrorActionPreference = 'SilentlyContinue'

$log = Join-Path $env:USERPROFILE '.claude\session-log.md'
New-Item -ItemType Directory -Force -Path (Split-Path -Parent $log) | Out-Null

$cwd = Split-Path -Leaf (Get-Location).Path
$entry = @("## $(Get-Date -Format 'yyyy-MM-dd HH:mm') — $cwd")

if (git rev-parse --is-inside-work-tree 2>$null) {
    $changed = (git status --short | Measure-Object -Line).Lines
    $branch = git branch --show-current
    $entry += "- branch: $branch"
    $entry += "- changed files: $changed"
}
$entry += ""

Add-Content -Path $log -Value $entry -Encoding UTF8
exit 0
