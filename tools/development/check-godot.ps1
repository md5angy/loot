[CmdletBinding()]
param([string]$GodotPath = 'Godot_v4.3-stable_win64_console.exe')

$ErrorActionPreference = 'Stop'
if (-not (Test-Path -LiteralPath $GodotPath -PathType Leaf)) { Write-Error "Godot executable not found: $GodotPath"; exit 2 }
$version = (& $GodotPath --version 2>&1 | Out-String).Trim()
Write-Output "Godot: $version"
if ($version -notmatch '^4\.3\.stable') { Write-Error 'Expected Godot 4.3 Stable.'; exit 3 }
exit 0
