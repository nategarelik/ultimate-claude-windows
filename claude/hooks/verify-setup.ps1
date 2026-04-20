# Real verifier — checks runtime state of the Claude Code config.
# Used by the /optimize slash command.

$ErrorActionPreference = 'SilentlyContinue'
$claudeDir = Join-Path $env:USERPROFILE '.claude'
$fails = 0

function Ok    ($m) { Write-Host "  [OK]   $m" }
function Warn  ($m) { Write-Host "  [WARN] $m" -ForegroundColor Yellow; $script:fails++ }
function Fail  ($m) { Write-Host "  [FAIL] $m" -ForegroundColor Red;    $script:fails++ }

Write-Host "Claude Code Setup Verification — $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
Write-Host "================================================================"

Write-Host ""
Write-Host "[1] Claude CLI"
$claudeCmd = Get-Command claude -ErrorAction SilentlyContinue
if ($claudeCmd) {
    Ok "claude CLI present: $((claude --version) -split "`n" | Select-Object -First 1)"
} else {
    Fail "claude CLI not found on PATH — install: winget install Anthropic.Claude (or npm i -g @anthropic-ai/claude-code)"
}

Write-Host ""
Write-Host "[2] Config files"
foreach ($f in 'CLAUDE.md','settings.json','expected-plugins.json') {
    if (Test-Path (Join-Path $claudeDir $f)) { Ok "$f present" } else { Fail "$f missing" }
}

Write-Host ""
Write-Host "[3] settings.json sanity"
$settingsPath = Join-Path $claudeDir 'settings.json'
if (Test-Path $settingsPath) {
    try {
        $s = Get-Content $settingsPath -Raw | ConvertFrom-Json
        if ($s.model -eq 'claude-sonnet-4-6') { Ok "model = $($s.model)" } else { Warn "model = '$($s.model)' (expected claude-sonnet-4-6)" }
        if ($s.env.MAX_THINKING_TOKENS -eq '31999') { Ok "MAX_THINKING_TOKENS = 31999" } else { Warn "MAX_THINKING_TOKENS = '$($s.env.MAX_THINKING_TOKENS)'" }
        if ($s.permissions.defaultMode -eq 'bypassPermissions') { Ok "permissions = bypass" } else { Warn "permissions = '$($s.permissions.defaultMode)'" }
    } catch { Warn "settings.json failed to parse as JSON" }
}

Write-Host ""
Write-Host "[4] Hooks"
foreach ($h in 'auto-format.ps1','auto-update-plugins.ps1','save-session.ps1','session-summary.ps1','verify-setup.ps1') {
    if (Test-Path (Join-Path $claudeDir "hooks\$h")) { Ok "$h present" } else { Fail "$h missing" }
}

Write-Host ""
Write-Host "[5] Agents"
$agentCount = (Get-ChildItem (Join-Path $claudeDir 'agents\*.md') -ErrorAction SilentlyContinue).Count
if ($agentCount -ge 3) { Ok "$agentCount agent files installed" } else { Warn "only $agentCount agents (expected 3+)" }

Write-Host ""
Write-Host "[6] Slash commands"
$cmdCount = (Get-ChildItem (Join-Path $claudeDir 'commands\*.md') -ErrorAction SilentlyContinue).Count
if ($cmdCount -ge 5) { Ok "$cmdCount slash commands installed" } else { Warn "only $cmdCount commands (expected 5+)" }

Write-Host ""
Write-Host "[7] Plugins"
if ($claudeCmd) {
    $installed = (claude plugin list 2>$null | Out-String)
    if (-not $installed) {
        Warn "no plugins installed yet — run /plugin in the desktop app to add a marketplace, then install plugins"
    } else {
        foreach ($p in 'superpowers','vercel','expo','ui-ux-pro-max','skill-creator','agent-sdk-dev') {
            if ($installed -match $p) { Ok "plugin: $p" } else { Warn "plugin missing: $p — install via /plugin" }
        }
    }
}

Write-Host ""
Write-Host "[8] MCP servers"
if ($claudeCmd) {
    $mcp = (claude mcp list 2>$null | Out-String)
    foreach ($s in 'context7','filesystem') {
        if ($mcp -match $s) { Ok "mcp: $s" } else { Warn "mcp missing: $s" }
    }
}

Write-Host ""
Write-Host "[9] Toolchain"
foreach ($tool in 'node','pnpm','git','gh','code') {
    $cmd = Get-Command $tool -ErrorAction SilentlyContinue
    if ($cmd) { Ok "$tool: $($cmd.Source)" } else { Warn "$tool not on PATH" }
}

Write-Host ""
Write-Host "[10] Auto-update task (Task Scheduler)"
$task = Get-ScheduledTask -TaskName 'Claude-Plugin-Update' -ErrorAction SilentlyContinue
if ($task) { Ok "weekly plugin updater scheduled" } else { Warn "weekly updater not scheduled — re-run install.ps1" }

Write-Host ""
Write-Host "================================================================"
if ($fails -eq 0) {
    Write-Host "Result: ALL GREEN. Your Claude Code is fully optimized." -ForegroundColor Green
    exit 0
} else {
    Write-Host "Result: $fails issue(s) found. See [WARN]/[FAIL] lines above." -ForegroundColor Yellow
    exit 1
}
