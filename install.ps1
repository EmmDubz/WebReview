$ErrorActionPreference = "Stop"
$url = "https://raw.githubusercontent.com/EmmDubz/WebReview/main/review-full/SKILL.md"
$localSrc = if ($PSScriptRoot) { Join-Path $PSScriptRoot "review-full\SKILL.md" } else { "" }
$targets = @(
    "$env:USERPROFILE\.gemini\config\skills\review-full",
    "$env:USERPROFILE\.cursor\skills\review-full"
)
foreach ($dir in $targets) {
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
    $dst = Join-Path $dir "SKILL.md"
    if ($localSrc -and (Test-Path $localSrc)) {
        Copy-Item -Path $localSrc -Destination $dst -Force
    } else {
        Invoke-WebRequest -Uri $url -OutFile $dst
    }
    Write-Host "Installed: $dst"
}
