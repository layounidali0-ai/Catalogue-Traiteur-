$ErrorActionPreference = 'Stop'
$p = 'catalogue.html'
$t = Get-Content -LiteralPath $p -Raw -Encoding UTF8
$old = 'marinÃ©e Ã la sauce karkenis'
$new = 'marinée à la sauce karkenis'
$t = $t.Replace($old, $new)
$old2 = 'la piÃ¨ce'
$t = $t.Replace($old2, 'la pièce')
Set-Content -LiteralPath $p -Value $t -Encoding UTF8
Write-Output "ok"