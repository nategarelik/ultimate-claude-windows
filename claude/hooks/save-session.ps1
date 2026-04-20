# Save lightweight session state before /compact.
$ErrorActionPreference = 'SilentlyContinue'

$projectDir = if ($env:CLAUDE_PROJECT_DIR) { $env:CLAUDE_PROJECT_DIR } else { (Get-Location).Path }
$out = Join-Path $projectDir '.claude\session-state.md'
New-Item -ItemType Directory -Force -Path (Split-Path -Parent $out) | Out-Null

$lines = @(
    "# Session state — saved $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')",
    "",
    "## CWD",
    (Get-Location).Path,
    ""
)

if (git rev-parse --is-inside-work-tree 2>$null) {
    $lines += "## Git status"
    $lines += (git status --short)
    $lines += ""
    $lines += "## Branch"
    $lines += (git branch --show-current)
    $lines += ""
    $lines += "## Last 5 commits"
    $lines += (git log --oneline -5)
}

$lines | Set-Content -Path $out -Encoding UTF8
exit 0
