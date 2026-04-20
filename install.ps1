# Ultimate Claude Code config installer for Windows 11.
# Idempotent — safe to re-run. Run from a normal PowerShell prompt (admin only needed for winget installs).

[CmdletBinding()]
param(
    [switch]$SkipToolchain
)

$ErrorActionPreference = 'Stop'

$bundleDir = $PSScriptRoot
$claudeDir = Join-Path $env:USERPROFILE '.claude'

Write-Host "==> Installing ultimate Claude Code config to $claudeDir"

# 1. Backup existing config
if ((Test-Path $claudeDir) -and -not (Test-Path "$claudeDir.installed-stamp")) {
    $ts = Get-Date -Format 'yyyyMMdd-HHmmss'
    $backup = "$claudeDir.backup-$ts"
    Write-Host "==> Backing up existing config to $backup"
    Copy-Item -Path $claudeDir -Destination $backup -Recurse -Force
}

# 2. Create directories
foreach ($sub in '', 'agents', 'commands', 'hooks', 'rules') {
    New-Item -ItemType Directory -Force -Path (Join-Path $claudeDir $sub) | Out-Null
}

# 3. Copy config files
Write-Host "==> Copying CLAUDE.md, settings.json, rules"
Copy-Item "$bundleDir\claude\CLAUDE.md"              "$claudeDir\CLAUDE.md"             -Force
Copy-Item "$bundleDir\claude\settings.json"          "$claudeDir\settings.json"         -Force
Copy-Item "$bundleDir\claude\expected-plugins.json"  "$claudeDir\expected-plugins.json" -Force
Copy-Item "$bundleDir\claude\rules\*"                "$claudeDir\rules\"                -Recurse -Force

Write-Host "==> Copying agents"
Copy-Item "$bundleDir\claude\agents\*"   "$claudeDir\agents\"   -Recurse -Force

Write-Host "==> Copying commands"
Copy-Item "$bundleDir\claude\commands\*" "$claudeDir\commands\" -Recurse -Force

Write-Host "==> Copying hooks"
Copy-Item "$bundleDir\claude\hooks\*"    "$claudeDir\hooks\"    -Recurse -Force

# 4. Bootstrap toolchain
if (-not $SkipToolchain) {
    Write-Host "==> Bootstrapping Windows toolchain"
    & "$bundleDir\setup-windows.ps1"
}

# 5. Plugins (interactive — document, don't force)
Write-Host ""
Write-Host "==> Plugins to install (run /plugin in the Claude desktop app):"
Write-Host "    superpowers, vercel, expo, ui-ux-pro-max, skill-creator, agent-sdk-dev, context7"
Write-Host "    The /optimize command in Claude verifies which are present."

# 6. Schedule weekly auto-update via Task Scheduler
$taskName = 'Claude-Plugin-Update'
$existing = Get-ScheduledTask -TaskName $taskName -ErrorAction SilentlyContinue
if (-not $existing) {
    Write-Host "==> Registering weekly plugin auto-update task"
    $logPath = Join-Path $env:USERPROFILE '.claude\auto-update.log'
    $action = New-ScheduledTaskAction -Execute 'powershell.exe' -Argument "-NoProfile -WindowStyle Hidden -Command `"claude plugin update --all *>> '$logPath'`""
    $trigger = New-ScheduledTaskTrigger -Weekly -DaysOfWeek Sunday -At '3am'
    $settings = New-ScheduledTaskSettingsSet -StartWhenAvailable -RunOnlyIfNetworkAvailable -AllowStartIfOnBatteries
    try {
        Register-ScheduledTask -TaskName $taskName -Action $action -Trigger $trigger -Settings $settings -Description 'Auto-update Claude Code plugins weekly' | Out-Null
        Write-Host "    Scheduled: every Sunday 3am"
    } catch {
        Write-Host "    (Could not register scheduled task — non-fatal. Run update.ps1 manually.)" -ForegroundColor Yellow
    }
}

# 7. Project workspace
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\Projects"        | Out-Null
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\Documents\School" | Out-Null

# 8. Install stamp
Set-Content -Path "$claudeDir.installed-stamp" -Value (Get-Date -Format 'o') -Force

Write-Host ""
Write-Host "=========================================="
Write-Host "  Install complete."
Write-Host "=========================================="
Write-Host ""
Write-Host "  Open the Claude desktop app and run:    /optimize"
Write-Host "  Read the welcome guide:                 notepad $bundleDir\WELCOME.md"
Write-Host "  Try your first command:                 /start-project a personal portfolio site"
Write-Host ""
