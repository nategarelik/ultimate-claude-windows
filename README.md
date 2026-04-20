# Ultimate Claude Code Config — Windows 11 / Surface Laptop Studio 2

A drop-in `%USERPROFILE%\.claude\` configuration tuned for someone using Claude Code as their everything-AI: project builder, tutor, homework partner, research assistant, and life ops layer.

## Design Goals

1. **Beginner-approachable, expert-capable** — explanations on by default, but capability ceiling stays at expert.
2. **Token-efficient explanations** — lead with the answer, define jargon inline, no preamble padding.
3. **Zero friction** — bypass permissions mode, no blocking prompts, auto-formatting and auto-updates running in the background.
4. **Always optimal** — `/optimize` runs a real PowerShell verifier (not a prompt-as-audit) that checks model, hooks, plugins, MCP servers, and toolchain.
5. **Native Windows** — PowerShell hooks, winget toolchain, Task Scheduler for auto-updates. No WSL, no Git Bash dependency.

## What's In The Box

```
ultimate-windows/
├── README.md                  # This file
├── WELCOME.md                 # First-day quickstart for the user
├── RECIPES.md                 # 30+ copy-paste prompts
├── TROUBLESHOOTING.md         # Self-service fixes (Windows-tweaked)
├── install.ps1                # Idempotent installer
├── setup-windows.ps1          # winget toolchain bootstrap
├── update.ps1                 # Manual update trigger (also runs weekly via Task Scheduler)
└── claude/                    # Becomes %USERPROFILE%\.claude\
    ├── CLAUDE.md              # Global instructions (Windows-aware)
    ├── settings.json          # Model, hooks, permissions, MCP servers (PowerShell-invoked)
    ├── expected-plugins.json  # Canonical plugin list for /optimize verification
    ├── rules/
    │   └── token-economy.md
    ├── agents/
    │   ├── tutor.md
    │   ├── homework-helper.md
    │   └── project-starter.md  # Scaffolds into %USERPROFILE%\Projects\
    ├── commands/
    │   ├── learn-this.md
    │   ├── start-project.md
    │   ├── homework.md
    │   ├── explain.md
    │   └── optimize.md         # Calls verify-setup.ps1
    └── hooks/                  # All PowerShell — no bash dependency
        ├── auto-update-plugins.ps1   # SessionStart, throttled to 24h
        ├── auto-format.ps1           # PostToolUse on Write/Edit/MultiEdit
        ├── save-session.ps1          # PreCompact → .claude\session-state.md
        ├── session-summary.ps1       # Stop → appends to ~\.claude\session-log.md
        └── verify-setup.ps1          # Real shell-based audit run by /optimize
```

## Install

Transfer this folder to the target Windows PC (USB, OneDrive, or `git clone`). Open PowerShell in this folder and run:

```powershell
.\install.ps1
```

If the script is blocked by execution policy:
```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

The installer:
1. Backs up any existing `%USERPROFILE%\.claude\` config
2. Copies all bundled files into `%USERPROFILE%\.claude\`
3. Bootstraps the toolchain via winget (Git, GitHub CLI, Node LTS, Python 3.13, uv, VS Code, Windows Terminal, ripgrep, fd, jq, fzf)
4. Installs global JS CLIs (pnpm, vercel, expo, claude code) and Bun
5. Registers a weekly Task Scheduler job for plugin auto-updates (Sundays 3am)
6. Creates `%USERPROFILE%\Projects\` and `%USERPROFILE%\Documents\School\`

To skip the toolchain step (if already set up):
```powershell
.\install.ps1 -SkipToolchain
```

## Verify

In the Claude desktop app:
```
/optimize
```

You should see all rows green. If anything is yellow or red, the command will explain what's wrong and (if safe) auto-fix it.

## Update

Auto-updates run weekly via Task Scheduler. Manual trigger:
```powershell
.\update.ps1
```

## Uninstall

```powershell
# Remove the scheduled task
Unregister-ScheduledTask -TaskName 'Claude-Plugin-Update' -Confirm:$false

# Restore a previous backup, or just delete
Move-Item "$env:USERPROFILE\.claude" "$env:USERPROFILE\.claude.removed"
```

## Safety Notes

- Permissions mode is `bypassPermissions` — Claude can run any command without prompting. Intentional per the user's request; assumes account/machine security is handled separately.
- API keys are not gated. If sharing across users, edit `settings.json` to set `defaultMode` to `acceptEdits` first.
- Hooks run PowerShell on every relevant event. Review `claude\hooks\*.ps1` before installing if security-sensitive.
- Windows Defender / SmartScreen may flag the install script the first time. Choose "More info → Run anyway".

## Surface Laptop Studio 2 Notes

- Touch and pen are available — the project-starter agent considers touch targets when scaffolding UI for projects intended to be used on the device.
- The dGPU (RTX 4050/4060 on higher SKUs) makes local AI inference and 3D dev viable. Ask Claude for help setting up local models if interested.
- The detachable display orientation makes it good for presenting code/demos — pair with the `frontend-slides` skill for quick presentations.
