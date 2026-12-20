$ErrorActionPreference = "Stop"
$src = Join-Path $PSScriptRoot "review-full\SKILL.md"
$targets = @(
    "$env:USERPROFILE\.gemini\config\skills\review-full",
    "$env:USERPROFILE\.cursor\skills\review-full"
)
foreach ($dir in $targets) {
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
    Copy-Item -Path $src -Destination (Join-Path $dir "SKILL.md") -Force
    Write-Host "Installed: $dir\SKILL.md"
}
