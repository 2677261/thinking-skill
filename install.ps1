param(
  [ValidateSet("auto","all","antigravity","claude","cursor","codex","gemini")]
  [string]$Target = "auto",
  [string]$Repo = "2677261/thinking-skill",
  [string]$Branch = "main"
)

$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

# Support both local execution inside a cloned repo and remote `irm ... | iex`
$localSkillPath = if ($PSScriptRoot) { Join-Path $PSScriptRoot "skills\thinking-principles\SKILL.md" } else { "" }

if ($localSkillPath -and (Test-Path $localSkillPath)) {
  Write-Host "Installing Thinking Principles from local directory: $PSScriptRoot"
  $skillMd   = Get-Content (Join-Path $PSScriptRoot "skills\thinking-principles\SKILL.md") -Raw
  $playbooks = Get-Content (Join-Path $PSScriptRoot "skills\thinking-principles\references\domain-playbooks.md") -Raw
  $alwaysOn  = Get-Content (Join-Path $PSScriptRoot "rules\always-on.md") -Raw
} else {
  $baseUrl = "https://raw.githubusercontent.com/$Repo/$Branch"
  Write-Host "Downloading Thinking Principles from $Repo ($Branch)..."
  $skillMd   = (Invoke-WebRequest -UseBasicParsing "$baseUrl/skills/thinking-principles/SKILL.md").Content
  $playbooks = (Invoke-WebRequest -UseBasicParsing "$baseUrl/skills/thinking-principles/references/domain-playbooks.md").Content
  $alwaysOn  = (Invoke-WebRequest -UseBasicParsing "$baseUrl/rules/always-on.md").Content
}

function Install-SkillFiles([string]$skillsBaseDir) {
  $skillRoot = Join-Path $skillsBaseDir "thinking-principles"
  $refDir    = Join-Path $skillRoot "references"
  New-Item -ItemType Directory -Force -Path $refDir | Out-Null

  [System.IO.File]::WriteAllText((Join-Path $skillRoot "SKILL.md"), $skillMd, $utf8NoBom)
  [System.IO.File]::WriteAllText((Join-Path $refDir "domain-playbooks.md"), $playbooks, $utf8NoBom)

  # Clean up legacy split skill folders if previously installed
  foreach ($old in @("complete-or-fail-honestly", "research-principles-toolkit")) {
    $oldDir = Join-Path $skillsBaseDir $old
    if (Test-Path $oldDir) { Remove-Item $oldDir -Recurse -Force }
  }
}

function Upsert-RuleBlock([string]$filePath, [string]$rawRule) {
  $dir = Split-Path $filePath -Parent
  New-Item -ItemType Directory -Force -Path $dir | Out-Null

  $start = "<!-- thinking-principles:start -->"
  $end   = "<!-- thinking-principles:end -->"
  $cleanBody = ($rawRule -replace '(?s)^---\r?\n.*?\r?\n---\r?\n*', '').Trim()
  $block = "$start`n$cleanBody`n$end"

  if (Test-Path $filePath) {
    $cur = Get-Content $filePath -Raw
    $pattern = "(?s)$([regex]::Escape($start)).*?$([regex]::Escape($end))"
    if ($cur -match $pattern) {
      $regex = New-Object System.Text.RegularExpressions.Regex($pattern)
      $next = $regex.Replace($cur, [System.Text.RegularExpressions.MatchEvaluator]{ param($m) $block }, 1)
    } else {
      $next = $cur.TrimEnd() + "`n`n" + $block + "`n"
    }
  } else {
    $next = $block + "`n"
  }

  [System.IO.File]::WriteAllText($filePath, $next, $utf8NoBom)
}

$targets = @()
if ($Target -eq "all") {
  $targets = @("antigravity","claude","cursor","codex","gemini")
} elseif ($Target -eq "auto") {
  if (Test-Path "$env:USERPROFILE\.gemini\config") { $targets += "antigravity" }
  if (Test-Path "$env:USERPROFILE\.claude")        { $targets += "claude" }
  if (Test-Path "$env:USERPROFILE\.cursor")        { $targets += "cursor" }
  if (Test-Path "$env:USERPROFILE\.codex")         { $targets += "codex" }
  if (Test-Path "$env:USERPROFILE\.gemini")        { $targets += "gemini" }
  if ($targets.Count -eq 0)                        { $targets = @("antigravity") }
} else {
  $targets = @($Target)
}

foreach ($t in ($targets | Select-Object -Unique)) {
  switch ($t) {
    "antigravity" {
      Install-SkillFiles "$env:USERPROFILE\.gemini\config\skills"
      New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.gemini\config\rules" | Out-Null
      [System.IO.File]::WriteAllText("$env:USERPROFILE\.gemini\config\rules\thinking-principles-base.md", $alwaysOn, $utf8NoBom)
      Remove-Item "$env:USERPROFILE\.gemini\config\rules\research-principles-base.md" -Force -ErrorAction SilentlyContinue
      Write-Host "[OK] Antigravity installed -> ~/.gemini/config/skills/thinking-principles & rules/thinking-principles-base.md"
    }
    "claude" {
      Install-SkillFiles "$env:USERPROFILE\.claude\skills"
      Upsert-RuleBlock "$env:USERPROFILE\.claude\CLAUDE.md" $alwaysOn
      Write-Host "[OK] Claude Code installed -> ~/.claude/skills/thinking-principles & ~/.claude/CLAUDE.md"
    }
    "cursor" {
      Install-SkillFiles "$env:USERPROFILE\.cursor\skills"
      $mdc = ($alwaysOn -replace '(?m)^trigger:\s*always_on', 'alwaysApply: true')
      New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.cursor\rules" | Out-Null
      [System.IO.File]::WriteAllText("$env:USERPROFILE\.cursor\rules\thinking-principles.mdc", $mdc, $utf8NoBom)
      Write-Host "[OK] Cursor installed -> ~/.cursor/skills/thinking-principles & ~/.cursor/rules/thinking-principles.mdc"
    }
    "codex" {
      Install-SkillFiles "$env:USERPROFILE\.codex\skills"
      Upsert-RuleBlock "$env:USERPROFILE\.codex\AGENTS.md" $alwaysOn
      Write-Host "[OK] Codex CLI installed -> ~/.codex/skills/thinking-principles & ~/.codex/AGENTS.md"
    }
    "gemini" {
      Install-SkillFiles "$env:USERPROFILE\.gemini\skills"
      Upsert-RuleBlock "$env:USERPROFILE\.gemini\GEMINI.md" $alwaysOn
      Write-Host "[OK] Gemini CLI installed -> ~/.gemini/skills/thinking-principles & ~/.gemini/GEMINI.md"
    }
  }
}

Write-Host "`nDone! Restart your agent or open a new chat and type /thinking-principles to verify."
