# Select a doineann oh-my-posh theme and copy it to doineann.omp.json.
# Run from PowerShell 7 (pwsh):
#   pwsh -ExecutionPolicy Bypass -File .\select-theme.ps1

$ErrorActionPreference = 'Stop'

$ThemeDir = $PSScriptRoot
$BaseTheme = 'doineann.omp.json'

$files = @(Get-ChildItem -LiteralPath $ThemeDir -Filter 'doineann-*.omp.json' -File | Sort-Object Name)
if ($files.Count -eq 0) {
    Write-Error "No doineann color themes found in $ThemeDir"
    exit 1
}

$colors = @($files | ForEach-Object { $_.Name -replace '^doineann-', '' -replace '\.omp\.json$', '' })

$selected = $null

if (Get-Command fzf -ErrorAction SilentlyContinue) {
    try {
        $selected = ($colors | fzf --height 10 --reverse)
    } catch {
        $selected = $null
    }
}

if ([string]::IsNullOrWhiteSpace($selected)) {
    Write-Host 'Available themes:'
    for ($i = 0; $i -lt $colors.Count; $i++) {
        Write-Host ("  {0}) {1}" -f ($i + 1), $colors[$i])
    }

    while ($true) {
        $choice = Read-Host ("Select a color theme [1-{0}]" -f $colors.Count)
        $index = 0
        if ([int]::TryParse($choice, [ref]$index) -and $index -ge 1 -and $index -le $colors.Count) {
            $selected = $colors[$index - 1]
            break
        }
        Write-Host 'Invalid selection. Please try again.'
    }
}

$source = Join-Path $ThemeDir ("doineann-{0}.omp.json" -f $selected)
$target = Join-Path $ThemeDir $BaseTheme
Copy-Item -LiteralPath $source -Destination $target -Force

Write-Host "Applied the '$selected' color theme."
Write-Host "To see the change, restart PowerShell or run: . `$PROFILE"
