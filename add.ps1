$ErrorActionPreference = 'Stop'
$p = 'catalogue.html'
$t = Get-Content -LiteralPath $p -Raw -Encoding UTF8
$old = '<div class="grid">'
$pos = $t.IndexOf($old)
if ($pos -lt 0) {
    Write-Output "Pattern introuvable"
    exit 1
}
$end = $pos + $old.Length
$card = '<div class="grid">' + "`n" +
    '    <article class="card" data-cat="chaud mer">' + "`n" +
    '      <div class="media"><img src="Images/Poulpe.jpeg" alt="Brochette de Poulpe" loading="lazy"><span class="tag">Sur commande</span></div>' + "`n" +
    '      <div class="body"><h3>Brochette de Poulpe</h3><p>Brochette de poulpe marinée à la sauce karkenis, grillée et servie sur brochette.</p><div class="price">6,5 DT <small>la pièce</small></div></div>' + "`n" +
    '    </article>'
$t = $t.Substring(0, $end) + "`n" + $card.Substring($old.Length) + $t.Substring($end)
Set-Content -LiteralPath $p -Value $t -Encoding UTF8
Write-Output "ajouté"