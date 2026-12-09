# Remove the oh-my-posh init block added for PowerShell 7+ from the current user's profile.
# Run from PowerShell 7 (pwsh):
#   pwsh -ExecutionPolicy Bypass -File .\uninstall.ps1

$ErrorActionPreference = 'Stop'

$profilePath = $PROFILE.CurrentUserCurrentHost

if (-not (Test-Path -LiteralPath $profilePath)) {
    Write-Host "oh-my-posh is not installed in $profilePath - nothing to remove."
    exit 0
}

$content = [string](Get-Content -LiteralPath $profilePath -Raw -ErrorAction SilentlyContinue)
if ($content -notmatch 'oh-my-posh\s+init\s+pwsh') {
    Write-Host "oh-my-posh is not installed in $profilePath - nothing to remove."
    exit 0
}

$lines = $content -split "`r?`n"
$output = New-Object System.Collections.Generic.List[string]
$skipNextBlank = $false

foreach ($line in $lines) {
    if ($skipNextBlank) {
        $skipNextBlank = $false
        if ($line -match '^\s*$') {
            continue
        }
    }

    if ($line -match 'oh-my-posh\s+init\s+pwsh') {
        # Remove the init line and nearby lines that belong to the same oh-my-posh block.
        while ($output.Count -gt 0 -and $output[$output.Count - 1] -match '^\s*$') {
            $output.RemoveAt($output.Count - 1)
        }
        while ($output.Count -gt 0) {
            $previous = $output[$output.Count - 1]
            if ($previous -match '^\s*#\s*oh-my-posh\s*$') {
                $output.RemoveAt($output.Count - 1)
                continue
            }
            if ($previous -match 'oh-my-posh' -and $previous -notmatch 'oh-my-posh\s+init\s+pwsh') {
                $output.RemoveAt($output.Count - 1)
                continue
            }
            break
        }
        while ($output.Count -gt 0 -and $output[$output.Count - 1] -match '^\s*$') {
            $output.RemoveAt($output.Count - 1)
        }

        $skipNextBlank = $true
        continue
    }

    $output.Add($line)
}

$result = ($output.ToArray() -join [Environment]::NewLine).TrimEnd("`r", "`n")
if ($result.Length -gt 0) {
    $result += [Environment]::NewLine
}

Set-Content -LiteralPath $profilePath -Value $result -Encoding utf8
Write-Host "oh-my-posh pwsh init removed from $profilePath"
