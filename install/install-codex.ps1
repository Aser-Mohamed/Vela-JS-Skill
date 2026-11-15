<#
.SYNOPSIS
  Vela-JS-Skill - Windows installer for OpenAI Codex (CLI / IDE extension / app).

.DESCRIPTION
  Same behaviour as install/install-codex.sh, for PowerShell (no bash needed).

    powershell -ExecutionPolicy Bypass -File install\install-codex.ps1              # user scope (all projects)
    powershell -ExecutionPolicy Bypass -File install\install-codex.ps1 -Project     # this project only (run from its root)
    powershell -ExecutionPolicy Bypass -File install\install-codex.ps1 -Uninstall   # remove (add -Project for a project install)
    powershell -ExecutionPolicy Bypass -File install\install-codex.ps1 -DryRun      # show what would happen

  1. copies skills\vela-js-skill  ->  <skills dir>\vela-js-skill
       user scope:    %USERPROFILE%\.agents\skills   (override with env VELA_CODEX_SKILLS_DIR)
       project scope: .\.agents\skills
  2. adds the "mandatory workflow" rules to AGENTS.md inside a marked block (updated/removed in place)
       user scope:    %CODEX_HOME%\AGENTS.md         (CODEX_HOME defaults to %USERPROFILE%\.codex)
       project scope: .\AGENTS.md
  Re-running is safe (idempotent). Your own AGENTS.md content is never touched.
#>
[CmdletBinding()]
param(
  [switch]$Project,
  [switch]$Uninstall,
  [switch]$DryRun
)
$ErrorActionPreference = 'Stop'

$Src       = Split-Path -Parent $PSScriptRoot
$SkillSrc  = Join-Path $Src 'skills\vela-js-skill'
$RulesSrc  = Join-Path $Src 'codex\AGENTS.vela.md'
$Begin     = '<!-- BEGIN vela-js-skill (managed block - do not edit) -->'
$End       = '<!-- END vela-js-skill -->'
$Utf8NoBom = New-Object System.Text.UTF8Encoding($false)

if ($Project) {
  $Scope      = 'project'
  $SkillsDir  = Join-Path (Get-Location).Path '.agents\skills'
  $AgentsFile = Join-Path (Get-Location).Path 'AGENTS.md'
} else {
  $Scope = 'user'
  if ($env:VELA_CODEX_SKILLS_DIR) { $SkillsDir = $env:VELA_CODEX_SKILLS_DIR }
  else { $SkillsDir = Join-Path $HOME '.agents\skills' }
  if ($env:CODEX_HOME) { $CodexHome = $env:CODEX_HOME } else { $CodexHome = Join-Path $HOME '.codex' }
  $AgentsFile = Join-Path $CodexHome 'AGENTS.md'
}
$Dest = Join-Path $SkillsDir 'vela-js-skill'

function Say([string]$m) { if ($DryRun) { Write-Host "[dry-run] $m" } }

# Remove the managed block (and the blank lines before it) from a string.
function Remove-Block([string]$text) {
  $pattern = '(\r?\n)*' + [regex]::Escape($Begin) + '.*?' + [regex]::Escape($End) + '(\r?\n)?'
  return [regex]::Replace($text, $pattern, '', [System.Text.RegularExpressions.RegexOptions]::Singleline)
}

function Read-Text([string]$path) { return [System.IO.File]::ReadAllText($path, $Utf8NoBom) }

if ($Uninstall) {
  if ($DryRun) { Say "remove $Dest" }
  elseif (Test-Path -LiteralPath $Dest) { Remove-Item -LiteralPath $Dest -Recurse -Force }

  if ((Test-Path -LiteralPath $AgentsFile)) {
    $cur = Read-Text $AgentsFile
    if ($cur.Contains($Begin)) {
      $new = (Remove-Block $cur).TrimEnd()
      if ($DryRun) { Say "remove managed block from $AgentsFile" }
      elseif ($new.Length -gt 0) { [System.IO.File]::WriteAllText($AgentsFile, $new + "`n", $Utf8NoBom) }
      else { Remove-Item -LiteralPath $AgentsFile -Force }
    }
  }
  Write-Host "Removed vela-js-skill ($Scope scope). Restart Codex."
  exit 0
}

if (-not (Test-Path -LiteralPath (Join-Path $SkillSrc 'SKILL.md'))) {
  Write-Error "error: $SkillSrc\SKILL.md not found (run this script from a full clone of the repo)"
}
if (-not (Test-Path -LiteralPath $RulesSrc)) { Write-Error "error: $RulesSrc not found" }

# 1) skill
if ($DryRun) {
  Say "create $SkillsDir"
  Say "replace $Dest with a copy of $SkillSrc"
} else {
  New-Item -ItemType Directory -Force -Path $SkillsDir | Out-Null
  if (Test-Path -LiteralPath $Dest) { Remove-Item -LiteralPath $Dest -Recurse -Force }
  Copy-Item -LiteralPath $SkillSrc -Destination $Dest -Recurse -Force
}

# 2) AGENTS.md block (replace in place if it already exists)
if ($DryRun) {
  Say "write managed block to $AgentsFile"
} else {
  New-Item -ItemType Directory -Force -Path (Split-Path -Parent $AgentsFile) | Out-Null
  $base = ''
  if (Test-Path -LiteralPath $AgentsFile) { $base = (Remove-Block (Read-Text $AgentsFile)).TrimEnd() }
  $rules = (Read-Text $RulesSrc).TrimEnd()
  $out = ''
  if ($base.Length -gt 0) { $out = $base + "`n`n" }
  $out = $out + $Begin + "`n" + $rules + "`n" + $End + "`n"
  [System.IO.File]::WriteAllText($AgentsFile, $out, $Utf8NoBom)
}

if ($DryRun) { Write-Host "Dry run complete - nothing was changed."; exit 0 }
Write-Host "Installed vela-js-skill for Codex ($Scope scope)."
Write-Host "  skill : $Dest"
Write-Host "  rules : $AgentsFile"
Write-Host "Start a new Codex session, then run:  /skills   (it should list vela-js-skill)"
Write-Host 'Use it with:  $vela-js-skill  or just describe a Vela quick-app task.'
