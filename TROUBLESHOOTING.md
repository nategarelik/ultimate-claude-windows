# Troubleshooting (Windows)

The fastest fix is almost always: **run `/optimize` in Claude.** It self-diagnoses and repairs most issues.

If that doesn't work, find your symptom below.

---

## Setup / Install

### "claude is not recognized"
The CLI isn't installed or PowerShell hasn't picked up PATH changes.
```powershell
npm install -g @anthropic-ai/claude-code
# Then close and reopen PowerShell
```
If npm isn't installed either:
```powershell
.\setup-windows.ps1
```

### "winget is not recognized"
Open the Microsoft Store and install **App Installer**, then re-run.

### Install script blocked by execution policy
```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

### Install script failed midway
Idempotent — safe to re-run. If the same step fails twice, paste the error into Claude:
```
This step failed when I ran install.ps1: [paste error]. Diagnose and fix.
```

### Windows Defender / SmartScreen blocked the script
Click "More info" → "Run anyway". Or unblock the file:
```powershell
Unblock-File .\install.ps1
```

---

## Claude Behavior

### Claude is being too slow
- Run `/compact` — frees up context
- Run `/fast` — switches to Opus 4.6 fast mode
- For a quick task, start a new session with `/clear`

### Claude is asking permission for things it shouldn't
Permissions should be in bypass mode. Verify:
```
/optimize
```
Look at the "Permissions" row. If it's not OK, edit `%USERPROFILE%\.claude\settings.json` and confirm:
```json
"permissions": { "defaultMode": "bypassPermissions" }
```

### A plugin or skill seems out of date
Manual update:
```powershell
.\update.ps1
```
Or in Claude: `/optimize`

### Claude doesn't seem to know about a recent library version
The Context7 MCP server may not be loaded. Check:
```powershell
claude mcp list
```
You should see `context7`. If missing, restart the desktop app.

### A specific agent isn't being invoked when expected
Agent files live in `%USERPROFILE%\.claude\agents\`. Verify:
```powershell
Get-ChildItem $env:USERPROFILE\.claude\agents\
```
You can also invoke explicitly: `Use the tutor agent to explain X`.

---

## Hooks

### Auto-formatter isn't running
PowerShell may be blocking script execution. The settings.json invokes hooks with `-ExecutionPolicy Bypass` — this should always work. If it doesn't, test manually:
```powershell
echo '{"tool_input":{"file_path":"C:\\Users\\<you>\\Projects\\test\\index.ts"}}' | powershell -NoProfile -ExecutionPolicy Bypass -File "$env:USERPROFILE\.claude\hooks\auto-format.ps1"
```

### Hooks aren't firing at all
Restart the Claude desktop app. Hook configs only reload on session start.

---

## Code Editor

### "code is not recognized" when Claude tries to open VS Code
VS Code installed but the shell command isn't registered. Open VS Code, press `Ctrl+Shift+P`, run "Shell Command: Install 'code' command in PATH". Then close and reopen PowerShell.

---

## Projects

### "pnpm is not recognized"
```powershell
npm install -g pnpm
```

### Vercel deploy is asking me to log in
First time only:
```powershell
vercel login
```
Use the same email as your Vercel account.

### Project won't open in VS Code
```powershell
code "$env:USERPROFILE\Projects\<project-name>"
```

### Long path errors during npm/pnpm install
Enable Windows long paths:
```powershell
# Run as Administrator
New-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\FileSystem" -Name "LongPathsEnabled" -Value 1 -PropertyType DWORD -Force
```
Restart for it to take effect.

### Git complains about line endings (LF vs CRLF)
The installer sets `core.autocrlf=input`, which is correct. If a project expects different settings, use a per-repo `.gitattributes`.

---

## Sessions / Memory

### Claude forgot what we were doing
The PreCompact hook saves session state automatically:
```
Read .claude\session-state.md and pick up where we left off.
```

### I want to wipe all memory and start fresh
```powershell
Remove-Item "$env:USERPROFILE\.claude\projects\*\memory\*" -Recurse -Force
```
This deletes per-project memory. Your config and skills stay.

---

## Auto-Update

### Weekly auto-update isn't running
Check the scheduled task:
```powershell
Get-ScheduledTask -TaskName 'Claude-Plugin-Update'
```
Run it manually to test:
```powershell
Start-ScheduledTask -TaskName 'Claude-Plugin-Update'
Get-Content "$env:USERPROFILE\.claude\auto-update.log" -Tail 20
```

### Re-register the auto-updater
Re-run `install.ps1` — it will recreate the task if missing.

---

## When All Else Fails

Paste this into Claude:
```
Something is wrong with my Claude setup. Run /optimize, then run any diagnostics you need, then tell me what's broken and fix it.
```

Claude has full filesystem access and bypass permissions — it can investigate and repair almost anything without further input.

---

## Reinstall From Scratch (last resort)

```powershell
# Backup current config
Move-Item "$env:USERPROFILE\.claude" "$env:USERPROFILE\.claude.broken-$(Get-Date -Format yyyyMMdd-HHmmss)"

# Reinstall
.\install.ps1
```

Idempotent — your old config is preserved as a backup.
