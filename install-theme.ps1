[CmdletBinding()]
param(
  [switch]$ThemesOnly
)

$ErrorActionPreference = 'Stop'

$packageRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$stateRoot = Join-Path $env:LOCALAPPDATA 'CodexDreamSkin'
$themesRoot = Join-Path $stateRoot 'themes'
$engineCss = Join-Path $stateRoot 'engine\assets\dream-skin.css'
$styleSource = Join-Path $packageRoot 'shared\mu-peiling-red-glass.css'
$marker = '/* Windows Codex Dream Skin: Mu Peiling red-glass override.'

if (-not (Test-Path -LiteralPath $themesRoot -PathType Container)) {
  throw "Dream Skin themes folder was not found: $themesRoot. Install Dream Skin first."
}

$themes = @{
  'centred-warm-dark' = 'mu-peiling-centred-warm-dark'
  'right-warm-dark'   = 'mu-peiling-right-warm-dark'
}

foreach ($entry in $themes.GetEnumerator()) {
  $source = Join-Path $packageRoot (Join-Path 'themes' $entry.Key)
  $themeJson = Join-Path $source 'theme.json'
  $art = Join-Path $source 'art.png'
  if (-not (Test-Path -LiteralPath $themeJson -PathType Leaf) -or -not (Test-Path -LiteralPath $art -PathType Leaf)) {
    throw "Theme bundle is incomplete: $source"
  }
  $null = Get-Content -Raw -LiteralPath $themeJson | ConvertFrom-Json
  $destination = Join-Path $themesRoot $entry.Value
  New-Item -ItemType Directory -Force -Path $destination | Out-Null
  Copy-Item -LiteralPath $themeJson -Destination (Join-Path $destination 'theme.json') -Force
  Copy-Item -LiteralPath $art -Destination (Join-Path $destination 'art.png') -Force
}

if (-not $ThemesOnly) {
  if (-not (Test-Path -LiteralPath $engineCss -PathType Leaf)) {
    throw "Dream Skin style file was not found: $engineCss. Start Dream Skin once, then run this script again."
  }
  $current = [System.IO.File]::ReadAllText($engineCss, [System.Text.Encoding]::UTF8)
  $index = $current.IndexOf($marker, [System.StringComparison]::Ordinal)
  if ($index -lt 0) {
    throw 'The managed custom-style marker was not found. Dream Skin may need updating; no file was changed.'
  }
  $base = $current.Substring(0, $index).TrimEnd()
  $existingOverride = $current.Substring($index)
  $backupRoot = Join-Path $packageRoot 'backups'
  New-Item -ItemType Directory -Force -Path $backupRoot | Out-Null
  $backupPath = Join-Path $backupRoot ('dream-skin-custom-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '.css')
  [System.IO.File]::WriteAllText($backupPath, $existingOverride, [System.Text.UTF8Encoding]::new($false))
  $override = [System.IO.File]::ReadAllText($styleSource, [System.Text.Encoding]::UTF8).Trim()
  [System.IO.File]::WriteAllText(
    $engineCss,
    $base + [Environment]::NewLine + [Environment]::NewLine + $override + [Environment]::NewLine,
    [System.Text.UTF8Encoding]::new($false)
  )
  Write-Host "Previous shared style backed up to: $backupPath"
}

Write-Host 'Theme files installed.'
if ($ThemesOnly) {
  Write-Host 'Shared glass style was not changed.'
} else {
  Write-Host 'Shared glass style installed.'
}
Write-Host 'Use the Dream Skin tray icon: 已保存主题 → select a Mu Peiling theme → 应用或重新应用.'
