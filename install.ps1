# Install oh-my-posh init for PowerShell 7+ by updating the current user's profile.
# Run from PowerShell 7 (pwsh):
#   pwsh -ExecutionPolicy Bypass -File .\install.ps1

$ErrorActionPreference = 'Stop'

& (Join-Path $PSScriptRoot 'select-theme.ps1')

$profilePath = $PROFILE.CurrentUserCurrentHost
$profileDir = Split-Path -Parent $profilePath

if (-not (Test-Path -LiteralPath $profileDir)) {
    New-Item -ItemType Directory -Path $profileDir -Force | Out-Null
}

if (-not (Test-Path -LiteralPath $profilePath)) {
    New-Item -ItemType File -Path $profilePath -Force | Out-Null
}

$content = [string](Get-Content -LiteralPath $profilePath -Raw -ErrorAction SilentlyContinue)
if ($content -match 'oh-my-posh\s+init\s+pwsh') {
    Write-Host "oh-my-posh is already initialized in $profilePath - nothing to add."
    exit 0
}

$snippet = @(
    '# oh-my-posh'
    'oh-my-posh init pwsh --config "$env:USERPROFILE\Themes\oh-my-posh-themes\doineann.omp.json" | Invoke-Expression'
) -join [Environment]::NewLine

$newline = [Environment]::NewLine
if ([string]::IsNullOrEmpty($content)) {
    $newContent = $snippet + $newline
} else {
    $newContent = $content.TrimEnd("`r", "`n") + $newline + $newline + $snippet + $newline
}

Set-Content -LiteralPath $profilePath -Value $newContent -Encoding utf8
Write-Host "oh-my-posh pwsh init added to $profilePath"
Write-Host "Restart PowerShell or run: . `$PROFILE"
