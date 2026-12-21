$ErrorActionPreference = 'Stop'
$p = 'catalogue.html'
$lines = Get-Content -LiteralPath $p -Encoding UTF8
for ($k = 110; $k -lt 136; $k++) {
    if ($k -lt $lines.Count) { Write-Output ([string]($k + 1) + ': ' + $lines[$k]) }
}