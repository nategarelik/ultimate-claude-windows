# Auto-update plugins on session start, throttled to once per 24h.
# Runs in background — never blocks session start.

$ErrorActionPreference = 'SilentlyContinue'
$stamp = Join-Path $env:USERPROFILE '.claude\.last-plugin-update'
$now = [int][double]::Parse((Get-Date -UFormat %s))

if (Test-Path $stamp) {
    $last = [int](Get-Content $stamp -ErrorAction SilentlyContinue)
    if (($now - $last) -lt 86400) { exit 0 }
}

# Background update — fire and forget
Start-Job -ScriptBlock {
    param($s, $n)
    claude plugin update --all *> $null
    Set-Content -Path $s -Value $n
} -ArgumentList $stamp, $now | Out-Null

exit 0
