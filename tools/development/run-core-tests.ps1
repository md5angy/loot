[CmdletBinding()]
param([string]$GodotPath = 'C:\Users\MILLER\Documents\Godot_v4.3\Godot_v4.3-stable_win64_console.exe')

$ErrorActionPreference = 'Stop'
if (-not (Test-Path -LiteralPath $GodotPath -PathType Leaf)) { Write-Error "Godot executable not found: $GodotPath"; exit 2 }
$projectRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
& $GodotPath --headless --path $projectRoot --script res://tests/test_deck.gd
exit $LASTEXITCODE
