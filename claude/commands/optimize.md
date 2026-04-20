---
description: Verify and report whether this Claude Code instance is fully optimized
---

Run the real verifier and show me the output:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "$env:USERPROFILE\.claude\hooks\verify-setup.ps1"
```

Then for any [WARN] or [FAIL] lines, attempt the one-line fix yourself if it's safe (install a missing winget package, re-register the scheduled task). Print what you fixed.

If a fix requires user action (installing the Claude CLI itself, running `/plugin` interactively to add a marketplace), tell me exactly what to do in one sentence.

End with a single-line verdict: `OPTIMIZED` or `NEEDS ATTENTION: <count> issue(s)`.
