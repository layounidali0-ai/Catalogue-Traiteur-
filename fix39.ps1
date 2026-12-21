$ErrorActionPreference = 'Stop'
$p = 'catalogue.html'
$lines = Get-Content -LiteralPath $p -Encoding UTF8
$template = @(
    '     <article class="card" data-cat="chaud mer">',
    '       <div class="media"><img src="Images/Poulpe.jpeg" alt="Brochette de Poulpe" loading="lazy"><span class="tag">Sur commande</span></div>',
    '       <div class="body"><h3>Brochette de Poulpe</h3><p>Brochette de poulpe marin' + [char]0xE9 + ' ' + [char]0xE0 + ' la sauce karkenis, grill' + [char]0xE9 + 'e et servie sur brochette.</p><div class="price">6,5 DT <small>la pi' + [char]0xE9 + 'ce</small></div></div>',
    '    </article>'
)
$clean = New-Object System.Collections.Generic.List[string]
$idx = 0
while ($idx -lt $lines.Count) {
    if ($lines[$idx] -match '<article class="card" data-cat="chaud mer">' -and $idx -lt 130) {
        foreach ($t in $template) { $clean.Add($t) }
        $idx = $idx + 12
        continue
    }
    if ($lines[$idx] -match '^\s*</article>\s*$') {
        $idx++
        if ($idx -lt $lines.Count -and $lines[$idx] -match '^\s*</article>\s*$') { $idx++; continue }
        continue
    }
    $clean.Add($lines[$idx])
    $idx++
}
Set-Content -LiteralPath $p -Value $clean -Encoding UTF8
Write-Output "ecrit"