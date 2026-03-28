[CmdletBinding()]
param(
    [string]$RepoRoot = '',
    [string]$OutputRoot = '',
    [switch]$Clean = $true
)

if ([string]::IsNullOrWhiteSpace($RepoRoot)) {
    $RepoRoot = Split-Path -Parent (Split-Path -Parent $PSCommandPath)
}

if ([string]::IsNullOrWhiteSpace($OutputRoot)) {
    $OutputRoot = Join-Path $RepoRoot 'codex\skills'
}

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$Utf8NoBom = [System.Text.UTF8Encoding]::new($false)
$aliasMap = @{
    'show-me-the-prd' = @('prd')
}

function Write-Utf8NoBom {
    param(
        [Parameter(Mandatory = $true)][string]$Path,
        [Parameter(Mandatory = $true)][string]$Content
    )

    [System.IO.File]::WriteAllText($Path, $Content, $Utf8NoBom)
}

function Normalize-Name {
    param([Parameter(Mandatory = $true)][string]$Value)

    $normalized = $Value.ToLowerInvariant() -replace '[^a-z0-9]+', '-'
    $normalized = $normalized.Trim('-')
    if ([string]::IsNullOrWhiteSpace($normalized)) {
        return 'unnamed'
    }

    return $normalized
}

function Get-FrontMatterValue {
    param(
        [Parameter(Mandatory = $true)][string]$Content,
        [Parameter(Mandatory = $true)][string]$Key
    )

    if ($Content -match "(?ms)^---\r?\n(.*?)\r?\n---") {
        $frontMatter = $matches[1]
        if ($frontMatter -match "(?m)^${Key}:\s*(.+?)\s*$") {
            return $matches[1].Trim().Trim('"')
        }
    }

    return $null
}

