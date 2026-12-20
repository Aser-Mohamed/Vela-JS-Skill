<#
Copy (or link) the skills you already use in Claude Code / Codex into Google Antigravity (Windows).

  powershell -ExecutionPolicy Bypass -File install\sync-skills-to-antigravity.ps1            # copy new skills, keep existing ones
  ... -DryRun            # preview only
  ... -Force             # overwrite skills that already exist in the destination
  ... -Link              # folder junctions instead of copies (stays in sync, no admin needed)
  ... -Project           # target .\.agents\skills and also read .\.claude\skills
  ... -From "C:\my\skills"   # also read skills from this folder (comma-separate several)
  ... -Dest "C:\some\folder" # target folder (default %USERPROFILE%\.gemini\config\skills)

Reads: %USERPROFILE%\.claude\skills, %USERPROFILE%\.agents\skills (Codex), skills inside
%USERPROFILE%\.claude\plugins (best effort). A folder counts as a skill when it contains SKILL.md.
Nothing is deleted from the sources.
#>
param(
  [switch]$Force,
  [switch]$DryRun,
  [switch]$Link,
  [switch]$Project,
  [string[]]$From = @(),
  [string]$Dest = ''
)
$ErrorActionPreference = 'Stop'

if ($Dest) { $DestDir = $Dest }
elseif ($env:VELA_ANTIGRAVITY_SKILLS_DIR) { $DestDir = $env:VELA_ANTIGRAVITY_SKILLS_DIR }
else { $DestDir = Join-Path $HOME '.gemini\config\skills' }

$Sources = @((Join-Path $HOME '.claude\skills'), (Join-Path $HOME '.agents\skills')) + $From
if ($Project) {
  $DestDir = Join-Path (Get-Location).Path '.agents\skills'
  $Sources += (Join-Path (Get-Location).Path '.claude\skills')
}

$Candidates = New-Object System.Collections.ArrayList
foreach ($s in $Sources) {
  if (-not (Test-Path -LiteralPath $s)) { continue }
  foreach ($d in (Get-ChildItem -LiteralPath $s -Directory -ErrorAction SilentlyContinue)) {
    if (Test-Path -LiteralPath (Join-Path $d.FullName 'SKILL.md')) { [void]$Candidates.Add($d.FullName) }
  }
}
$PluginRoot = Join-Path $HOME '.claude\plugins'
if (Test-Path -LiteralPath $PluginRoot) {
  $files = Get-ChildItem -LiteralPath $PluginRoot -Recurse -Filter 'SKILL.md' -File -ErrorAction SilentlyContinue |
    Sort-Object FullName -Descending
  foreach ($f in $files) {
    $dir = $f.Directory
    if ($dir.Parent -and $dir.Parent.Name -eq 'skills') { [void]$Candidates.Add($dir.FullName) }
  }
}

$copied = 0; $skipped = 0; $seen = @{}
if (-not $DryRun) { New-Item -ItemType Directory -Force -Path $DestDir | Out-Null }
$destFull = [System.IO.Path]::GetFullPath($DestDir).TrimEnd('\')

foreach ($d in $Candidates) {
  if ([System.IO.Path]::GetFullPath($d).StartsWith($destFull + '\', [System.StringComparison]::OrdinalIgnoreCase)) { continue }
  $name = Split-Path -Leaf $d
  if ($seen.ContainsKey($name)) { continue }
  $seen[$name] = $true
  if (-not (Select-String -LiteralPath (Join-Path $d 'SKILL.md') -Pattern '^description:' -Quiet)) {
    Write-Host "warning: $name has no 'description:' in SKILL.md (Antigravity needs one)"
  }
  $target = Join-Path $DestDir $name
  if ((Test-Path -LiteralPath $target) -and -not $Force) {
    Write-Host "skip   $name (already in destination; use -Force to overwrite)"; $skipped++; continue
  }
  if ($DryRun) {
    $mode = 'copy'; if ($Link) { $mode = 'link' }
    Write-Host "[dry-run] $mode $name  <-  $d"; $copied++; continue
  }
  if (Test-Path -LiteralPath $target) { Remove-Item -LiteralPath $target -Recurse -Force }
  if ($Link) { New-Item -ItemType Junction -Path $target -Target $d | Out-Null }
  else { Copy-Item -LiteralPath $d -Destination $target -Recurse -Force }
  Write-Host "synced $name  <-  $d"; $copied++
}

Write-Host "Done: $copied synced, $skipped skipped. Destination: $DestDir"
if ($DryRun) { Write-Host '(dry run - nothing was changed)' }
Write-Host 'Restart Antigravity (CLI: /skills reload) and check Customizations -> Skills.'
