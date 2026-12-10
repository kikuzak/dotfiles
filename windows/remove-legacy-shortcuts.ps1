#Requires -Version 7.0
[CmdletBinding()]
param([string]$SettingsPath)

$ErrorActionPreference = 'Stop'
if (-not $SettingsPath) {
  $candidates = @(
    (Join-Path $env:LOCALAPPDATA 'Packages/Microsoft.WindowsTerminal_8wekyb3d8bbwe/LocalState/settings.json'),
    (Join-Path $env:LOCALAPPDATA 'Microsoft/Windows Terminal/settings.json')
  )
  $SettingsPath = $candidates | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
  if (-not $SettingsPath) {
    throw 'Windows Terminal settings.json not found. Pass -SettingsPath with its full path.'
  }
}
$SettingsPath = (Resolve-Path -LiteralPath $SettingsPath).Path
$options = [System.Text.Json.JsonDocumentOptions]::new()
$options.CommentHandling = [System.Text.Json.JsonCommentHandling]::Skip
$options.AllowTrailingCommas = $true
$document = [System.Text.Json.JsonDocument]::Parse([IO.File]::ReadAllText($SettingsPath), $options)
try {
  $json = [System.Text.Json.JsonSerializer]::Serialize(
    $document.RootElement, [System.Text.Json.JsonElement], [System.Text.Json.JsonSerializerOptions]::new()
  )
  $settings = $json | ConvertFrom-Json -AsHashtable
} finally {
  $document.Dispose()
}
$ourIds = @('User.DotfilesDirectorySearch', 'User.DotfilesBranchSearch')
$changed = $false

# Remove only the IDs installed by the earlier dotfiles version.
foreach ($section in @('actions', 'keybindings')) {
  $kept = @(
    foreach ($entry in @($settings[$section])) {
      if ($null -eq $entry) { continue }
      if ($entry.id -in $ourIds) { $changed = $true; continue }
      $entry
    }
  )
  if ($settings.Contains($section)) { $settings[$section] = @($kept) }
}
if (-not $changed) { Write-Output 'No legacy dotfiles shortcuts found. Nothing changed.'; exit 0 }
$backup = $SettingsPath + '.backup-' + (Get-Date -Format 'yyyyMMdd-HHmmss-ffff')
Copy-Item -LiteralPath $SettingsPath -Destination $backup
$settings | ConvertTo-Json -Depth 100 | Set-Content -LiteralPath $SettingsPath -Encoding utf8NoBOM
Write-Output "Removed legacy dotfiles shortcuts. Backup: $backup"
