param(
    [string]$DestinationRoot = "$HOME/.agents/skills"
)

$ErrorActionPreference = 'Stop'
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$Source = Join-Path $RepoRoot 'plugins/android-reverse-engineering/skills/android-reverse-engineering'
$Destination = Join-Path $DestinationRoot 'android-reverse-engineering'

if (-not (Test-Path (Join-Path $Source 'SKILL.md'))) {
    Write-Error "Skill source not found: $Source"
}

New-Item -ItemType Directory -Path $DestinationRoot -Force | Out-Null
if (Test-Path $Destination) {
    Remove-Item -Recurse -Force $Destination
}
Copy-Item -Recurse -Path $Source -Destination $Destination

Write-Host "Installed Codex skill to: $Destination"
Write-Host 'Use it in Codex with: $android-reverse-engineering'
Write-Host 'Restart Codex if it does not appear immediately.'
