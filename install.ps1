# Installs every folder of skills/ into ~/.claude/skills of the current
# user, replacing an older copy of the same skill.

$ErrorActionPreference = 'Stop'
$src = Join-Path $PSScriptRoot 'skills'
$dst = Join-Path $HOME '.claude\skills'
New-Item -ItemType Directory -Force $dst | Out-Null

Get-ChildItem $src -Directory | ForEach-Object {
    $to = Join-Path $dst $_.Name
    if (Test-Path $to) { Remove-Item $to -Recurse -Force }
    Copy-Item $_.FullName $to -Recurse
}
Write-Host "Installed into $dst"
