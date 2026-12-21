$ErrorActionPreference = 'Stop'
$p = 'catalogue.html'
$lines = Get-Content -LiteralPath $p -Encoding UTF8
$text = @()
foreach ($line in $lines) {
    if ($line -match '<article class="card"') {
        $text = @()
        continue
    }
    if ($line -match '^\s*</article>\s*$') {
        $text = @()
        continue
    }
    $text += $line
}
Set-Content -LiteralPath $p -Value $text -Encoding UTF8
Write-Output "ecrit"