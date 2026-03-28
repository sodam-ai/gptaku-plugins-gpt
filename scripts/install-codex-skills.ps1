[CmdletBinding()]
param(
    [string]$RepoRoot = '',
    [string]$TargetRoot = '',
    [switch]$BuildFirst = $true
)

if ([string]::IsNullOrWhiteSpace($RepoRoot)) {
    $RepoRoot = Split-Path -Parent (Split-Path -Parent $PSCommandPath)
}

if ([string]::IsNullOrWhiteSpace($TargetRoot)) {
    $TargetRoot = Join-Path $env:USERPROFILE '.codex\skills'
}

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$builder = Join-Path (Split-Path -Parent $PSCommandPath) 'build-codex-skills.ps1'
$generatedRoot = Join-Path $RepoRoot 'codex\skills'

if ($BuildFirst) {
    & $builder -RepoRoot $RepoRoot -OutputRoot $generatedRoot -Clean
}

if (-not (Test-Path $generatedRoot)) {
    throw "Generated skill directory not found: $generatedRoot"
}

New-Item -ItemType Directory -Path $TargetRoot -Force | Out-Null

$installed = New-Object System.Collections.Generic.List[string]

foreach ($skillDir in (Get-ChildItem -LiteralPath $generatedRoot -Directory | Sort-Object Name)) {
    $destination = Join-Path $TargetRoot $skillDir.Name
    if (Test-Path $destination) {
        Remove-Item -LiteralPath $destination -Recurse -Force
    }

    Copy-Item -LiteralPath $skillDir.FullName -Destination $destination -Recurse -Force
    $installed.Add($skillDir.Name)
}

Write-Output "Installed $($installed.Count) GPTaku Codex skills into $TargetRoot"
$installed
