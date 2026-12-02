[CmdletBinding()]
param([string]$GodotPath = 'Godot_v4.3-stable_win64_console.exe')

$ErrorActionPreference = 'Stop'
if (-not (Test-Path -LiteralPath $GodotPath -PathType Leaf)) { Write-Error "Godot executable not found: $GodotPath"; exit 2 }
$projectRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
& $GodotPath --headless --path $projectRoot --editor --quit
exit $LASTEXITCODE
