$ErrorActionPreference = 'Stop'
$p = 'catalogue.html'
$lines = Get-Content -LiteralPath $p -Encoding UTF8
$lines[127] = '      <div class="body"><h3>Brochette de Poulpe</h3><p>Brochette de poulpe marin' + [char]0xE9 + ' ' + [char]0xE0 + ' la sauce karkenis, grill' + [char]0xE9 + 'e et servie sur brochette.</p><div class="price">6,5 DT <small>la pi' + [char]0xE9 + 'ce</small></div></div></article>'
$idx = 0
while ($idx -lt $lines.Count) {
    $idx++
    if ($idx -ge 133) { break }
    if ($lines[$idx] -match '^</article>$') { $lines[$idx] = '' }
}
Set-Content -LiteralPath $p -Value $lines -Encoding UTF8
Write-Output "ecrit"