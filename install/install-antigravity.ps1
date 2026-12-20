<#
Vela-JS-Skill - installer for Google Antigravity on Windows (PowerShell 5.1+ / 7).

  powershell -ExecutionPolicy Bypass -File install\install-antigravity.ps1              # all your projects
  ... -Project     # this project only (run from the project root)
  ... -Uninstall   # remove (add -Project for a project install)
  ... -DryRun      # show what would happen

Copies skills\{vela-js-skill,vela-optimize,vela-ui-design} into
  all projects: %USERPROFILE%\.gemini\config\skills   (override with $env:VELA_ANTIGRAVITY_SKILLS_DIR)
  one project:  .\.agents\skills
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

if ($Project) {
  $Scope   = 'project'
  $DestDir = Join-Path (Get-Location).Path '.agents\skills'
} else {
  $Scope = 'user'
  if ($env:VELA_ANTIGRAVITY_SKILLS_DIR) { $DestDir = $env:VELA_ANTIGRAVITY_SKILLS_DIR }
  else { $DestDir = Join-Path $HOME '.gemini\config\skills' }
}

function Say([string]$m) { if ($DryRun) { Write-Host "[dry-run] $m" } }

if ($Uninstall) {
  foreach ($n in $SkillNames) {
    $d = Join-Path $DestDir $n
    if ($DryRun) { Say "remove $d" }
    elseif (Test-Path -LiteralPath $d) { Remove-Item -LiteralPath $d -Recurse -Force }
  }
  Write-Host "Removed Vela-JS-Skill skills ($Scope scope) from $DestDir."
  exit 0
}

foreach ($n in $SkillNames) {
  if (-not (Test-Path -LiteralPath (Join-Path (Join-Path $SkillsSrc $n) 'SKILL.md'))) {
    Write-Error "error: skills\$n\SKILL.md not found (run this script from a full clone of the repo)"
  }
}

if ($DryRun) { Say "create $DestDir" } else { New-Item -ItemType Directory -Force -Path $DestDir | Out-Null }
foreach ($n in $SkillNames) {
  $from = Join-Path $SkillsSrc $n
  $to   = Join-Path $DestDir $n
  if ($DryRun) { Say "replace $to with a copy of $from"; continue }
  if (Test-Path -LiteralPath $to) { Remove-Item -LiteralPath $to -Recurse -Force }
  Copy-Item -LiteralPath $from -Destination $to -Recurse -Force
}

if ($DryRun) { Write-Host "Dry run complete - nothing was changed."; exit 0 }
Write-Host "Installed Vela-JS-Skill for Antigravity ($Scope scope): $($SkillNames -join ', ')"
Write-Host "  folder: $DestDir"
Write-Host 'Restart Antigravity (CLI: run /skills reload), then check Customizations -> Skills.'
Write-Host 'Use:  /vela-js-skill   /vela-optimize   /vela-ui-design   (or just describe a Vela task)'
