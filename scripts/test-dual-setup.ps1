[CmdletBinding()]
param(
    [string]$RepoRoot = ''
)

if ([string]::IsNullOrWhiteSpace($RepoRoot)) {
    $RepoRoot = Split-Path -Parent (Split-Path -Parent $PSCommandPath)
}

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Test-CommandPath {
    param([Parameter(Mandatory = $true)][string]$Command)

    try {
        $resolved = Get-Command $Command -ErrorAction Stop
        return $resolved.Source
    } catch {
        return $null
    }
}

$codexCmd = Test-CommandPath -Command 'codex.cmd'
$claudeCmd = Test-CommandPath -Command 'claude.cmd'
$generatedCodexRoot = Join-Path $RepoRoot 'codex\skills'
$codexInstallRoot = Join-Path $env:USERPROFILE '.codex\skills'
$generatedSkillNames = if (Test-Path $generatedCodexRoot) {
    @(Get-ChildItem -LiteralPath $generatedCodexRoot -Directory | Select-Object -ExpandProperty Name)
} else {
    @()
}

$gitBashCandidates = @(
    'C:\ClaudeGit\bin\bash.exe',
    'C:\Program Files\Git\bin\bash.exe',
    'C:\Progra~1\Git\bin\bash.exe',
    'C:\Program Files\Git\usr\bin\bash.exe'
)
$gitBashPath = $gitBashCandidates | Where-Object { Test-Path $_ } | Select-Object -First 1

$report = [ordered]@{
    repoRoot = $RepoRoot
    codexCmd = $codexCmd
    claudeCmd = $claudeCmd
    generatedCodexSkills = $generatedSkillNames.Count
    installedCodexSkills = if (Test-Path $codexInstallRoot) {
        (Get-ChildItem -LiteralPath $codexInstallRoot -Directory | Where-Object { $_.Name -in $generatedSkillNames }).Count
    } else { 0 }
    claudeGitBashCandidate = $gitBashPath
}

if ($codexCmd) {
    $report.codexVersion = (& $codexCmd --version 2>&1 | Out-String).Trim()
}

if ($claudeCmd) {
    $report.claudeVersion = (& $claudeCmd --version 2>&1 | Out-String).Trim()
}

$report | ConvertTo-Json -Depth 5
