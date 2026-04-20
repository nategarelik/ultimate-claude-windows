# Auto-format edited files. Reads tool input from stdin (Claude Code hook contract).
# Silent on success, never blocks the tool call.

$ErrorActionPreference = 'SilentlyContinue'

# Hook contract: tool_input arrives on stdin as JSON
$raw = [Console]::In.ReadToEnd()
if (-not $raw) { exit 0 }

try {
    $payload = $raw | ConvertFrom-Json
    $file = $payload.tool_input.file_path
} catch {
    exit 0
}

if (-not $file -or -not (Test-Path -LiteralPath $file -PathType Leaf)) { exit 0 }

# Walk up to find project root (.git, package.json, pyproject.toml, Cargo.toml)
$dir = Split-Path -Parent $file
while ($dir -and $dir -ne (Split-Path -Qualifier $dir)) {
    if ((Test-Path "$dir\.git") -or
        (Test-Path "$dir\package.json") -or
        (Test-Path "$dir\pyproject.toml") -or
        (Test-Path "$dir\Cargo.toml")) {
        break
    }
    $parent = Split-Path -Parent $dir
    if ($parent -eq $dir) { break }
    $dir = $parent
}

Push-Location $dir
try {
    $ext = [System.IO.Path]::GetExtension($file).TrimStart('.').ToLower()
    switch ($ext) {
        { $_ -in 'ts','tsx','js','jsx','mjs','cjs','json','css','md','html','yaml','yml' } {
            if ((Test-Path "$dir\package.json") -and (Get-Command pnpm -ErrorAction SilentlyContinue)) {
                pnpm exec prettier --write $file *> $null
            } elseif (Get-Command npx -ErrorAction SilentlyContinue) {
                npx --yes prettier --write $file *> $null
            }
        }
        'py' {
            if (Get-Command ruff -ErrorAction SilentlyContinue) { ruff format $file *> $null }
            if (Get-Command black -ErrorAction SilentlyContinue) { black $file *> $null }
        }
        'rs'   { if (Get-Command rustfmt -ErrorAction SilentlyContinue) { rustfmt $file *> $null } }
        'go'   { if (Get-Command gofmt   -ErrorAction SilentlyContinue) { gofmt -w $file  *> $null } }
        'cs'   { if (Get-Command dotnet  -ErrorAction SilentlyContinue) { dotnet format --include $file *> $null } }
    }
} finally {
    Pop-Location
}

exit 0