function Get-RelativePath {
    param(
        [Parameter(Mandatory = $true)][string]$BasePath,
        [Parameter(Mandatory = $true)][string]$TargetPath
    )

    $baseUri = [Uri]((Resolve-Path $BasePath).Path.TrimEnd('\') + '\')
    $targetUri = [Uri](Resolve-Path $TargetPath).Path
    return [Uri]::UnescapeDataString($baseUri.MakeRelativeUri($targetUri).ToString()).Replace('/', '\')
}

function Get-UniqueSkillName {
    param(
        [Parameter(Mandatory = $true)][string]$BaseName,
        [Parameter(Mandatory = $true)][hashtable]$UsedNames
    )

    $candidate = Normalize-Name $BaseName
    if (-not $UsedNames.ContainsKey($candidate)) {
        $UsedNames[$candidate] = $true
        return $candidate
    }

    $suffix = 2
    while ($true) {
        $tryName = "$candidate-$suffix"
        if (-not $UsedNames.ContainsKey($tryName)) {
            $UsedNames[$tryName] = $true
            return $tryName
        }
        $suffix += 1
    }
}

function Get-SpecialPrelude {
    param(
        [Parameter(Mandatory = $true)][string]$OriginalName,
        [Parameter(Mandatory = $true)][string]$OutputName
    )

    if ($OriginalName -eq 'show-me-the-prd') {
        return @"
## Critical Execution Rule For This Skill

This specific skill must behave as an interview-first workflow in Codex.

Required behavior:
- Do not write a PRD, roadmap, spec, markdown file, or implementation plan on the first response.
- Your first response must be an interview step unless the user explicitly says to skip the interview.
- Ask concise beginner-friendly questions in plain language.
- If the request is vague, ask 3 short questions.
- If the request already contains some detail, ask only the missing high-value questions, usually 1 to 3.
- Cover at least these topics before drafting documents: what they want to make, who it is for, and the most important core feature.
- After the user answers, continue the interview if key decisions are still missing instead of jumping straight to the final PRD.
- Only start generating the PRD after enough interview answers have been collected or the user clearly tells you to proceed.

First-turn output rule:
- On the very first reply for this skill, output interview questions only.
- Do not include a draft PRD, summary document, or implementation plan in that first reply.

If the user asks for `$OutputName` or `prd`, interpret that as a request to start the interview workflow, not a request to immediately generate the final document.
"@
    }

    return ''
}

$pluginsRoot = Join-Path $RepoRoot 'plugins'
if (-not (Test-Path $pluginsRoot)) {
    throw "Plugins directory not found: $pluginsRoot"
}

if ($Clean -and (Test-Path $OutputRoot)) {
    Remove-Item -LiteralPath $OutputRoot -Recurse -Force
}

New-Item -ItemType Directory -Path $OutputRoot -Force | Out-Null

$skillFiles = Get-ChildItem -Path $pluginsRoot -Recurse -Filter SKILL.md | Sort-Object FullName
$usedNames = @{}
$indexRows = New-Object System.Collections.Generic.List[string]

foreach ($skillFile in $skillFiles) {
    $skillDir = Split-Path -Parent $skillFile.FullName
    $pluginRoot = Split-Path -Parent (Split-Path -Parent $skillDir)
    $pluginName = Split-Path -Leaf $pluginRoot
    $skillFolderName = Split-Path -Leaf $skillDir

    $originalContent = Get-Content -LiteralPath $skillFile.FullName -Raw -Encoding utf8
    $originalName = Get-FrontMatterValue -Content $originalContent -Key 'name'
    $originalDescription = Get-FrontMatterValue -Content $originalContent -Key 'description'

    if ([string]::IsNullOrWhiteSpace($originalName)) {
        $originalName = $skillFolderName
    }

    if ([string]::IsNullOrWhiteSpace($originalDescription)) {
        $originalDescription = "Codex adapter for GPTaku skill '$originalName'."
    }

    $outputName = Get-UniqueSkillName -BaseName "gptaku-$originalName" -UsedNames $usedNames

    $outputDir = Join-Path $OutputRoot $outputName
    New-Item -ItemType Directory -Path $outputDir -Force | Out-Null

    $relativeSkillPath = Get-RelativePath -BasePath $RepoRoot -TargetPath $skillFile.FullName
    $relativePluginPath = Get-RelativePath -BasePath $RepoRoot -TargetPath $pluginRoot
    $relativeSkillDirPath = Get-RelativePath -BasePath $RepoRoot -TargetPath $skillDir
    $specialPrelude = Get-SpecialPrelude -OriginalName $originalName -OutputName $outputName

    $wrapperContent = @"
---
name: $outputName
description: $originalDescription
---

# GPTaku Codex Adapter

This skill adapts the original GPTaku Claude plugin skill for Codex.

Compatibility rules:
- Treat the invoking user request as the original `$ARGUMENTS`.
- Treat `${CLAUDE_PLUGIN_ROOT}` as the plugin root at the repo-relative path $relativePluginPath.
- Resolve relative file references against the original skill directory at the repo-relative path $relativeSkillDirPath.
- When the original skill says `AskUserQuestion`, ask concise plain-text follow-up questions only when a risky decision blocks progress. If a reasonable assumption is safe, proceed without asking. If Codex is in Plan mode and the request_user_input tool is available, you may use that tool.
- Translate Claude tool names such as `Read`, `Write`, `Edit`, `Glob`, `Grep`, `Bash`, `WebSearch`, and `WebFetch` into the closest Codex tools available in the current session.
- Ignore Claude-only UI notes about slash commands or `AskUserQuestion` markdown rendering. Keep the workflow intent, not the Claude-specific UI behavior.
- If the original skill refers to `/command` syntax, treat that as an explicit user request for this skill in Codex.

Source mapping:
- Original plugin: $pluginName
- Original skill name: $originalName
- Repo-relative plugin path: $relativePluginPath
- Repo-relative skill directory: $relativeSkillDirPath
- Repo-relative skill path: $relativeSkillPath

$specialPrelude

## Adapted Original Skill

$originalContent
"@

    Write-Utf8NoBom -Path (Join-Path $outputDir 'SKILL.md') -Content $wrapperContent
    $indexRows.Add("| $outputName | $pluginName | $relativeSkillDirPath |")

    if ($aliasMap.ContainsKey($originalName)) {
        foreach ($aliasName in $aliasMap[$originalName]) {
            $resolvedAliasName = Get-UniqueSkillName -BaseName $aliasName -UsedNames $usedNames
            $aliasOutputDir = Join-Path $OutputRoot $resolvedAliasName
            New-Item -ItemType Directory -Path $aliasOutputDir -Force | Out-Null

            $aliasContent = @"
---
name: $resolvedAliasName
description: Alias for $outputName. Use this to access the GPTaku PRD workflow with a shorter beginner-friendly name.
---

# GPTaku Alias Skill

This is a short alias for the main GPTaku Codex skill $outputName.

When the user asks for $resolvedAliasName, follow the same behavior as the main skill below.

## Main Skill Reference

- Canonical skill: $outputName
- Original plugin: $pluginName
- Original skill: $originalName

## Main Skill Content

$wrapperContent
"@

            Write-Utf8NoBom -Path (Join-Path $aliasOutputDir 'SKILL.md') -Content $aliasContent
            $indexRows.Add("| $resolvedAliasName | $pluginName | alias -> $outputName |")
        }
    }
}

$indexLines = @(
    '# GPTaku Codex Skills',
    '',
    'Generated by `scripts/build-codex-skills.ps1`.',
    '',
    '| Codex Skill | Plugin | Original Skill Directory |',
    '|---|---|---|'
) + $indexRows

Write-Utf8NoBom -Path (Join-Path (Split-Path -Parent $OutputRoot) 'SKILLS_INDEX.md') -Content ($indexLines -join "`n")
Write-Output "Generated $($usedNames.Count) Codex skill adapters in $OutputRoot"
