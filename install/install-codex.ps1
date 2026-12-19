<#
Vela-JS-Skill - installer for OpenAI Codex on Windows (PowerShell 5.1+ / 7).

  powershell -ExecutionPolicy Bypass -File install\install-codex.ps1              # user scope (all projects)
  ... -Project     # this project only (run from the project root)
  ... -Uninstall   # remove (add -Project for a project install)
  ... -DryRun      # show what would happen

Copies skills\{vela-js-skill,vela-optimize,vela-ui-design} into
  user scope:    %USERPROFILE%\.agents\skills   (override with $env:VELA_CODEX_SKILLS_DIR)
  project scope: .\.agents\skills
Plain skills only: nothing is written to AGENTS.md. An old managed block from earlier releases is removed if found.
#>
param(
  [switch]$Project,
  [switch]$Uninstall,
  [switch]$DryRun
)
$ErrorActionPreference = 'Stop'

$Src        = Split-Path -Parent $PSScriptRoot
$SkillsSrc  = Join-Path $Src 'skills'
$SkillNames = @('vela-js-skill','vela-optimize','vela-ui-design')
$Begin      = '<!-- BEGIN vela-js-skill (managed block - do not edit) -->'
$End        = '<!-- END vela-js-skill -->'
$Utf8NoBom  = New-Object System.Text.UTF8Encoding($false)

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

function Say([string]$m) { if ($DryRun) { Write-Host "[dry-run] $m" } }

function Remove-OldBlock {
  if (-not (Test-Path -LiteralPath $AgentsFile)) { return }
  $cur = [System.IO.File]::ReadAllText($AgentsFile, $Utf8NoBom)
  if (-not $cur.Contains($Begin)) { return }
  if ($DryRun) { Say "remove old managed block from $AgentsFile"; return }
  $pattern = '(\r?\n)*' + [regex]::Escape($Begin) + '.*?' + [regex]::Escape($End) + '(\r?\n)?'
  $new = ([regex]::Replace($cur, $pattern, '', [System.Text.RegularExpressions.RegexOptions]::Singleline)).TrimEnd()
  if ($new.Length -gt 0) { [System.IO.File]::WriteAllText($AgentsFile, $new + "`n", $Utf8NoBom) }
  else { Remove-Item -LiteralPath $AgentsFile -Force }
}

if ($Uninstall) {
  foreach ($n in $SkillNames) {
    $d = Join-Path $SkillsDir $n
    if ($DryRun) { Say "remove $d" }
    elseif (Test-Path -LiteralPath $d) { Remove-Item -LiteralPath $d -Recurse -Force }
  }
  Remove-OldBlock
  Write-Host "Removed Vela-JS-Skill skills ($Scope scope). Restart Codex."
  exit 0
}

foreach ($n in $SkillNames) {
  if (-not (Test-Path -LiteralPath (Join-Path (Join-Path $SkillsSrc $n) 'SKILL.md'))) {
    Write-Error "error: skills\$n\SKILL.md not found (run this script from a full clone of the repo)"
  }
}

if ($DryRun) { Say "create $SkillsDir" } else { New-Item -ItemType Directory -Force -Path $SkillsDir | Out-Null }
foreach ($n in $SkillNames) {
  $from = Join-Path $SkillsSrc $n
  $to   = Join-Path $SkillsDir $n
  if ($DryRun) { Say "replace $to with a copy of $from"; continue }
  if (Test-Path -LiteralPath $to) { Remove-Item -LiteralPath $to -Recurse -Force }
  Copy-Item -LiteralPath $from -Destination $to -Recurse -Force
}
Remove-OldBlock

if ($DryRun) { Write-Host "Dry run complete - nothing was changed."; exit 0 }
Write-Host "Installed Vela-JS-Skill for Codex ($Scope scope): $($SkillNames -join ', ')"
Write-Host "  folder: $SkillsDir"
Write-Host 'Start a new Codex session, run /skills to confirm, then use: $vela-js-skill  $vela-optimize  $vela-ui-design'
