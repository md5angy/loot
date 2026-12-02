[CmdletBinding()]
param([string]$GodotPath = 'Godot_v4.3-stable_win64.exe', [switch]$Editor)

$ErrorActionPreference = 'Stop'
if (-not (Test-Path -LiteralPath $GodotPath -PathType Leaf)) { Write-Error "Godot executable not found: $GodotPath"; exit 2 }
$arguments = @('--path', (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path)
if ($Editor) { $arguments += '--editor' }
& $GodotPath @arguments
exit $LASTEXITCODE
