$ErrorActionPreference = 'Stop'
$p = 'catalogue.html'
$lines = Get-Content -LiteralPath $p -Encoding UTF8
$idx = 0
foreach ($line in $lines) {
    $idx++
    if ($line -match 'Brochette de Poulpe') {
        Write-Output ("line " + $idx + ": " + $line)
    }
}