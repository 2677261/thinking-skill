[CmdletBinding()]
param(
    [ValidateSet("auto", "all", "antigravity", "claude", "cursor", "codex", "gemini")]
    [string]$Target = "auto",
    [string]$Branch = "main",
    [switch]$SkillOnly
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
} catch {
    # Ignore on platforms where SecurityProtocol is managed by the OS
}

$RepoOwner   = "2677261"
$RepoName    = "thinking-skill"
$BaseUrl     = "https://raw.githubusercontent.com/$RepoOwner/$RepoName/$Branch"
$StartMarker = "<!-- thinking-principles:start -->"
$EndMarker   = "<!-- thinking-principles:end -->"
$Utf8NoBom   = New-Object System.Text.UTF8Encoding($false)

function Write-Utf8NoBom {
    param(
        [Parameter(Mandatory = $true)][string]$Path,
        [Parameter(Mandatory = $true)][string]$Content
    )
    $parent = Split-Path -Parent $Path
    if ($parent -and -not (Test-Path -LiteralPath $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }
    $normalized = ($Content -replace "`r`n", "`n")
    if (-not $normalized.EndsWith("`n")) {
        $normalized += "`n"
    }
    [System.IO.File]::WriteAllText($Path, $normalized, $Utf8NoBom)
}

function Get-SourceFile {
    param([Parameter(Mandatory = $true)][string]$RelativePath)

    if ($PSScriptRoot) {
        $localPath = Join-Path $PSScriptRoot ($RelativePath -replace "/", [System.IO.Path]::DirectorySeparatorChar)
        if (Test-Path -LiteralPath $localPath) {
            return [System.IO.File]::ReadAllText($localPath, [System.Text.Encoding]::UTF8)
        }
    }

    $url = "$BaseUrl/$RelativePath"
    $response = Invoke-WebRequest -Uri $url -UseBasicParsing
    if ([string]::IsNullOrWhiteSpace($response.Content)) {
        throw "Downloaded empty content from $url"
    }
    return [string]$response.Content
}

function Remove-YamlFrontmatter {
    param([Parameter(Mandatory = $true)][string]$Content)
    $normalized = $Content -replace "`r`n", "`n"
    return [regex]::Replace($normalized, "\A---\n[\s\S]*?\n---\n*", "")
}

function Upsert-ManagedBlock {
    param(
        [Parameter(Mandatory = $true)][string]$Path,
        [Parameter(Mandatory = $true)][string]$Body
    )
    $wrapped = "$StartMarker`n$($Body.Trim())`n$EndMarker"

    if (-not (Test-Path -LiteralPath $Path)) {
        Write-Utf8NoBom -Path $Path -Content $wrapped
        return
    }

    $existing = ([System.IO.File]::ReadAllText($Path, [System.Text.Encoding]::UTF8)) -replace "`r`n", "`n"
    if ($existing.Contains($StartMarker) -and $existing.Contains($EndMarker)) {
        $pattern = [regex]::Escape($StartMarker) + "[\s\S]*?" + [regex]::Escape($EndMarker)
        $updated = [regex]::Replace($existing, $pattern, { param($m) $wrapped }, 1)
    } elseif ([string]::IsNullOrWhiteSpace($existing)) {
        $updated = $wrapped
    } else {
        $updated = $existing.TrimEnd() + "`n`n" + $wrapped
    }

    Write-Utf8NoBom -Path $Path -Content $updated
}

function Test-CommandExists {
    param([Parameter(Mandatory = $true)][string]$Name)
    return $null -ne (Get-Command $Name -ErrorAction SilentlyContinue)
}

function Resolve-Targets {
    param(
        [Parameter(Mandatory = $true)][string]$Requested,
        [Parameter(Mandatory = $true)][string]$HomeDir
    )

    if ($Requested -eq "all") {
        return @("antigravity", "claude", "cursor", "codex", "gemini")
    }
    if ($Requested -ne "auto") {
        return @($Requested)
    }

    $detected = New-Object System.Collections.Generic.List[string]

    if ((Test-Path (Join-Path $HomeDir ".gemini\config")) -or (Test-CommandExists "antigravity")) {
        $detected.Add("antigravity")
    }
    if ((Test-Path (Join-Path $HomeDir ".claude")) -or (Test-CommandExists "claude")) {
        $detected.Add("claude")
    }
    if ((Test-Path (Join-Path $HomeDir ".cursor")) -or (Test-CommandExists "cursor")) {
        $detected.Add("cursor")
    }
    if ((Test-Path (Join-Path $HomeDir ".codex")) -or (Test-CommandExists "codex")) {
        $detected.Add("codex")
    }
    if (
        (Test-CommandExists "gemini") -or
        (Test-Path (Join-Path $HomeDir ".gemini\GEMINI.md")) -or
        (Test-Path (Join-Path $HomeDir ".gemini\skills")) -or
        (Test-Path (Join-Path $HomeDir ".gemini\settings.json"))
    ) {
        $detected.Add("gemini")
    }

    return $detected.ToArray()
}

function Assert-Written {
    param([Parameter(Mandatory = $true)][string]$Path)
    if (-not (Test-Path -LiteralPath $Path) -or (Get-Item -LiteralPath $Path).Length -eq 0) {
        throw "Verification failed: file missing or empty at $Path"
    }
}

$HomeDir = [Environment]::GetFolderPath("UserProfile")
$Targets = @(Resolve-Targets -Requested $Target -HomeDir $HomeDir)

if ($Targets.Count -eq 0) {
    Write-Error "No supported agent directories detected under $HomeDir. Re-run with -Target <antigravity|claude|cursor|codex|gemini|all>."
    exit 1
}

Write-Host "Fetching thinking-principles files ($Branch)..."
$SkillContent    = Get-SourceFile "skills/thinking-principles/SKILL.md"
$LensesContent   = Get-SourceFile "skills/thinking-principles/references/lenses.md"
$PlaybookContent = Get-SourceFile "skills/thinking-principles/references/domain-playbooks.md"
$AlwaysOnRaw     = Get-SourceFile "rules/always-on.md"
$AlwaysOnBody    = Remove-YamlFrontmatter $AlwaysOnRaw

$CursorRule = @"
---
description: "Always-on execution integrity contract and selective 5-category reasoning gate routing to thinking-principles."
alwaysApply: true
---

$($AlwaysOnBody.Trim())
"@

$AgentConfig = @{
    antigravity = @{
        SkillDir = Join-Path $HomeDir ".gemini\config\skills\thinking-principles"
        RulePath = Join-Path $HomeDir ".gemini\config\rules\thinking-principles-base.md"
        RuleMode = "raw"
    }
    claude = @{
        SkillDir = Join-Path $HomeDir ".claude\skills\thinking-principles"
        RulePath = Join-Path $HomeDir ".claude\CLAUDE.md"
        RuleMode = "append"
    }
    cursor = @{
        SkillDir = Join-Path $HomeDir ".cursor\skills\thinking-principles"
        RulePath = Join-Path $HomeDir ".cursor\rules\thinking-principles.mdc"
        RuleMode = "cursor"
    }
    codex = @{
        SkillDir = Join-Path $HomeDir ".codex\skills\thinking-principles"
        RulePath = Join-Path $HomeDir ".codex\AGENTS.md"
        RuleMode = "append"
    }
    gemini = @{
        SkillDir = Join-Path $HomeDir ".gemini\skills\thinking-principles"
        RulePath = Join-Path $HomeDir ".gemini\GEMINI.md"
        RuleMode = "append"
    }
}

foreach ($agent in $Targets) {
    $cfg = $AgentConfig[$agent]
    $skillFile    = Join-Path $cfg.SkillDir "SKILL.md"
    $lensesFile   = Join-Path $cfg.SkillDir "references\lenses.md"
    $playbookFile = Join-Path $cfg.SkillDir "references\domain-playbooks.md"

    Write-Utf8NoBom -Path $skillFile -Content $SkillContent
    Write-Utf8NoBom -Path $lensesFile -Content $LensesContent
    Write-Utf8NoBom -Path $playbookFile -Content $PlaybookContent
    Assert-Written $skillFile
    Assert-Written $lensesFile
    Assert-Written $playbookFile

    if (-not $SkillOnly) {
        switch ($cfg.RuleMode) {
            "raw"    { Write-Utf8NoBom -Path $cfg.RulePath -Content $AlwaysOnRaw }
            "cursor" { Write-Utf8NoBom -Path $cfg.RulePath -Content $CursorRule }
            "append" { Upsert-ManagedBlock -Path $cfg.RulePath -Body $AlwaysOnBody }
        }
        Assert-Written $cfg.RulePath
        Write-Host "[OK] $agent -> Skill: $($cfg.SkillDir) | Gate: $($cfg.RulePath)"
    } else {
        Write-Host "[OK] $agent -> Skill: $($cfg.SkillDir) (always-on gate skipped)"
    }
}

Write-Host "Done. Installed for: $($Targets -join ', ')"
