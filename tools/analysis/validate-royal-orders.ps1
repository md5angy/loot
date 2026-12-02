[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

# Document-only validator for catalog v0.1. It is not part of the game runtime.
$orders = [ordered]@{
    M01 = 'TTT'; M02 = 'TTS'; M03 = 'TTSS'; M04 = 'TTTS'; M05 = 'TTP'
    E01 = 'SSSS'; E02 = 'SST'; E03 = 'SSST'; E04 = 'SSP'; E05 = 'SSSP'
    N01 = 'PT'; N02 = 'PS'; N03 = 'PP'; N04 = 'PTS'; N05 = 'PPS'
}
$families = @(
    @('M01','M02','M03','M04','M05'),
    @('E01','E02','E03','E04','E05'),
    @('N01','N02','N03','N04','N05')
)

function Get-Counts([string]$signature) {
    return @{
        T = ([regex]::Matches($signature, 'T')).Count
        S = ([regex]::Matches($signature, 'S')).Count
        P = ([regex]::Matches($signature, 'P')).Count
    }
}

function Test-Dominates([string]$left, [string]$right) {
    $a = Get-Counts $left
    $b = Get-Counts $right
    $noGreater = ($a.T -le $b.T) -and ($a.S -le $b.S) -and ($a.P -le $b.P)
    $strictlyLess = ($a.T -lt $b.T) -or ($a.S -lt $b.S) -or ($a.P -lt $b.P)
    return $noGreater -and $strictlyLess
}

$duplicateSignatures = @($orders.GetEnumerator() | Group-Object Value | Where-Object Count -gt 1)
if ($duplicateSignatures.Count -gt 0) { throw 'Catalog contains duplicate signatures.' }

$all = [System.Collections.Generic.List[object]]::new()
$excluded = [System.Collections.Generic.List[object]]::new()
$matrix = @{}
foreach ($m in $families[0]) {
    $matrix[$m] = @{}
    foreach ($e in $families[1]) {
        $chars = ''
        foreach ($n in $families[2]) {
            $ids = @($m, $e, $n)
            $signatures = @($ids | ForEach-Object { $orders[$_] })
            $dominatedBy = @()
            for ($i = 0; $i -lt $signatures.Count; $i++) {
                for ($j = 0; $j -lt $signatures.Count; $j++) {
                    if ($i -ne $j -and (Test-Dominates $signatures[$i] $signatures[$j])) {
                        $dominatedBy += $ids[$i]
                    }
                }
            }
            $record = [pscustomobject]@{ Configuration = ($ids -join '+'); Dominated = ($dominatedBy.Count -gt 0) }
            $all.Add($record)
            if ($record.Dominated) { $excluded.Add($record) ; $chars += 'D' } else { $chars += 'A' }
        }
        $matrix[$m][$e] = $chars
    }
}

if ($all.Count -ne 125) { throw "Expected 125 configurations, got $($all.Count)." }
if ($excluded.Count -ne 20) { throw "Expected 20 dominated configurations, got $($excluded.Count)." }
$admissible = $all.Count - $excluded.Count
if ($admissible -ne 105) { throw "Expected 105 admissible configurations, got $admissible." }

Write-Output 'Royal Orders catalog validation: PASS'
Write-Output "Total configurations: $($all.Count)"
Write-Output "Dominated configurations: $($excluded.Count)"
Write-Output "Admissible configurations: $admissible"
Write-Output 'Matrix (N01..N05):'
foreach ($m in $families[0]) {
    $row = $families[1] | ForEach-Object { "$($_)=$($matrix[$m][$_])" }
    Write-Output "$m : $($row -join ' | ')"
}
Write-Output 'Excluded configurations:'
$excluded.Configuration | Sort-Object | ForEach-Object { Write-Output "- $_" }
